Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1p2BBj-0001ig-D2
	for mharc-grub-devel@gnu.org; Mon, 05 Dec 2022 08:07:21 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <zhangboyang.id@gmail.com>)
 id 1p2BBA-0001by-K1
 for grub-devel@gnu.org; Mon, 05 Dec 2022 08:06:46 -0500
Received: from mail-pf1-x434.google.com ([2607:f8b0:4864:20::434])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <zhangboyang.id@gmail.com>)
 id 1p2BB8-0003GK-N2
 for grub-devel@gnu.org; Mon, 05 Dec 2022 08:06:40 -0500
Received: by mail-pf1-x434.google.com with SMTP id x66so11287553pfx.3
 for <grub-devel@gnu.org>; Mon, 05 Dec 2022 05:06:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20210112;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=f98OuTqNQFVqDc7IGsGFBz30ueP0dfkPEdv40CTt8Xc=;
 b=DzQ2MrAiIs07gITe6S99TNWHGxvRsSB6zxwGNHd2kknfrdCOXEl42fayxJWE7elIdQ
 XuUY8Jk6q+sWWTn0SvzzTe7jQjDqZbTuq2/vxKqi22gPCZg+W4AXgIjZ2QYFjO+fAPD+
 P+VnreF4rVHRz/orYc08AzR5XZ+gDm/wxjensa5HcT3jAtBYcEC+mPvlYtTx/A/2knMK
 2D3TDeIC6p7EGUdOqUZlsbJu4ZaeRSDsKNTCu+YWHu722+PltpR1XyvuQjcnSOMyK+aH
 Ro9NmvRLdUK7U0Nyl2aJPQ8PTPkUQrwbtylGB2hCS3lvLFVlYP4mz3kacc/BrlAMv/5L
 ef7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=f98OuTqNQFVqDc7IGsGFBz30ueP0dfkPEdv40CTt8Xc=;
 b=4uBw7FH1yIcthbhATI/hKD3dnnlyznjZ6A9ZrUe1rdmZUyenVEJRcuihs+Ez9l5VTx
 yQeP//bNQDZEaNZ/FWbb0j6Wk0vaUPRTnYSQ83952dxru7F22/mP1iSnSlvLJJjaxgbH
 Ui/n54TXO054rL+ZxCjjqCYpoLMeeeIU5ndS2J7gNf+Mp7mvmdHyaCwGILJM5ay6Cpc5
 5jhTNZOSlFW7symCP4Z7QVw4HOfCWAhxxhCXPPLc7OZZmZAzcWuSBkKdnTf0jQf49OR9
 yT764E/+u+/dR9mSz+ZVL4sF+7qpZ/cwqcLVNsJqjDBjFxBAoh1QV0qzU3SfP/jycZM9
 MICQ==
X-Gm-Message-State: ANoB5pmHudQLpWF/AVeCmPcr8fO7TdC2Py3k70ki31FubdFhQghFpY2M
 mId4jlh8OvxxpoRfAAwYrDi18awxI73+ZQ==
X-Google-Smtp-Source: AA0mqf63a1QTnyYexyLeaIxfU7wWiA8BU9zPckL3a96AX0GMwoiHmIUUK4e4DRy2jYO4iEejFHkYFg==
X-Received: by 2002:a62:1792:0:b0:56b:e975:cf98 with SMTP id
 140-20020a621792000000b0056be975cf98mr66284560pfx.63.1670245595265; 
 Mon, 05 Dec 2022 05:06:35 -0800 (PST)
Received: from localhost.localdomain
 (ec2-13-113-80-70.ap-northeast-1.compute.amazonaws.com. [13.113.80.70])
 by smtp.gmail.com with ESMTPSA id
 ij27-20020a170902ab5b00b00188f7ad561asm10522441plb.249.2022.12.05.05.06.32
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 05 Dec 2022 05:06:34 -0800 (PST)
From: Zhang Boyang <zhangboyang.id@gmail.com>
To: grub-devel@gnu.org
Cc: steve@einval.com, rharwood@redhat.com, mchang@suse.com,
 Zhang Boyang <zhangboyang.id@gmail.com>
