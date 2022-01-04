Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1n4o7j-0002BD-3r
	for mharc-grub-devel@gnu.org; Tue, 04 Jan 2022 13:01:27 -0500
Received: from eggs.gnu.org ([209.51.188.92]:39088)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1n4o7d-00024A-B6
 for grub-devel@gnu.org; Tue, 04 Jan 2022 13:01:21 -0500
Received: from [2607:f8b0:4864:20::830] (port=39496
 helo=mail-qt1-x830.google.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1n4o7a-0003RS-Lu
 for grub-devel@gnu.org; Tue, 04 Jan 2022 13:01:19 -0500
Received: by mail-qt1-x830.google.com with SMTP id bp39so34628272qtb.6
 for <grub-devel@gnu.org>; Tue, 04 Jan 2022 10:01:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=from:to:cc:subject:date:message-id:in-reply-to:references
 :mime-version:content-transfer-encoding;
 bh=PBTnV+X2T5StI6zvY3DY3FN4jEG692U2Y27F/nosbBQ=;
 b=voTOWWH/1xn0NI0xxJbavSrspESH8HqIPFd/68XC20V1A40izvZIpxW45UP7kAOURh
 8WrQVPmD5jnqXJx4pvlUVhwRLnXre587daRXBLMFRmcJ/Quh75QHtoQLOSg1SFUDp9dz
 rP/9dkNY1QJikGtACzyFmkNIxHz+keCPh13/JJav5ud9qjWqDRKdQj5WxWU229oDyG2+
 imvn7XGbJlGlAzVu1duIjuG+g5FkJUChXvCXSCjyzPTWu1sjVsqJ5xjcLDr3TUlJ7upr
 2/UbtYvc1mjQSlQ0lJozY0cNhlR6JTjkXo6SpYh67nueSCsmBUC17BBSEX9Tt6ExnvlN
 Wj1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:from:to:cc:subject:date:message-id:in-reply-to
 :references:mime-version:content-transfer-encoding;
 bh=PBTnV+X2T5StI6zvY3DY3FN4jEG692U2Y27F/nosbBQ=;
 b=A8sAiNx6IMCG6+u6S8BmSra+QALhugMUI5vBr7eXHLIz4eFrzxKUhDoRhxml00RqkO
 gnGdKRaD284gfj/c/gpn1U57Nm/4bc9tegNrssrkRnryMW9dF0vSyDABWG9VdYrTwsRx
 fntu/hjaewa4L1W1qJmw3TMw9+hke4wUDAoofsU7X7XsnRvAosQ+Z9d1pM/oBRSpvAn8
 xTh4lLcJ5ELMlZDsJvZyMaCjgkl/4qZOzxyi8YW5lWSnTMU3/tYBkcSK+o7kNKQzM5sh
 BKOsFGUUH9md6sYnZf3IqkNwIIW5muREptMf6evfBWAjJvj4Q6QtfgtFbkJ62RFn+4xM
 Zjsg==
X-Gm-Message-State: AOAM532zzJAgepGyBm5O2/Y2DubPnwQM8Jx1Zuf3fvUMgOde4tA1tuyD
 EJ8zlJiOPo12jEwAFEQbDz7PdqDpYMIkNw==
X-Google-Smtp-Source: ABdhPJwd87tyGN4ZQdfp8NGNQ7/FJ25/uWsLb7YWDLsK+CEJhmwBNRbc9QMlACCXFybB9qd4/YFZQA==
X-Received: by 2002:ac8:5301:: with SMTP id t1mr45680662qtn.172.1641319277542; 
 Tue, 04 Jan 2022 10:01:17 -0800 (PST)
Received: from localhost.localdomain ([37.218.244.251])
 by smtp.gmail.com with ESMTPSA id l22sm31884862qtj.68.2022.01.04.10.01.16
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 04 Jan 2022 10:01:17 -0800 (PST)
From: Glenn Washburn <development@efficientek.com>
To: Daniel Kiper <dkiper@net-space.pl>,
	grub-devel@gnu.org
Cc: Glenn Washburn <development@efficientek.com>
Subject: [LOCAL-CI v2 3/3] scripts: Add local-tester.sh script to run local CI
 tests
Date: Tue,  4 Jan 2022 12:00:46 -0600
Message-Id: <3284161835f15c7444bb298d8b85932f1475ce4a.1641317423.git.development@efficientek.com>
X-Mailer: git-send-email 2.27.0
In-Reply-To: <cover.1641317423.git.development@efficientek.com>
References: <cover.1641317423.git.development@efficientek.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Host-Lookup-Failed: Reverse DNS lookup failed for 2607:f8b0:4864:20::830
 (failed)
Received-SPF: pass client-ip=2607:f8b0:4864:20::830;
 envelope-from=development@efficientek.com; helo=mail-qt1-x830.google.com
X-Spam_score_int: 8
X-Spam_score: 0.8
X-Spam_bar: /
X-Spam_report: (0.8 / 5.0 requ) DKIM_SIGNED=0.1, DKIM_VALID=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, RDNS_NONE=0.793, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=no autolearn_force=no
X-Spam_action: no action
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 04 Jan 2022 18:01:22 -0000

Signed-off-by: Glenn Washburn <development@efficientek.com>
---
 scripts/ci/functions.local.sh | 37 +++++++++++++++++++++++++++++++++
 scripts/local-tester.sh       | 39 +++++++++++++++++++++++++++++++++++
 2 files changed, 76 insertions(+)
 create mode 100644 scripts/ci/functions.local.sh
 create mode 100755 scripts/local-tester.sh

diff --git a/scripts/ci/functions.local.sh b/scripts/ci/functions.local.sh
new file mode 100644
index 000000000..7a6766c07
--- /dev/null
+++ b/scripts/ci/functions.local.sh
@@ -0,0 +1,37 @@
+#!/bin/bash
+
+TXT_RED="\e[31m"
+TXT_YELLOW="\e[33m"
+TXT_CLEAR="\e[0m"
+TXT_LOG_COLOR="\e[97;100m"
+
+function start_log() {
+  local LOG_COLLAPSE LOG_NAME
+  while [ "$#" -gt 0 ]; do
+    case "$1" in
+      -c) LOG_COLLAPSE=1; shift;;
+      -n) LOG_NAME="$2"; shift;;
+      *) [ "$#" -eq 1 ] && LOG_MSG="$1"; shift;;
+    esac
+  done
+
+  echo -e "=========="
+  echo -e "========== ${TXT_YELLOW}Start Section ${LOG_NAME}: ${LOG_MSG}${TXT_CLEAR}"
+  echo -e "=========="
+  echo -e "${LOG_NAME} STARTTIME=`date +%s`" >&2
+}
+
+function end_log() {
+  local LOG_NAME
+  while [ "$#" -gt 0 ]; do
+    case "$1" in
+      -n) LOG_NAME=$2; shift;;
+      *) shift;;
+    esac
+  done
+
+  echo -e "${LOG_NAME} ENDTIME=`date +%s`" >&2
+  echo -e "========== End Section ${LOG_NAME} =========="
+}
+
+:;
diff --git a/scripts/local-tester.sh b/scripts/local-tester.sh
new file mode 100755
index 000000000..9cc7b8f43
--- /dev/null
+++ b/scripts/local-tester.sh
@@ -0,0 +1,39 @@
+#!/bin/bash
+set -e
+
+SDIR=$(realpath -e "${SDIR:-"${0%/*}"}")
+ROOT=$(realpath -m "${ROOT:-"./grub-tests"}")
+
+mkdir -p "$ROOT"
+cd "$ROOT"
+
+# Log stdout+stderr to file while keeping stdout going to original stdout
+exec 2>"$ROOT/$(basename "$0" .sh).$(date '+%Y%m%d%H%M%S').log" > >(exec 3>&1; exec tee >(exec cat >&3) >&2)
+PTTY=$!
+
+if [ "x$SHELL_TRACE" = "xy" ]; then
+  set -x
+  export >&2
+fi
+
+export CI_TYPE=local
+if [ -d "${SDIR}/ci" ]; then
+  export SCRIPTS_DIR=${SCRIPTS_DIR:-"${SDIR}"}
+  export CI_SCRIPTS_DIR=${CI_SCRIPTS_DIR:-"${SCRIPTS_DIR}/ci"}
+fi
+
+# If found, source helper functions
+[ -f "${CI_SCRIPTS_DIR}/functions.sh" ] &&
+. "${CI_SCRIPTS_DIR}/functions.sh"
+
+
+onexit() {
+  set +x
+  # Must close our end of the pipe to tee, else it will not exit and
+  # we'll wait forever on it to exit.
+  exec >&-
+  wait_anypid $PTTY
+}
+trap onexit exit
+
+main "$@"
-- 
2.27.0


