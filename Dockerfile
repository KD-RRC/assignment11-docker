FROM node:18-alpine

WORKDIR /depeazer_khalil_site

RUN npx create-react-app@latest app --template default

COPY App.js /depeazer_khalil_site/app/src/App.js
COPY index.js /depeazer_khalil_site/app/src/index.js

WORKDIR /depeazer_khalil_site/app

RUN rm -f .eslintrc.js .eslintrc.json .eslintrc.yml .eslintrc.yaml .eslintrc

EXPOSE 7775
ENV PORT=7775
ENV DISABLE_ESLINT_PLUGIN=true
CMD ["npm", "start"]