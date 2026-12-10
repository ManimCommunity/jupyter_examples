FROM manimcommunity/manim:v0.22.1

USER root
RUN /opt/venv/bin/python -m pip install \
    "notebook==7.6.3" \
    "jupyterlab==4.6.4" \
    "jupyter-server==2.21.1" \
    "tornado==6.6.1"

ARG NB_USER=manimuser
USER ${NB_USER}

COPY --chown=manimuser:manimuser . /manim
