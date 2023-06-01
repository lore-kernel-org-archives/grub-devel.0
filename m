Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1q4ctL-0006Kb-B4
	for mharc-grub-devel@gnu.org; Thu, 01 Jun 2023 03:38:39 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alex.kanavin@gmail.com>)
 id 1q4ctJ-0006Bg-LV
 for grub-devel@gnu.org; Thu, 01 Jun 2023 03:38:37 -0400
Received: from mail-ed1-x536.google.com ([2a00:1450:4864:20::536])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <alex.kanavin@gmail.com>)
 id 1q4ctD-0000MF-2Q
 for grub-devel@gnu.org; Thu, 01 Jun 2023 03:38:36 -0400
Received: by mail-ed1-x536.google.com with SMTP id
 4fb4d7f45d1cf-5149429c944so912703a12.0
 for <grub-devel@gnu.org>; Thu, 01 Jun 2023 00:38:29 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20221208; t=1685605108; x=1688197108;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=mZ82flFSHdYyEsNCpK/DgO5MzlEvi8I9P/u8USa0Z9o=;
 b=G0aZOYmVibOQKTSWD3jM715MmSth4Q3X3G86pP/SOy9d/UVPM6xkJPk8QYJhFiD3d5
 h1pvzrAY9AA6eBogZfD2nHvsi94to9FHlFla4sG0wY6I2ujrXya/eQiFQ3T1lmil2ORo
 3ocmkOHs24fMALCrgDA5qQ3vC0DKEXP+ZFOu6Wv+/mW/BYYEWGJ4SYNTuOYAUvFRZ70p
 s6trd2xPspSnift6v1xa6qYYmZhikYAS4i4eTX4uStOa9O2BzpjSanGBJcO9yYqkVxzP
 MjEAO5riZ2FD0682Yg1xsaO2YaLsbIgnJYyV4PbHVNvUc4aXLzsawqQu4qVjsh3NJgw4
 1oFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20221208; t=1685605108; x=1688197108;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=mZ82flFSHdYyEsNCpK/DgO5MzlEvi8I9P/u8USa0Z9o=;
 b=eOrhmIZVKkQzPSndLLRLsVQg2Em7/IHgFkvpZrVORei8GWci1juJd5v79EE9FEZrzg
 NUdnHuQnCDdmFVPZXsZZWaxGjwb+vX+/pBJL+YQaIwHVzxVCK7G+rRIlAld8WigEXoGP
 C/cl2Cln3Aj/r7Vfj+mSDM66l0PYpz0dpT26zuwBIDX7G+3J/LhUim417oP/+s1wtb6u
 8kyeroJtsixB+wKgEW77ods4UbZ106ZC/l597uT2Mb6yvDmJKB+Qjo5w67ZCXM41/xLt
 TXTeZimwKvAkk9iCRfskS7nSsrFZTa4mOprh0ZMmSSNWmskbYurDN7ph8UhwO6ma0DQn
 +Rfg==
X-Gm-Message-State: AC+VfDwFO3NCcUx8SE1c00gVzx+Bien0CM0uexyXBM02yjVUvigOeLZo
 nLuYN96qgk3h/POGgBhJskbfOBPgxjjhBg==
X-Google-Smtp-Source: ACHHUZ4FrlaNOCe9A/NSXOtCfLcJqrdb0d5vhxedveKhlPmgLySLFg7xI9d6ZfBHgSXHE451tZh5lQ==
X-Received: by 2002:a17:907:1693:b0:94a:35d1:59a with SMTP id
 hc19-20020a170907169300b0094a35d1059amr6948272ejc.14.1685605107918; 
 Thu, 01 Jun 2023 00:38:27 -0700 (PDT)
Received: from Zen2.lab.linutronix.de. (drugstore.linutronix.de.
 [80.153.143.164]) by smtp.gmail.com with ESMTPSA id
 m13-20020a170906160d00b0095342bfb701sm10340175ejd.16.2023.06.01.00.38.27
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 01 Jun 2023 00:38:27 -0700 (PDT)
From: Alexander Kanavin <alex.kanavin@gmail.com>
X-Google-Original-From: Alexander Kanavin <alex@linutronix.de>
To: grub-devel@gnu.org
Cc: Alexander Kanavin <alex@linutronix.de>
Subject: [PATCH 2/3] grub-core/genmoddep.awk: ensure output is deterministic
Date: Thu,  1 Jun 2023 09:38:19 +0200
Message-Id: <20230601073820.307470-2-alex@linutronix.de>
X-Mailer: git-send-email 2.30.2
In-Reply-To: <20230601073820.307470-1-alex@linutronix.de>
References: <20230601073820.307470-1-alex@linutronix.de>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::536;
 envelope-from=alex.kanavin@gmail.com; helo=mail-ed1-x536.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Thu, 01 Jun 2023 07:38:37 -0000

The output in moddep.lst generated from syminfo.lst using
genmoddep.awk is not deterministic since the order of the dependencies on
each line can vary depending on how awk sorts the values in the array.

Be deterministic in the output by sorting the dependencies on each line.

Signed-off-by: Alexander Kanavin <alex@linutronix.de>
---
 grub-core/genmoddep.awk | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/grub-core/genmoddep.awk b/grub-core/genmoddep.awk
index 04c2863e5..247436392 100644
--- a/grub-core/genmoddep.awk
+++ b/grub-core/genmoddep.awk
@@ -59,7 +59,9 @@ END {
     }
     modlist = ""
     depcount[mod] = 0
-    for (depmod in uniqmods) {
+    n = asorti(uniqmods, w)
+    for (i = 1; i <= n; i++) {
+      depmod = w[i]
       modlist = modlist " " depmod;
       inverse_dependencies[depmod] = inverse_dependencies[depmod] " " mod
       depcount[mod]++
-- 
2.30.2


