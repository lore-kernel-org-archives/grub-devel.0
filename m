Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mEcCV-0006mQ-3T
	for mharc-grub-devel@gnu.org; Fri, 13 Aug 2021 14:46:39 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:46852)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <heinrich.schuchardt@canonical.com>)
 id 1mEcCT-0006mD-1L
 for grub-devel@gnu.org; Fri, 13 Aug 2021 14:46:37 -0400
Received: from smtp-relay-canonical-0.canonical.com ([185.125.188.120]:58322)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <heinrich.schuchardt@canonical.com>)
 id 1mEcCP-0003U3-C7
 for grub-devel@gnu.org; Fri, 13 Aug 2021 14:46:36 -0400
Received: from workstation5.fritz.box
 (ip-88-152-144-157.hsi03.unitymediagroup.de [88.152.144.157])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-relay-canonical-0.canonical.com (Postfix) with ESMTPSA id A1C0F3F346; 
 Fri, 13 Aug 2021 18:46:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
 s=20210705; t=1628880390;
 bh=u4ayp5twTLLxxBTrqOMKD1Wqpy1miS6PWuNCS+QcgxQ=;
 h=From:To:Cc:Subject:Date:Message-Id:MIME-Version;
 b=q6mx05aHMc2KIeD92N5iFfoIoTv+5qUlx84ZTdxnLVc18K+Rlv19/7iB2ljNADoge
 XHnN+UuccPW7I01B0k5WN7xRQu4a1/9NKEb/n+52iHBAEBgrIyLaeECb+PRiTrqSMz
 L0zEQAkhkJP4mTFzZeZ/IzJUs2t3Aj1QrO1cxpnMQPZqDJYt3DrEh5Xj3AJHzF2DTN
 KRzF1DfVUsmHGBhMABPF9OKTBrKWhvKN6hVuYvMOXbASnxAg6BSkf3sZ4CzfM4/rBw
 ajLcOLS6afe2db2LkL2sQyOkpU+uGWws0M5ZVuNG182ssyRJuMuL1oBQEdrYVLL8cR
 VcdsiiVTID4Hg==
From: Heinrich Schuchardt <heinrich.schuchardt@canonical.com>
To: Daniel Kiper <daniel.kiper@oracle.com>
Cc: Heinrich Schuchardt <xypron.glpk@gmx.de>, grub-devel@gnu.org,
 Heinrich Schuchardt <heinrich.schuchardt@canonical.com>
Subject: [PATCH 1/1] autogen.sh: detect python3
Date: Fri, 13 Aug 2021 20:46:24 +0200
Message-Id: <20210813184624.90578-1-heinrich.schuchardt@canonical.com>
X-Mailer: git-send-email 2.30.2
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=185.125.188.120;
 envelope-from=heinrich.schuchardt@canonical.com;
 helo=smtp-relay-canonical-0.canonical.com
X-Spam_score_int: -43
X-Spam_score: -4.4
X-Spam_bar: ----
X-Spam_report: (-4.4 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_MED=-2.3, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Fri, 13 Aug 2021 18:46:37 -0000

On some current distributions there is no /usr/bin/python. The Python
binary is /usr/bin/python3. If a command python3 is available, use it
instead.

Signed-off-by: Heinrich Schuchardt <heinrich.schuchardt@canonical.com>
---
 autogen.sh | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/autogen.sh b/autogen.sh
index 31b0ced7e..c95df3bf0 100755
--- a/autogen.sh
+++ b/autogen.sh
@@ -7,8 +7,12 @@ if [ ! -e grub-core/lib/gnulib/stdlib.in.h ]; then
   exit 1
 fi
 
-# Set ${PYTHON} to plain 'python' if not set already
+# Set ${PYTHON} to 'python3' or plain 'python' if not set already
+if python3 --version 2>/dev/null; then
+: ${PYTHON:=python3}
+else
 : ${PYTHON:=python}
+fi
 
 export LC_COLLATE=C
 unset LC_ALL
-- 
2.30.2


