Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1o1EsQ-0004xi-S0
	for mharc-grub-devel@gnu.org; Tue, 14 Jun 2022 18:19:10 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:58280)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <nvinson234@gmail.com>)
 id 1o1EsO-0004wn-Rv
 for grub-devel@gnu.org; Tue, 14 Jun 2022 18:19:08 -0400
Received: from mail-qt1-x82e.google.com ([2607:f8b0:4864:20::82e]:34358)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <nvinson234@gmail.com>)
 id 1o1EsK-0002tY-1x
 for grub-devel@gnu.org; Tue, 14 Jun 2022 18:19:08 -0400
Received: by mail-qt1-x82e.google.com with SMTP id l3so5834294qtp.1
 for <grub-devel@gnu.org>; Tue, 14 Jun 2022 15:19:03 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20210112;
 h=from:to:cc:subject:date:message-id:mime-version
 :content-transfer-encoding;
 bh=mvOVFAO/roTOqzHD1CIQXNhu6Z56A1k/aEq/p2RkUSw=;
 b=R2on2cSYy+u+G4Bb4n82PgefQcWL4243Akl3QKZuwMLsnWHvHCnZXylQ4Lq4nqQqVb
 9PrhnqA+shuBJFILBwKdKE8lcfE8p8NP8b/lg7SpCJPaplkfWDlAJ2IpbwPtmtKzpsCa
 Hk7MjavUGImB/EtZ8Se7q2RQWX5QH8FI41NKZfzG7V1/NrXqRLlltTTlAjQWTu/Epdxp
 lPHXE6zMSrzCN/7Y0jWZv9kU3kwWQduz/Oh7awfVV5q9nRY+PsHwkU1kN3AGbkya+GW7
 yxYzAf4kH4+ik1UgZeSgSKiLBAltmd6D2u4jkn4fC7WIQhD+8w1Io4SgdS+TP61Qgtro
 PqdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:from:to:cc:subject:date:message-id:mime-version
 :content-transfer-encoding;
 bh=mvOVFAO/roTOqzHD1CIQXNhu6Z56A1k/aEq/p2RkUSw=;
 b=xWEAcfl+F5zqmH8yQXOT4v08BuEvbabhMCd025MdRLDNuzId4Eg7Gb45SnhSSKjhCq
 yxoHVWQlUg1P/49RV7IsBHhPWBqNs6Hq274+QisPVeXeyj9DAiyN5IsKgZsH4DeA3nnV
 MkEy7fVb6YpmAcsX2QU+i1QVzFhZx+SaWS1w2DS5uVnvl/n3mywyMUSf9pB77kIYkyEx
 ZlbecB9jI1Y4DQ8aa43Ud+W/UuQ6DnXLx82NsBs4r9nNPJi6fRgwqMIot/3hrZK/FFgw
 ifrl0RqJHW6P/V44w/7Z08V9iJQzpdaN0sasPPnZ7Y49yY0Ywe8LxIAC5qlvYnqIpXBF
 YvhQ==
X-Gm-Message-State: AOAM533Mf5hfVfeF340K4ApNJp9ozRaM5E84bx2vPdMxpY14lwoPdZc7
 iRqfmWpI90sG1OaY3UduVrU2UkzCdwg=
X-Google-Smtp-Source: ABdhPJwoSiFFr6fXYIY6vJMmPL16+OTQ/1I/aMopKvnotruCVXj4P2CXLUA8EThj2LR3lPsyg0cloA==
X-Received: by 2002:ac8:7dc9:0:b0:304:ea31:4247 with SMTP id
 c9-20020ac87dc9000000b00304ea314247mr6186604qte.561.1655245142231; 
 Tue, 14 Jun 2022 15:19:02 -0700 (PDT)
Received: from localhost.localdomain ([2602:ae:1883:e000:e23f:49ff:fe19:abd0])
 by smtp.googlemail.com with ESMTPSA id
 ay42-20020a05620a17aa00b006a3296726e2sm10199979qkb.43.2022.06.14.15.19.00
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 14 Jun 2022 15:19:01 -0700 (PDT)
From: Nicholas Vinson <nvinson234@gmail.com>
To: grub-devel@gnu.org
Cc: Nicholas Vinson <nvinson234@gmail.com>
Subject: [PATCH] configure.ac: warn if stack-protector not allowed
Date: Tue, 14 Jun 2022 18:19:00 -0400
Message-Id: <d700463b3350785961f55a4b4314e0e02549427e.1655244900.git.nvinson234@gmail.com>
X-Mailer: git-send-email 2.35.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::82e;
 envelope-from=nvinson234@gmail.com; helo=mail-qt1-x82e.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_PASS=-0.001, T_SCC_BODY_TEXT_LINE=-0.01,
 T_SPF_HELO_TEMPERROR=0.01 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Tue, 14 Jun 2022 22:19:09 -0000

Previous version of configure.ac would error out when
--enable-stack-protector was given and a selected GRUB platform did not
support the flag.  The new behavior is to warn that the flag is not
supported and force disable it for that platform.

Signed-off-by: Nicholas Vinson <nvinson234@gmail.com>
---
 configure.ac | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/configure.ac b/configure.ac
index 57fb70945..9bdc102b2 100644
--- a/configure.ac
+++ b/configure.ac
@@ -1349,7 +1349,8 @@ if test "x$enable_stack_protector" = xno; then
     TARGET_CFLAGS="$TARGET_CFLAGS -fno-stack-protector"
   fi
 elif test "x$platform" != xefi; then
-  AC_MSG_ERROR([--enable-stack-protector is only supported on EFI platforms])
+  AC_MSG_WARN([--enable-stack-protector is only supported on EFI platforms])
+  enable_stack_protector=no
 elif test "x$ssp_global_possible" != xyes; then
   AC_MSG_ERROR([--enable-stack-protector is not supported (compiler doesn't support -mstack-protector-guard=global)])
 else
-- 
2.35.1


