#FROM  httpd:alpine3.22
#ENTRYPOINT ["sleep", "6000000"]

FROM httpd:alpine3.22
RUN apk update
RUN apk add --no-cache git
RUN apk add --no-cache --upgrade "libxml2=2.13.9-r0"
RUN addgroup appgrp
RUN adduser -D -G appgrp app
RUN sed -i -e 's/User www-data/User app/' /usr/local/apache2/conf/httpd.conf
RUN sed -i -e 's/Group www-data/Group appgrp/' /usr/local/apache2/conf/httpd.conf
RUN sed -i -e 's/ServerAdmin you@example.com/ServerAdmin support@orbixia.ie/' /usr/local/apache2/conf/httpd.conf
RUN sed -i -e 's/Listen 80/Listen 8080/' /usr/local/apache2/conf/httpd.conf
RUN chown -R app:appgrp /usr/local/apache2
