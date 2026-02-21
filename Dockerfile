FROM ubuntu
COPY . /home/app
WORKDIR /home/app
RUN apt update
RUN apt install -y nodejs
RUN apt install -y npm
RUN npm install
ENTRYPOINT ["npm", "run", "dev"]
