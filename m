Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nIHMg-0002EE-Sv
	for mharc-grub-devel@gnu.org; Thu, 10 Feb 2022 16:52:35 -0500
Received: from eggs.gnu.org ([209.51.188.92]:49854)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1nIHMd-0002Bc-3v
 for grub-devel@gnu.org; Thu, 10 Feb 2022 16:52:31 -0500
Received: from [2607:f8b0:4864:20::82d] (port=38801
 helo=mail-qt1-x82d.google.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1nIHMa-0008C2-NV
 for grub-devel@gnu.org; Thu, 10 Feb 2022 16:52:30 -0500
Received: by mail-qt1-x82d.google.com with SMTP id r14so6952891qtt.5
 for <grub-devel@gnu.org>; Thu, 10 Feb 2022 13:52:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=from:to:cc:subject:date:message-id:in-reply-to:references
 :mime-version:content-transfer-encoding;
 bh=aMQcbSLzLBmrwuyZs6S2O7MHq07TvJwO699r9IQPIh4=;
 b=JjxPhpofMNBX4rFN5uQSCMsS5oGLb9bs9Ttsa9RLvVdCOuM5cvc6O7CpL/Pm7XvECi
 1m+aOIXHOx/M0hGPgkOa/3rwC/7zbd2Tc4V8pdEBolHlUUpnVLVkO/E43L4HoCceN3/Z
 SWP8X4j0hJ1vGZOygMpTpjgYW9UvtPXn/CtS7eYQpk+7WODjBJjdWBYKCSr+2yDAnakQ
 41qzB0tt4n3GlJye5aOw3c+CTXwXNI7URQapoI1pbnU0LrGyzKE/tcy2yu8eRWCR5JFk
 D4W2FigcO876C8T4b4ZEnRqQDwODsjlUGdWzJMlX5jgD2vFQ6RVEIK6tL6CEx1uTA1F/
 +O6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:from:to:cc:subject:date:message-id:in-reply-to
 :references:mime-version:content-transfer-encoding;
 bh=aMQcbSLzLBmrwuyZs6S2O7MHq07TvJwO699r9IQPIh4=;
 b=mGTkjlRXVN1DX22I3JuDzFfTq7T7nYQPsG0xKnXu7gMRFUQpVYtxGVbFgJe8FQpHGF
 i/S/0EY8K0c54y4JGnyQauaN+AsGp3yJE5NfMqOzXBwbWJh3d6Lwz/+g/iFjcUiauoRT
 3QR6+HO68x4NT7bN8nEpMUxO6/vOwjN33FlYmDIJ8ug5927selVZowJ1/5zJwDXll3sq
 ZLQnxAq2izfQEQ9PjqjN6TvPA70MtrTvZQEUqGZ5ygYEm81UjKYFcXeTIkOQnEXoSE5q
 ItOTBqXnuPbCjFKJWOlVN8UM2btGVoct1sgBg4Ay582n9maV09UvENiiLfSvYqVoh5Pg
 ysRw==
X-Gm-Message-State: AOAM5334A0ZfxuPDjgPPRKsG58pc72dZBZPVl7JQ9bQZqDLRH+R3U6X+
 AIycvmRa0J0rrk295tE0iX3w7A==
X-Google-Smtp-Source: ABdhPJwnoGWOmDDPleY6ZfhgdCPEVooTX7DuGSxNsOMG+/yA0a1qv2xLkhTFIZcpABnE6dZnYrSI4Q==
X-Received: by 2002:a05:622a:1793:: with SMTP id
 s19mr6364417qtk.451.1644529947787; 
 Thu, 10 Feb 2022 13:52:27 -0800 (PST)
Received: from localhost.localdomain (garza.riseup.net. [198.252.153.109])
 by smtp.gmail.com with ESMTPSA id j15sm11740363qta.83.2022.02.10.13.52.22
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Feb 2022 13:52:27 -0800 (PST)
From: Glenn Washburn <development@efficientek.com>
To: Daniel Kiper <dkiper@net-space.pl>,
	grub-devel@gnu.org
Cc: Glenn Washburn <development@efficientek.com>
Subject: [PATCH v3 01/15] grub-shell: Allow specifying non-default trim line
 contents
Date: Thu, 10 Feb 2022 15:51:18 -0600
Message-Id: <52df3299f9e35f7cf2bfa65c61e8378b406b2962.1644528774.git.development@efficientek.com>
X-Mailer: git-send-email 2.27.0
In-Reply-To: <cover.1644528774.git.development@efficientek.com>
References: <cover.1644528774.git.development@efficientek.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Host-Lookup-Failed: Reverse DNS lookup failed for 2607:f8b0:4864:20::82d
 (failed)
Received-SPF: pass client-ip=2607:f8b0:4864:20::82d;
 envelope-from=development@efficientek.com; helo=mail-qt1-x82d.google.com
X-Spam_score_int: -10
X-Spam_score: -1.1
X-Spam_bar: -
X-Spam_report: (-1.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, PDS_HP_HELO_NORDNS=0.001, RCVD_IN_DNSWL_NONE=-0.0001,
 RDNS_NONE=0.793, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=no autolearn_force=no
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
X-List-Received-Date: Thu, 10 Feb 2022 21:52:31 -0000

This will be useful for tests that have unwanted output from setup. This is
not documented because its only intended to be internal at the moment. Also,
--no-trim is allowed to explicitly turn off trim.

Signed-off-by: Glenn Washburn <development@efficientek.com>
---
 tests/util/grub-shell.in | 14 +++++++++-----
 1 file changed, 9 insertions(+), 5 deletions(-)

diff --git a/tests/util/grub-shell.in b/tests/util/grub-shell.in
index 93e9f5148..b409962f1 100644
--- a/tests/util/grub-shell.in
+++ b/tests/util/grub-shell.in
@@ -32,6 +32,7 @@ PATH="${builddir}:$PATH"
 export PATH
 
 trim=0
+trim_head=664cbea8-132f-4770-8aa4-1696d59ac35c
 
 # Usage: usage
 # Print the usage.
@@ -212,8 +213,13 @@ for option in "$@"; do
 	echo "$0 (GNU GRUB ${PACKAGE_VERSION})"
 	exit 0 ;;
     --trim)
-	trim=1
+	trim=1 ;;
+    --trim=*)
+	trim=2
+	trim_head=`echo "$option" | sed -e 's/--trim=//' -e 's/,/ /g'`
 	;;
+    --no-trim)
+	trim=0 ;;
     --debug)
         debug=1 ;;
     --modules=*)
@@ -336,8 +342,6 @@ terminal_input ${term}
 terminal_output ${term}
 EOF
 
-trim_head=664cbea8-132f-4770-8aa4-1696d59ac35c
-
 if [ $trim = 1 ]; then
     echo "echo $trim_head" >>${cfgfile}
 fi
@@ -452,8 +456,8 @@ fi
 
 do_trim ()
 {
-    if [ $trim = 1 ]; then
-	awk '{ if (have_head == 1) print $0; } /664cbea8-132f-4770-8aa4-1696d59ac35c/ { have_head=1; }'
+    if [ $trim = 1 ] || [ $trim = 2 ]; then
+	awk '{ if (have_head == 1) print $0; } /'"$trim_head"'/ { have_head=1; }'
     else
 	cat
     fi
-- 
2.27.0


