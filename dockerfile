#docker file is blueprint of any docker image

FROM node:24-alpine
#here starting from base image

ENV MONGO_DB_USERNAME=admin MONGO_DB_PASSWORD=password 
#set username and password here is also a good practice

RUN mkdir -p /home/app
# make directory in container

COPY . /home/app
#copy current folder to above path

CMD ["node", "/home/app/index.js"]
#start the app with "node index.js"