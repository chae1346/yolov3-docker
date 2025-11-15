# YOLOc3 Dockerfile

Darknet 기반 YOLOv3 객체 검출을 Docker 컨테이너로 패키징한 과제 레포지터리 입니다.
Docker 컨테이너 실행 시, 이미지 URL을 입력하면 image.jpg로 다운로드 후 객체 검출을 수행합니다.

## DockerFile 설명
1. Ubuntu 기반
2. Yolov3 실행에 필요한 패키지 설치
3. Darknet(pjreddie) 저장소 clone
4. Yolov3 weights 다운로드
5. 컨테이너 실행 시 이미지 URL을 입력받아 YOLOv3 실행

### 입력
```
docker build --tag DOCKER_ID/yolo:latest .
docker run DOCKERHUB_ID/yolo https://IMAGE_URL.jpg
```
### Sample URL
```
https://upload.wikimedia.org/wikipedia/commons/2/20/Prague-Marionette.jpg
```
### 출력 예시
```
Loading weights from yolov3.weights...Done!
image.jpg: Predicted in 19.146407 seconds.
suitcase: 55%
boat: 61%
person: 100%
person: 95%
```
