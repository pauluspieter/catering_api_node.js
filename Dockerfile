FROM alpine:3.22.2

RUN apk update && apk add --no-cache openssh-server \
    && mkdir -p /var/run/sshd \
    && mkdir -p /root/.ssh

RUN mkdir -p /var/run/sshd

RUN sed -i '/#PermitRootLogin prohibit-password/c\PermitRootLogin yes' /etc/ssh/sshd_config
RUN sed -i '/#PasswordAuthentication yes/c\PasswordAuthentication yes' /etc/ssh/sshd_config

RUN ssh-keygen -A
RUN chmod 600 /etc/ssh/ssh_host_*_key

RUN echo "root:r4nu3lok" | chpasswd

EXPOSE 22

CMD ["/usr/sbin/sshd", "-D"]
