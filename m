Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1maSK7-00069Y-P5
	for mharc-grub-devel@gnu.org; Tue, 12 Oct 2021 20:40:47 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:36628)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1maSJr-0005rf-HB
 for grub-devel@gnu.org; Tue, 12 Oct 2021 20:40:32 -0400
Received: from mail-qv1-xf2d.google.com ([2607:f8b0:4864:20::f2d]:46052)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1maSJi-0000Q0-TI
 for grub-devel@gnu.org; Tue, 12 Oct 2021 20:40:28 -0400
Received: by mail-qv1-xf2d.google.com with SMTP id j12so716740qvk.12
 for <grub-devel@gnu.org>; Tue, 12 Oct 2021 17:40:22 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=from:to:cc:subject:date:message-id:in-reply-to:references
 :mime-version:content-transfer-encoding;
 bh=jEtGlxKUngdukwMZ0yRu+qzv9whShg34yodRPYJvdG8=;
 b=bK5PxfxIzrGIliuxeZ20JSOyGKG4JJBhz6TihWzc9OZ5zAFeixwLAMTHmXWwiwz11W
 oTZVSMxyb/b74ZcMsVDREvCAywjNeEmE7DdZ/eawj4ypDZ4P+PXSqNFubwPtLMIpRg2t
 jWJ33lrua+GmBS4uwo3b8rn+uj4QPQB5HvwZ948eUCegk7N9lFhORfiJjgXeUORksXoN
 0nDSAyAtMp2tUCuIX6sckzTYLZ4ohKNOrM/vMZOcre8/O6YACtw3P6cIj5sPzkeiKPmA
 ovIlaKM2vPPgR8Z5eVANOKN+rM2Zt4wysmkW9l25Vln5QU2H5w1hG8CIVaaG6jDrHEpU
 Tu1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:from:to:cc:subject:date:message-id:in-reply-to
 :references:mime-version:content-transfer-encoding;
 bh=jEtGlxKUngdukwMZ0yRu+qzv9whShg34yodRPYJvdG8=;
 b=3Kz3yATRCEvTLKy+KexLRoBbeI5RumlIR9OoVPJGOvvmrP69AlzyO7NFJdXqaRjPLZ
 ik/qaGFiSY/1O62TwjSAbsDV2cml1B2mw+xovj4eS53c3BqsN9T5+CxLe4MquQDyaJW6
 mN46GkGdMtXKZnlE3uPmX+hD/dP+KChNkH9QEzlZ1BJhLI3tdJ8k/2Zvsk7RaeDZJIhf
 wvMg1sd7RQq+WRi0fJTqnSaQ7+X3oFBZdJSIjF3ISIL6hTp8kNDcmU4czCK0gZWWN0T7
 SIY/F+VsTrQLkG9DnWPFAL9LSkX7i9Do4kLe6ZQTPYtGAd5rGQ0Op9J+jvKuZncaOIyt
 IA5g==
X-Gm-Message-State: AOAM533euvVjGFDLxNBExYj9II5XhrSmleh8+6nNdAkctBmNYhPjnbsz
 VHowM30hTsB+qnQ4gvlsPF3dwzRnrlDKuw==
X-Google-Smtp-Source: ABdhPJxXbkdgHvqDR0cdfSH8BnH9y037wz+5zpOVh/pOXyo1VyZyEERjaf8NiX74XQFvnx0H+vVDKg==
X-Received: by 2002:ad4:5bcf:: with SMTP id t15mr19580800qvt.59.1634085621830; 
 Tue, 12 Oct 2021 17:40:21 -0700 (PDT)
Received: from localhost.localdomain ([37.218.244.251])
 by smtp.gmail.com with ESMTPSA id x18sm6682367qkx.94.2021.10.12.17.40.20
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 12 Oct 2021 17:40:21 -0700 (PDT)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org,
	Daniel Kiper <daniel.kiper@oracle.com>
Cc: Glenn Washburn <development@efficientek.com>
Subject: [PATCH v4 3/9] tests: Add set -e to missing tests
Date: Tue, 12 Oct 2021 19:39:57 -0500
Message-Id: <a061a35f5b426cac0d69bdd8dbf9bfcf495e6003.1634084103.git.development@efficientek.com>
X-Mailer: git-send-email 2.27.0
In-Reply-To: <cover.1634084103.git.development@efficientek.com>
References: <cover.1634084103.git.development@efficientek.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::f2d;
 envelope-from=development@efficientek.com; helo=mail-qv1-xf2d.google.com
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
X-List-Received-Date: Wed, 13 Oct 2021 00:40:36 -0000

This helps to ensure that error codes do not get ignored.

Signed-off-by: Glenn Washburn <development@efficientek.com>
---
 tests/grub_cmd_test.in        | 1 +
 tests/grub_script_blockarg.in | 1 +
 tests/test_sha512sum.in       | 1 +
 3 files changed, 3 insertions(+)

diff --git a/tests/grub_cmd_test.in b/tests/grub_cmd_test.in
index 3399eb292..dac6f7d6a 100644
--- a/tests/grub_cmd_test.in
+++ b/tests/grub_cmd_test.in
@@ -1,4 +1,5 @@
 #! @BUILD_SHEBANG@
+set -e
 
 # create a randome file
 empty="`mktemp "${TMPDIR:-/tmp}/tmp.XXXXXXXXXX"`" || exit 1
diff --git a/tests/grub_script_blockarg.in b/tests/grub_script_blockarg.in
index 6ea9b8c3d..134a43b05 100644
--- a/tests/grub_script_blockarg.in
+++ b/tests/grub_script_blockarg.in
@@ -1,4 +1,5 @@
 #! @BUILD_SHEBANG@
+set -e
 
 # Run GRUB script in a Qemu instance
 # Copyright (C) 2010  Free Software Foundation, Inc.
diff --git a/tests/test_sha512sum.in b/tests/test_sha512sum.in
index 027092a8b..d97b7ae2c 100644
--- a/tests/test_sha512sum.in
+++ b/tests/test_sha512sum.in
@@ -1,4 +1,5 @@
 #! @BUILD_SHEBANG@
+set -e
 
 # create a randome file
 file="`mktemp "${TMPDIR:-/tmp}/tmp.XXXXXXXXXX"`" || exit 1
-- 
2.27.0