Subject: [RFC PATCH 3/4] kern/efi/sb: Set requirements for PE images
Date: Mon,  5 Dec 2022 21:06:04 +0800
Message-Id: <20221205130605.250715-4-zhangboyang.id@gmail.com>
X-Mailer: git-send-email 2.30.2
In-Reply-To: <20221205130605.250715-1-zhangboyang.id@gmail.com>
References: <20221205130605.250715-1-zhangboyang.id@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::434;
 envelope-from=zhangboyang.id@gmail.com; helo=mail-pf1-x434.google.com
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

There is a problem in shim lock verifier after PE wrappers created by
grub-wrap are introduced. The shim lock verifier always says a file is
ok as long as shim says that file is ok, so there is a possibility that
wrappers may be used as kernel images, leading to crashes or
vulnerabilities.

This patch fixes the problem by introducing PE requirements checks to
shim lock verifier. For kernel images, it now only says ok to files
marked as EFI Application (wrappers are marked as Windows GUI).

Signed-off-by: Zhang Boyang <zhangboyang.id@gmail.com>
---
 grub-core/kern/efi/sb.c | 37 +++++++++++++++++++++++++++++++++++--
 1 file changed, 35 insertions(+), 2 deletions(-)

diff --git a/grub-core/kern/efi/sb.c b/grub-core/kern/efi/sb.c
index db42c2539..4fb751d8a 100644
--- a/grub-core/kern/efi/sb.c
+++ b/grub-core/kern/efi/sb.c
@@ -113,12 +113,41 @@ grub_efi_get_secureboot (void)
   return secureboot;
 }
 
+struct pe_requirements {
+  grub_uint16_t subsystem;
+};
+
+static bool verify_pe_requirements (void *buf, grub_size_t size,
+				   struct pe_requirements *constraints)
+{
+  grub_uint32_t pe_image_header;
+  struct grub_pe_image_header *pe_hdr;
+  grub_uint16_t subsystem;
+
+  pe_image_header = grub_pe32_get_pe_image_header (buf, size);
+  if (pe_image_header == 0)
+    return false;
+  pe_hdr = (void *) ((char *) buf + pe_image_header);
+
+  grub_memcpy (&subsystem, &pe_hdr->optional_header.subsystem, sizeof (subsystem));
+  subsystem = grub_le_to_cpu16 (subsystem);
+  if (subsystem != constraints->subsystem)
+    return false;
+
+  return true;
+}
+
+static struct pe_requirements kernel_pe_requirements = {
+  .subsystem = GRUB_PE32_SUBSYSTEM_EFI_APPLICATION,
+};
+
 static grub_err_t
 shim_lock_verifier_init (grub_file_t io __attribute__ ((unused)),
 			 enum grub_file_type type,
-			 void **context __attribute__ ((unused)),
+			 void **context,
 			 enum grub_verify_flags *flags)
 {
+  *context = NULL;
   *flags = GRUB_VERIFY_FLAGS_NONE;
 
   switch (type & GRUB_FILE_TYPE_MASK)
@@ -130,6 +159,7 @@ shim_lock_verifier_init (grub_file_t io __attribute__ ((unused)),
     case GRUB_FILE_TYPE_XNU_KERNEL:
     case GRUB_FILE_TYPE_PLAN9_KERNEL:
     case GRUB_FILE_TYPE_EFI_CHAINLOADED_IMAGE:
+      *context = &kernel_pe_requirements;
       *flags = GRUB_VERIFY_FLAGS_SINGLE_CHUNK;
       return GRUB_ERR_NONE;
 
@@ -171,7 +201,7 @@ shim_lock_verifier_init (grub_file_t io __attribute__ ((unused)),
 }
 
 static grub_err_t
-shim_lock_verifier_write (void *context __attribute__ ((unused)), void *buf, grub_size_t size)
+shim_lock_verifier_write (void *context, void *buf, grub_size_t size)
 {
   grub_efi_shim_lock_protocol_t *sl = grub_efi_locate_protocol (&shim_lock_guid, 0);
 
@@ -181,6 +211,9 @@ shim_lock_verifier_write (void *context __attribute__ ((unused)), void *buf, gru
   if (sl->verify (buf, size) != GRUB_EFI_SUCCESS)
     return grub_error (GRUB_ERR_BAD_SIGNATURE, N_("bad shim signature"));
 
+  if (!verify_pe_requirements (buf, size, context))
+    return grub_error (GRUB_ERR_BAD_FILE_TYPE, N_("bad file type"));
+
   return GRUB_ERR_NONE;
 }
 
-- 
2.30.2


