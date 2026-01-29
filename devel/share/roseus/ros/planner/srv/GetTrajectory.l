;; Auto-generated. Do not edit!


(when (boundp 'planner::GetTrajectory)
  (if (not (find-package "PLANNER"))
    (make-package "PLANNER"))
  (shadow 'GetTrajectory (find-package "PLANNER")))
(unless (find-package "PLANNER::GETTRAJECTORY")
  (make-package "PLANNER::GETTRAJECTORY"))
(unless (find-package "PLANNER::GETTRAJECTORYREQUEST")
  (make-package "PLANNER::GETTRAJECTORYREQUEST"))
(unless (find-package "PLANNER::GETTRAJECTORYRESPONSE")
  (make-package "PLANNER::GETTRAJECTORYRESPONSE"))

(in-package "ROS")





(defclass planner::GetTrajectoryRequest
  :super ros::object
  :slots (_type _x _y _z _h ))

(defmethod planner::GetTrajectoryRequest
  (:init
   (&key
    ((:type __type) 0)
    ((:x __x) 0.0)
    ((:y __y) 0.0)
    ((:z __z) 0.0)
    ((:h __h) 0.0)
    )
   (send-super :init)
   (setq _type (round __type))
   (setq _x (float __x))
   (setq _y (float __y))
   (setq _z (float __z))
   (setq _h (float __h))
   self)
  (:type
   (&optional __type)
   (if __type (setq _type __type)) _type)
  (:x
   (&optional __x)
   (if __x (setq _x __x)) _x)
  (:y
   (&optional __y)
   (if __y (setq _y __y)) _y)
  (:z
   (&optional __z)
   (if __z (setq _z __z)) _z)
  (:h
   (&optional __h)
   (if __h (setq _h __h)) _h)
  (:serialization-length
   ()
   (+
    ;; int32 _type
    4
    ;; float64 _x
    8
    ;; float64 _y
    8
    ;; float64 _z
    8
    ;; float64 _h
    8
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; int32 _type
       (write-long _type s)
     ;; float64 _x
       (sys::poke _x (send s :buffer) (send s :count) :double) (incf (stream-count s) 8)
     ;; float64 _y
       (sys::poke _y (send s :buffer) (send s :count) :double) (incf (stream-count s) 8)
     ;; float64 _z
       (sys::poke _z (send s :buffer) (send s :count) :double) (incf (stream-count s) 8)
     ;; float64 _h
       (sys::poke _h (send s :buffer) (send s :count) :double) (incf (stream-count s) 8)
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; int32 _type
     (setq _type (sys::peek buf ptr- :integer)) (incf ptr- 4)
   ;; float64 _x
     (setq _x (sys::peek buf ptr- :double)) (incf ptr- 8)
   ;; float64 _y
     (setq _y (sys::peek buf ptr- :double)) (incf ptr- 8)
   ;; float64 _z
     (setq _z (sys::peek buf ptr- :double)) (incf ptr- 8)
   ;; float64 _h
     (setq _h (sys::peek buf ptr- :double)) (incf ptr- 8)
   ;;
   self)
  )

(defclass planner::GetTrajectoryResponse
  :super ros::object
  :slots (_success ))

(defmethod planner::GetTrajectoryResponse
  (:init
   (&key
    ((:success __success) nil)
    )
   (send-super :init)
   (setq _success __success)
   self)
  (:success
   (&optional (__success :null))
   (if (not (eq __success :null)) (setq _success __success)) _success)
  (:serialization-length
   ()
   (+
    ;; bool _success
    1
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; bool _success
       (if _success (write-byte -1 s) (write-byte 0 s))
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; bool _success
     (setq _success (not (= 0 (sys::peek buf ptr- :char)))) (incf ptr- 1)
   ;;
   self)
  )

(defclass planner::GetTrajectory
  :super ros::object
  :slots ())

(setf (get planner::GetTrajectory :md5sum-) "1f930c2b8a37aeada9b8ee9c9dc73c54")
(setf (get planner::GetTrajectory :datatype-) "planner/GetTrajectory")
(setf (get planner::GetTrajectory :request) planner::GetTrajectoryRequest)
(setf (get planner::GetTrajectory :response) planner::GetTrajectoryResponse)

(defmethod planner::GetTrajectoryRequest
  (:response () (instance planner::GetTrajectoryResponse :init)))

(setf (get planner::GetTrajectoryRequest :md5sum-) "1f930c2b8a37aeada9b8ee9c9dc73c54")
(setf (get planner::GetTrajectoryRequest :datatype-) "planner/GetTrajectoryRequest")
(setf (get planner::GetTrajectoryRequest :definition-)
      "# Triggers the trajectory generation 
#
# Gets the type of trajectory:
# WAYPOINT 	    = 0    
# TRAJECTORY 	= 1    
# PERCHING 	    = 2   
#
# Gets the position and heading of the goal 

int32 type
float64  x
float64  y
float64  z
float64  h
---
bool success

")

(setf (get planner::GetTrajectoryResponse :md5sum-) "1f930c2b8a37aeada9b8ee9c9dc73c54")
(setf (get planner::GetTrajectoryResponse :datatype-) "planner/GetTrajectoryResponse")
(setf (get planner::GetTrajectoryResponse :definition-)
      "# Triggers the trajectory generation 
#
# Gets the type of trajectory:
# WAYPOINT 	    = 0    
# TRAJECTORY 	= 1    
# PERCHING 	    = 2   
#
# Gets the position and heading of the goal 

int32 type
float64  x
float64  y
float64  z
float64  h
---
bool success

")



(provide :planner/GetTrajectory "1f930c2b8a37aeada9b8ee9c9dc73c54")


