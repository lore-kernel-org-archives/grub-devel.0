Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lG8eZ-0006b1-2T
	for mharc-grub-devel@gnu.org; Sat, 27 Feb 2021 18:05:39 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:50636)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <javierm@redhat.com>)
 id 1lG8eX-0006ar-6C
 for grub-devel@gnu.org; Sat, 27 Feb 2021 18:05:37 -0500
Received: from us-smtp-delivery-124.mimecast.com ([216.205.24.124]:29868)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_CBC_SHA1:256)
 (Exim 4.90_1) (envelope-from <javierm@redhat.com>)
 id 1lG8eU-0003E9-AT
 for grub-devel@gnu.org; Sat, 27 Feb 2021 18:05:36 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1614467130;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding;
 bh=qS3gHPf8MMJCfJnPAnnWEUaySLgUlsQU1sXiTN+83OI=;
 b=TKjL+SsRjo2t+YKatSPXm4F3r5IGEtUDsIdM/rd7DrIJvqOKCITJWxI8FfD+JleDHhfsAu
 4SLFymJ7t6ywzS4l2XIrJYGxLBl6xi4djiQEn2u4Z0Wz0yh8KiiTQACgSdGT5pKr0Bv6kC
 Jip2KVT3JuFbiPs4R2Up+bUgF+ecF5s=
Received: from mail-wr1-f70.google.com (mail-wr1-f70.google.com
 [209.85.221.70]) (Using TLS) by relay.mimecast.com with ESMTP id
 us-mta-449-IoGq3xDPNhmsDuOT-odEiw-1; Sat, 27 Feb 2021 18:05:29 -0500
X-MC-Unique: IoGq3xDPNhmsDuOT-odEiw-1
Received: by mail-wr1-f70.google.com with SMTP id d7so7063209wri.23
 for <grub-devel@gnu.org>; Sat, 27 Feb 2021 15:05:29 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:from:to:cc:subject:date:message-id:mime-version
 :content-transfer-encoding;
 bh=qS3gHPf8MMJCfJnPAnnWEUaySLgUlsQU1sXiTN+83OI=;
 b=VoDQcKyFfFW+mcAR0uBUnYHKF522U+GSQ+4Ls69Oa4A7tCjhS8ErNrOCj69OkQMrVG
 cgWDtabwEFSt8YrRMw3uVPZcnHDx+u4+1fKF67z33ms7CZD8XHBQPp0+8JHY1kdeG5D5
 IohcHF2zhoZ87yrGXbYHxqrWJM/tgRlfx13rL8Eg5B6fnp9b3UIJ/MrxxHJiNcdnyqOv
 HEZtuwEBKJPWR6W7Ep+SLr4GOes8lx7QRyRGFx/dH9byR+xiWH8vt8ksdDPe5kRM1hhh
 rYQZTL2jL8jpqC7x/8YTQQWyQHIwqFsKneF07vEXhn17aCcqk8YBl4V/97TNqxc1+GzW
 oEyQ==
X-Gm-Message-State: AOAM532f2hDBYo+3ztquL4CICt3AFvkOEDIThlb++6GOTeQIoTlFtaYq
 BVUkviACAEMmMK8q2WF6ikRZLfYZOAazwNKIpOOHUE4/3ZSDo1aIC2ggbJSrDKmsB8PCDiPEtmt
 jA1G13y0XFcAnTD5CXiDa5Xq1Qoi1ZZdiGrkOiYtnRNntX7A3y6x2Vi/gTNbZpQ==
X-Received: by 2002:adf:fe48:: with SMTP id m8mr8483967wrs.135.1614467127869; 
 Sat, 27 Feb 2021 15:05:27 -0800 (PST)
X-Google-Smtp-Source: ABdhPJwFRuOF/YB/RtYNtbq++SUGGWlHZSF3PISqEiS2BZd5J5pjQ8gidtjqjs3FpMquNMgfUJI3QA==
X-Received: by 2002:adf:fe48:: with SMTP id m8mr8483954wrs.135.1614467127606; 
 Sat, 27 Feb 2021 15:05:27 -0800 (PST)
Received: from minerva.home ([92.176.231.106])
 by smtp.gmail.com with ESMTPSA id l15sm17247700wmh.21.2021.02.27.15.05.26
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 27 Feb 2021 15:05:27 -0800 (PST)
From: Javier Martinez Canillas <javierm@redhat.com>
To: grub-devel@gnu.org
Cc: Javier Martinez Canillas <javierm@redhat.com>,
 Daniel Kiper <daniel.kiper@oracle.com>
Subject: [PATCH] tpm: Don't propagate measurement failures to the verifiers
 layer
Date: Sun, 28 Feb 2021 00:05:05 +0100
Message-Id: <20210227230505.2024714-1-javierm@redhat.com>
X-Mailer: git-send-email 2.29.2
MIME-Version: 1.0
Authentication-Results: relay.mimecast.com;
 auth=pass smtp.auth=CUSA124A263 smtp.mailfrom=javierm@redhat.com
X-Mimecast-Spam-Score: 0
X-Mimecast-Originator: redhat.com
Content-Transfer-Encoding: 8bit
Content-Type: text/plain; charset="US-ASCII"
Received-SPF: pass client-ip=216.205.24.124; envelope-from=javierm@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Sat, 27 Feb 2021 23:05:37 -0000

Currently if an EFI firmware fails to do a TPM measurement for a file, the
error will be propagated to the verifiers framework which will prevent it
to be opened.

This mean that buggy firmwares will lead to the system not booting because
files won't be allowed to be loaded. But a failure to do a TPM measurement
isn't expected to be a fatal error that causes the system to be unbootable.

To avoid this, don't return errors from .write and .verify_string callbacks
and just print a debug message in the case of a TPM measurement failure.

Signed-off-by: Javier Martinez Canillas <javierm@redhat.com>
---

 grub-core/commands/tpm.c | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/grub-core/commands/tpm.c b/grub-core/commands/tpm.c
index 2052c36eaba..24874ffacbc 100644
--- a/grub-core/commands/tpm.c
+++ b/grub-core/commands/tpm.c
@@ -42,7 +42,11 @@ grub_tpm_verify_init (grub_file_t io,
 static grub_err_t
 grub_tpm_verify_write (void *context, void *buf, grub_size_t size)
 {
-  return grub_tpm_measure (buf, size, GRUB_BINARY_PCR, context);
+  grub_err_t status = grub_tpm_measure (buf, size, GRUB_BINARY_PCR, context);
+
+  if (status)
+    grub_dprintf ("tpm", "Measuring buffer failed: %d\n", status);
+  return GRUB_ERR_NONE;
 }
 
 static grub_err_t
@@ -66,15 +70,17 @@ grub_tpm_verify_string (char *str, enum grub_verify_string_type type)
     }
   description = grub_malloc (grub_strlen (str) + grub_strlen (prefix) + 1);
   if (!description)
-    return grub_errno;
+    return GRUB_ERR_NONE;
   grub_memcpy (description, prefix, grub_strlen (prefix));
   grub_memcpy (description + grub_strlen (prefix), str,
 	       grub_strlen (str) + 1);
   status =
     grub_tpm_measure ((unsigned char *) str, grub_strlen (str),
 		      GRUB_STRING_PCR, description);
+  if (status)
+    grub_dprintf ("tpm", "Measuring string %s failed: %d\n", str, status);
   grub_free (description);
-  return status;
+  return GRUB_ERR_NONE;
 }
 
 struct grub_file_verifier grub_tpm_verifier = {
-- 
2.29.2


