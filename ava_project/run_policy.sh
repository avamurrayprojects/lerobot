#!/bin/bash
# Usage: ./run_policy.sh [checkpoint_dir] [duration_s] [n_action_steps]
CKPT=${1:-outputs/train/act_usb_pilot/checkpoints/030000/pretrained_model}
DUR=${2:-60}
N=${3:-40}
cd ~/lerobot
sudo jetson_clocks
~/lerobot/ava_project/camera_setup.sh
lerobot-rollout \
  --strategy.type=base \
  --policy.path=$CKPT \
  --policy.n_action_steps=$N \
  --robot.type=so101_follower \
  --robot.port=/dev/arm_follower \
  --robot.id=avas_follower \
  --robot.cameras="{ gripper: {type: opencv, index_or_path: /dev/cam_gripper, width: 640, height: 480, fps: 30}, scene: {type: opencv, index_or_path: /dev/cam_scene, width: 640, height: 480, fps: 30}}" \
  --robot.fsr_port=/dev/fsr \
  --robot.record_motor_current=true \
  --task="Grip the USB plug and insert it into the port" \
  --duration=$DUR \
  --inference.type=sync
