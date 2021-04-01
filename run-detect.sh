#!/bin/bash -x

if [ -s ./customized/run-detect.sh ]; then
    echo "Found customized run-detect.sh found, use it instead of this..."
    cd ./customized
    ./run-detect.sh
    exit 0
fi

echo "... No customized/run-detect.sh found, use Demo run-detect.sh ..."

# Downloading if not existing and needing it
WEIGHTS_URL=https://github.com/ultralytics/yolov5/releases/download/v4.0/yolov5s.pt 

echo
echo ">>> Demo using yolov5s.pt Weights (trained model) ...."
echo 

wget ${WEIGHTS_URL}
WEIGHTS=yolov5s.pt
CONFIDENCE=0.50

SOURCE_IMAGES=data/images

# GPU about 10 times faster than CPU:
python detect.py --source ${SOURCE_IMAGES} --weights ${WEIGHTS} --conf-thres ${CONFIDENCE} --save-txt --save-conf
# CPU
#python detect.py --source ${SOURCE_IMAGES} --device cpu --weights ${WEIGHTS} --conf-thres ${CONFIDENCE} --save-txt --save-conf

# JSON - not works
#python detect.py --source ${SOURCE_IMAGES} --weights ${WEIGHTS} --conf ${CONFIDENCE} --save-json
