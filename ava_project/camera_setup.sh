#!/bin/bash
# Lock camera settings for LeRobot recording. Run before each session.
for cam in /dev/cam_gripper /dev/cam_scene; do
  v4l2-ctl -d $cam -c focus_automatic_continuous=0 -c auto_exposure=1 -c white_balance_automatic=0 -c exposure_dynamic_framerate=0
done
v4l2-ctl -d /dev/cam_gripper -c focus_absolute=194 -c exposure_time_absolute=330 -c white_balance_temperature=3820
v4l2-ctl -d /dev/cam_scene -c focus_absolute=40 -c exposure_time_absolute=312 -c white_balance_temperature=3125
v4l2-ctl -d /dev/cam_gripper -c brightness=37
v4l2-ctl -d /dev/cam_scene -c gain=100
v4l2-ctl -d /dev/cam_scene -c brightness=96
