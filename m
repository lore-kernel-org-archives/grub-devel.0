Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1pFLn9-00012t-4N
	for mharc-grub-devel@gnu.org; Tue, 10 Jan 2023 16:04:19 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1pFLn7-00011B-F8
 for grub-devel@gnu.org; Tue, 10 Jan 2023 16:04:17 -0500
Received: from mail-pj1-x102f.google.com ([2607:f8b0:4864:20::102f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1pFLn6-0001oc-0x
 for grub-devel@gnu.org; Tue, 10 Jan 2023 16:04:17 -0500
Received: by mail-pj1-x102f.google.com with SMTP id
 o1-20020a17090a678100b00219cf69e5f0so17827949pjj.2
 for <grub-devel@gnu.org>; Tue, 10 Jan 2023 13:04:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to;
 bh=DY5XdgBz6o+Ng5Bwb1XWR0E4AQyoX6vxb+3Bs03+SQ0=;
 b=wCQzhF1oU1KUAj+idhfVoxIrye0IpSg9RzpmhADvUjXEYEIT73pjO4N2qVr2lxNxsH
 EyVTXMxfBb54/pQlY4/bRyY0MX97Fy+0VcIf4tEqDvRjPf0chbARVi1Z3skxoeskmZrA
 KnEB2wBeyEmpNSCM65pOxGtYAUr16RpNzKzQdT7JmKjBOcCZpIavNDT3rqywfba6ORkY
 NCZ2Uco4ewh+W+f3V4nRLXO8OLa76ZZSUgDTRC+X6wzJpdmlbCWmGVvfGIWVqqvvQaYg
 T1H9T8Up+X01zmND8GcXCieDx+8fL/vNfcgopseJC/6VDTqTL5RxUD0tTic7pNfIE5SL
 U/0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=DY5XdgBz6o+Ng5Bwb1XWR0E4AQyoX6vxb+3Bs03+SQ0=;
 b=MoHTDj4e0yvWRWADYT+WOZaEt5gCrox76C9U+Cza1oBQ3uXlbf1Sjdr9ZhywGVFmF3
 GwB9OOVW8snXWRuDpHKBhCu4zlWHSP2g8QDMR00ThEI4TgRgWcJsfsR2NrtZNa+kq15K
 kEEmgwGfDv1/gmagxGV3EXcZdlSkznkeggOZNsSyySm+d7rL3dZLp3jwsRQhKrve+iEv
 LVgEp+z77HK/XDk7GVLg1oOeMYt8dKojZ+ACr+DB0NVAtWKpj0Ow4p1H2jKENLDl9J3A
 3q9QImiAwtU/d5hl3/Be4FXsblf3/GwqTuX4JbE+Qc8aIfc87xWl8IZr5oq6Q0eojngr
 garQ==
X-Gm-Message-State: AFqh2korrf9cNjwY3NhZA3NWjoNGLUX4T9wVEGdPOzGW3ZKOvWtjl515
 4m3al2R6I+mj3Iwry5byL5Hc767M8xRMMgml
X-Google-Smtp-Source: AMrXdXvPd2iVVG2WoN6KljsGWy5f4xzSF/6TqDI1AseJOccZgjXmhI9+sZwCCnD3If2NtNjYTWFvyg==
X-Received: by 2002:a05:6a21:3a94:b0:9d:efbe:52c3 with SMTP id
 zv20-20020a056a213a9400b0009defbe52c3mr18805514pzb.51.1673384653676; 
 Tue, 10 Jan 2023 13:04:13 -0800 (PST)
Received: from crass-HP-ZBook-15-G2.lan ([199.254.238.56])
 by smtp.gmail.com with ESMTPSA id
 u9-20020a170903124900b00174c1855cd9sm8484132plh.267.2023.01.10.13.04.11
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 10 Jan 2023 13:04:12 -0800 (PST)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org,
	Daniel Kiper <dkiper@net-space.pl>
Cc: Glenn Washburn <development@efficientek.com>
Subject: [PATCH] gdbstub: Unregister gdbstub_break when unloading module
Date: Tue, 10 Jan 2023 15:03:59 -0600
Message-Id: <20230110210359.1245976-1-development@efficientek.com>
X-Mailer: git-send-email 2.34.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::102f;
 envelope-from=development@efficientek.com; helo=mail-pj1-x102f.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Tue, 10 Jan 2023 21:04:18 -0000

Signed-off-by: Glenn Washburn <development@efficientek.com>
---
 grub-core/gdb/gdb.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/grub-core/gdb/gdb.c b/grub-core/gdb/gdb.c
index 1818cb6f8e..9e091ee1bc 100644
--- a/grub-core/gdb/gdb.c
+++ b/grub-core/gdb/gdb.c
@@ -98,6 +98,7 @@ GRUB_MOD_INIT (gdb)
 GRUB_MOD_FINI (gdb)
 {
   grub_unregister_command (cmd);
+  grub_unregister_command (cmd_break);
   grub_unregister_command (cmd_stop);
   grub_gdb_idtrestore ();
 }
-- 
2.34.1


