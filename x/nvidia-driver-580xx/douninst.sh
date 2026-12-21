# Restore Mesa symlinks if applicable:
( cd usr/lib${LIBDIRSUFFIX} && \
  if [ -f libGLX_mesa.so.0 ] ; then
    rm -f libGLX_indirect.so.0 libGLX_system.so.0
    ln -s libGLX_mesa.so.0 libGLX_indirect.so.0
    ln -s libGLX_mesa.so.0 libGLX_system.so.0
  fi
)
