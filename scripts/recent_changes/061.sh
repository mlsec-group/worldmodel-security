R=""; echo test | cksum > /dev/full 2>&1; R="$R cksum=$?"; echo test | wc > /dev/full 2>&1; R="$R wc=$?"; du /tmp > /dev/full 2>&1; R="$R du=$?"; echo "$R"
