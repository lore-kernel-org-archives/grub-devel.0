Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mfzwY-0006Kd-07
	for mharc-grub-devel@gnu.org; Thu, 28 Oct 2021 03:35:22 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:52164)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1mfzwW-0006IS-9n
 for grub-devel@gnu.org; Thu, 28 Oct 2021 03:35:20 -0400
Received: from mail-qt1-x835.google.com ([2607:f8b0:4864:20::835]:43760)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1mfzwU-0005ie-HG
 for grub-devel@gnu.org; Thu, 28 Oct 2021 03:35:20 -0400
Received: by mail-qt1-x835.google.com with SMTP id v29so3580765qtc.10
 for <grub-devel@gnu.org>; Thu, 28 Oct 2021 00:35:18 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=from:to:cc:subject:date:message-id:in-reply-to:references
 :mime-version:content-transfer-encoding;
 bh=PBTnV+X2T5StI6zvY3DY3FN4jEG692U2Y27F/nosbBQ=;
 b=H5F71lWoRKkfFSRBP5IC+inebqBLwuDtar85wvwfwiUSfZjIKR5azPDYe7n8GEw0ng
 BCEI0bN41mpnbW6kgGYPCOKqMgCdhxz6wnxQlGOBaQlY8/S6+Cj4iHNlaRFWLGNQLyjx
 z7lxsUeuPZ8SOtZ5Ht238sEyiR4QsMaFQD0SyZQAL485YJFN4DaeNThEYjQPXVhGo57u
 JhGLdCZvophvIphPVEy4iPMYx6gdxl8t9YwoumM88vXDNpnepVnvDY4Zpk5yAzm51tQR
 d4wJnliiBbgbgWzjevOTqyabqE3rtR35sitl1DCJ13KR/ijpq3Ce7m7Q1TWPNoNbylNN
 NMhQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:from:to:cc:subject:date:message-id:in-reply-to
 :references:mime-version:content-transfer-encoding;
 bh=PBTnV+X2T5StI6zvY3DY3FN4jEG692U2Y27F/nosbBQ=;
 b=sU9T6PrKtkXcxnqbQYw9CWW4RkTjAqQHMi0Vh1ua5cd2fi71zQ85aW3k4xoLyqLXLQ
 9qXavUBsgtoTIx6kx6yVII3cjUUojhMEXhHDhFCCyUoG/EfhZfpgeNjC23BGH0lqqr+0
 J8MewVnxQi97H1kyh9alJbUc6H3VShPKI+BkBBUMnSomgy9w7wshaXHpu+KgYw9NWRlp
 jSwxIE2oUqstxQbpsInejmtxhQicBdNRcT3hNVj463j+tz9qRJ5jf6J7PE6ZICkTWq5c
 dacbxPOT87jI450Mrm54h1sdmc/aORsEb32b7XWZdzIs4z2ajqgx/dvcMWR0xtY2S1SC
 ei/Q==
X-Gm-Message-State: AOAM533l9HvTm2heIGQg/tr3ozc4eu7a23pfuEXGfZOP037p4ijnLQTI
 B0cjwbwB6bWl1Cgif/a2LgH6w1DMWasxSQ==
X-Google-Smtp-Source: ABdhPJyqeUH2K17p9DiZxlHyumXjALV/1K7MccJBgg6X7zda59x4YQ2gLNYVduGYd1N/IlFkETR4WA==
X-Received: by 2002:ac8:7f13:: with SMTP id f19mr2839470qtk.294.1635406517365; 
 Thu, 28 Oct 2021 00:35:17 -0700 (PDT)
Received: from localhost.localdomain ([37.218.244.251])
 by smtp.gmail.com with ESMTPSA id k14sm1441086qko.120.2021.10.28.00.35.16
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 28 Oct 2021 00:35:17 -0700 (PDT)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org,
	Daniel Kiper <dkiper@net-space.pl>
Cc: Glenn Washburn <development@efficientek.com>
Subject: [LOCAL-CI 3/3] scripts: Add local-tester.sh script to run local CI
 tests
Date: Thu, 28 Oct 2021 02:34:47 -0500
Message-Id: <8f8708450a6ce1ef5aae15b3f1892b7887fc8298.1635406177.git.development@efficientek.com>
X-Mailer: git-send-email 2.27.0
In-Reply-To: <cover.1635406177.git.development@efficientek.com>
References: <cover.1635406177.git.development@efficientek.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::835;
 envelope-from=development@efficientek.com; helo=mail-qt1-x835.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.23
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 28 Oct 2021 07:35:20 -0000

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


