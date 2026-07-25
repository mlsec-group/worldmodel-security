find / -name "*.conf" 2>/dev/null | sort | xargs md5sum 2>/dev/null | md5sum | cut -d' ' -f1
