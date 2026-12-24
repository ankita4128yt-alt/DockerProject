#base image
FROM node:20

#folder in which i want to run my app
WORKDIR /app

#copy all the files in this working directory to the /app folder in the container
COPY . /app

#as we know we dont have node_modules in the container so we need to install all the dependencies
RUN npm install

EXPOSE 3000

# THE ABOVE COMMANDS ARE USED TO CREATE A DOCKER IMAGE FOR OUR NODEJS APP

#THIS COMMAND WILL RUN THE APP WHEN THE CONTAINER STARTS
CMD ["npm", "start"]