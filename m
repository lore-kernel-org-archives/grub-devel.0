Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1p63Jw-0004Ky-U2
	for mharc-grub-devel@gnu.org; Fri, 16 Dec 2022 00:31:44 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1p63JW-00048q-G9
 for grub-devel@gnu.org; Fri, 16 Dec 2022 00:31:28 -0500
Received: from mail-pl1-x62f.google.com ([2607:f8b0:4864:20::62f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1p63JS-0004BC-Ct
 for grub-devel@gnu.org; Fri, 16 Dec 2022 00:31:16 -0500
Received: by mail-pl1-x62f.google.com with SMTP id 4so1283129plj.3
 for <grub-devel@gnu.org>; Thu, 15 Dec 2022 21:31:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=RM/Yh3m/Kf5qNALbxRrpbm6o9lGc9NrVE/Qqh4sMn00=;
 b=gASHy02SIDYSEk7F9n92EK2qYHzyleOikoXBW0nuLb6S15EBOe6Qksd6AgaYY/Kkv0
 iJNrvvPrKXAww1RuhXPHHT3QQumXc9yBqFUzhzzFijx6nMrcrK65k24tFA8oGpWpygTg
 VHxY1qBhPpZMtrADC3X2X/0T55VwUaXdqCz1wjXmE5ggqji7BJM2w8plZMe7MsE4A6AB
 HZpW+saJOQfgDXE/OaS1peNeTQB6CvcFa8MQ7ieB+wYxzfvhXL3+PpANK8OcQ+mEdJYf
 dhrg2Aa7rPylYEmc6XWZFl8+MOZIjx3h/e1ABAWLI9Cx6bSEG+xMh0SjzHBFx3vOuwpF
 1AOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=RM/Yh3m/Kf5qNALbxRrpbm6o9lGc9NrVE/Qqh4sMn00=;
 b=g266tzWCb2IlWTtH0yX8MjC2UU0k+xJjPZY4NQKTDDxGiI91yt7Q//blKesPkif2Vn
 VYhVUUPioUez1p/Gm/NS5ZDtz4H900qJipBLhIWqK8DS/Op4P85hVj/87alDzzCV92z0
 i1s/dT68jFFgdpCMaik8DrHX6S/AKPZ+u5a8XsupuEY1IUHf2s64qvfR1zmA0Oz2cOrD
 CmisD6KsaeYN54E49b0J5O/A3tpxW6scbEHOje583tIkjKnBzD/304EL5vHDLxe5zkWb
 u1uLDdGhIkneFIEijSzZyv2MRHv1ajrhsNMpCiEVTDHc0JyQGWhkG09TNGkPCX0QOTBo
 OPkA==
X-Gm-Message-State: AFqh2koqz3C9k4mDTTXpBX8Qy+TmmPJNTJTt2RQ2+zF2SmJj8rDCAqVJ
 yIljZiu8rBgCagCcyFMUZlr54doZ6SQkrik5
X-Google-Smtp-Source: AMrXdXvoIN/keqHUiVw7o5LpHI0ygwqReFVekmOVcBErDorh0BL5QUMQf6IAeqmn66luvHK+jB9+kg==
X-Received: by 2002:a17:903:449:b0:191:24a:63e3 with SMTP id
 iw9-20020a170903044900b00191024a63e3mr1182254plb.50.1671168672694; 
 Thu, 15 Dec 2022 21:31:12 -0800 (PST)
Received: from crass-HP-ZBook-15-G2.lan ([37.218.244.251])
 by smtp.gmail.com with ESMTPSA id
 u4-20020a17090341c400b00187033cac81sm577714ple.145.2022.12.15.21.31.08
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 15 Dec 2022 21:31:11 -0800 (PST)
From: Glenn Washburn <development@efficientek.com>
To: "grub-devel @ gnu . org" <grub-devel@gnu.org>,
 Daniel Kiper <dkiper@net-space.pl>
Cc: Glenn Washburn <development@efficientek.com>
Subject: [PATCH v4 14/15] gdb: Add ability to turn on shell tracing for gdb
 helper script
Date: Thu, 15 Dec 2022 23:29:37 -0600
Message-Id: <20221216052938.224564-15-development@efficientek.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20221216052938.224564-1-development@efficientek.com>
References: <20221216052938.224564-1-development@efficientek.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::62f;
 envelope-from=development@efficientek.com; helo=mail-pl1-x62f.google.com
X-Spam_score_int: 14
X-Spam_score: 1.4
X-Spam_bar: +
X-Spam_report: (1.4 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1, DKIM_VALID=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_SBL_CSS=3.335, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Fri, 16 Dec 2022 05:31:36 -0000

If envvar GRUB_GDB_TRACE_FILE is set, turn on shell tracing and write
stderr messages, which includes trace messages, to path specified in the
value of the envvar.

Signed-off-by: Glenn Washburn <development@efficientek.com>
---
 grub-core/gdb_helper.sh.in | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/grub-core/gdb_helper.sh.in b/grub-core/gdb_helper.sh.in
index 1eaa976fb7..13f79bfb07 100644
--- a/grub-core/gdb_helper.sh.in
+++ b/grub-core/gdb_helper.sh.in
@@ -2,6 +2,11 @@
 ### Helper functions for GRUB's GDB script.
 ###
 
+if [ -n "$GRUB_GDB_TRACE_FILE" ]; then
+  set -x
+  exec 2>"$GRUB_GDB_TRACE_FILE"
+fi
+
 alignup() {
   PAD=1
   if [ "$(($1%$2))" -eq 0 ]; then
-- 
2.34.1


