Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1p2BBp-0001m7-E4
	for mharc-grub-devel@gnu.org; Mon, 05 Dec 2022 08:07:21 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <zhangboyang.id@gmail.com>)
 id 1p2BBB-0001c4-P5
 for grub-devel@gnu.org; Mon, 05 Dec 2022 08:06:46 -0500
Received: from mail-pl1-x631.google.com ([2607:f8b0:4864:20::631])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <zhangboyang.id@gmail.com>)
 id 1p2BBA-0003GX-33
 for grub-devel@gnu.org; Mon, 05 Dec 2022 08:06:41 -0500
Received: by mail-pl1-x631.google.com with SMTP id y17so10741480plp.3
 for <grub-devel@gnu.org>; Mon, 05 Dec 2022 05:06:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20210112;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=bZevsz0as5hWcc8596o9hlfhWbyg7H4dwhOmQCOXPgM=;
 b=b7q7hknrIBkPirzChqAfy4y8n0PxN2+ewZrYVV1W2UqLrDZ1lyNyDxTql2iR+SZyKe
 5DgorbvOHcN6xizadwMSmpkfC1h7svE58CzvjvQ8hcTT7x19x7Dbx4+xEP+ZEYCnqjqF
 9Uc7knkpcW8GJ7WiKdONIPwvhnzAJhkQ1us13LecR7MZ0qxSfM5Xs4VBFFtkOOoVZDYW
 q+edC1EPBxHJGdcFZXbLTzSZwU8MQ+fbfOJRwaz7LE7UjrmRrSP3EpyBavlKXHdYLIAN
 3CvNTKnT212hiF/4/IxvOhiwg5lah3DxvICtzMn4464DYNJTLShgVx4yQ17LjJAbRvdN
 iehw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=bZevsz0as5hWcc8596o9hlfhWbyg7H4dwhOmQCOXPgM=;
 b=WUTpZ3OsAncXTzDTGKjW/GBLKAzuB0VNz8JDQRoU4LpdicW93RTp6Qq0OqDCEOkKuE
 M705zFk2j6iKnmKeWQoh7RHY1sW01ydpWAXQ/Cu4ioM0MJT6r7ReCz4lFQTrMzXECKj2
 Sb0l+zrTeC65nOXjEgAakvNOfs5hRdMFO3BGOxXEhLrB6EfV5i+zvXLLlpSEw4LMBcqG
 CXXiMsfApN1hqb5lye+0NaGEqb1F/KcWvZm2Xu4pPeoE4d21AL3GwZHqpdx6nv1MMSJ6
 vCR7/Z5AOcqkf/2FXZaJ2DKkBG6CcM/jxKnMSBSfeOk+HsosaKOHgd5CzncUatHRj4Am
 Bwhg==
X-Gm-Message-State: ANoB5pmjzoHfcG73eUuXP8WfOrbfX2xZsCjjkcRiqCD7/m39Jyrz1Aei
 XbX322ybsa/uNA2v29RH4V+3lCwXY0fjPw==
X-Google-Smtp-Source: AA0mqf5Gi7o7BGf7RmWltdX2W8xR9YGqRe7PeE5H05/P69ff0DH+bE9mZwV4NCHblBo45heNjfn0rw==
X-Received: by 2002:a17:90a:9606:b0:213:2411:50e8 with SMTP id
 v6-20020a17090a960600b00213241150e8mr86952576pjo.181.1670245598929; 
 Mon, 05 Dec 2022 05:06:38 -0800 (PST)
Received: from localhost.localdomain
 (ec2-13-113-80-70.ap-northeast-1.compute.amazonaws.com. [13.113.80.70])
 by smtp.gmail.com with ESMTPSA id
 ij27-20020a170902ab5b00b00188f7ad561asm10522441plb.249.2022.12.05.05.06.36
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 05 Dec 2022 05:06:38 -0800 (PST)
From: Zhang Boyang <zhangboyang.id@gmail.com>
To: grub-devel@gnu.org
Cc: steve@einval.com, rharwood@redhat.com, mchang@suse.com,
 Zhang Boyang <zhangboyang.id@gmail.com>
Subject: [RFC PATCH 4/4] kern/efi/sb: Use shim to verify font files
Date: Mon,  5 Dec 2022 21:06:05 +0800
Message-Id: <20221205130605.250715-5-zhangboyang.id@gmail.com>
X-Mailer: git-send-email 2.30.2
In-Reply-To: <20221205130605.250715-1-zhangboyang.id@gmail.com>
References: <20221205130605.250715-1-zhangboyang.id@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::631;
 envelope-from=zhangboyang.id@gmail.com; helo=mail-pl1-x631.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Mon, 05 Dec 2022 13:07:01 -0000

Since font files can be wrapped as PE images by grub-wrap, use shim to
verify font files if Secure Boot is enabled. To prevent other PE files
(e.g. kernel images) used as wrappers, it only allows files marked as
Windows GUI used as wrappers.

Signed-off-by: Zhang Boyang <zhangboyang.id@gmail.com>
---
 grub-core/kern/efi/sb.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/grub-core/kern/efi/sb.c b/grub-core/kern/efi/sb.c
index 4fb751d8a..a86763232 100644
--- a/grub-core/kern/efi/sb.c
+++ b/grub-core/kern/efi/sb.c
@@ -141,6 +141,10 @@ static struct pe_requirements kernel_pe_requirements = {
   .subsystem = GRUB_PE32_SUBSYSTEM_EFI_APPLICATION,
 };
 
+static struct pe_requirements wrapper_pe_requirements = {
+  .subsystem = GRUB_PE32_SUBSYSTEM_WINDOWS_GUI,
+};
+
 static grub_err_t
 shim_lock_verifier_init (grub_file_t io __attribute__ ((unused)),
 			 enum grub_file_type type,
@@ -163,6 +167,11 @@ shim_lock_verifier_init (grub_file_t io __attribute__ ((unused)),
       *flags = GRUB_VERIFY_FLAGS_SINGLE_CHUNK;
       return GRUB_ERR_NONE;
 
+    case GRUB_FILE_TYPE_FONT:
+      *context = &wrapper_pe_requirements;
+      *flags = GRUB_VERIFY_FLAGS_SINGLE_CHUNK;
+      return GRUB_ERR_NONE;
+
     /* Files that do not affect secureboot state. */
     case GRUB_FILE_TYPE_NONE:
     case GRUB_FILE_TYPE_LOOPBACK:
-- 
2.30.2


