Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1ndnmS-00060m-7E
	for mharc-grub-devel@gnu.org; Mon, 11 Apr 2022 02:44:08 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:40430)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1ndnlw-0005sW-Rs
 for grub-devel@gnu.org; Mon, 11 Apr 2022 02:43:36 -0400
Received: from mail-qt1-x835.google.com ([2607:f8b0:4864:20::835]:38699)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1ndnlv-0004iw-6Q
 for grub-devel@gnu.org; Mon, 11 Apr 2022 02:43:36 -0400
Received: by mail-qt1-x835.google.com with SMTP id z14so1400991qto.5
 for <grub-devel@gnu.org>; Sun, 10 Apr 2022 23:43:34 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=from:to:cc:subject:date:message-id:in-reply-to:references
 :mime-version:content-transfer-encoding;
 bh=aUeGWYJtzqVvyvFMb5kM0UVW2wnoeGl/8MMn7uBVodM=;
 b=ozchqMk3iZ3lvEG3Oc0XIoXKPltOkoU1Od3HuL2xfdbqhnAPnezAtpJ60eQk99l0Gr
 jrJUEulomuG1/hMrWW1mnNIq7Dsw7RLB+5QKRdW/yCdzwXJ9BjgzaF3wzafc7knjCAyR
 X4oKdAbUUVQ+Q23pycJP+F+eCM7p35eZEDOsjfhPjENwqvVDGpWE3rPGNJdggEn1XYXV
 w+IBvWgv86HEtCi0c+RJhaupyaCb7U1NWDsJh9evKekq0HuGYzsKsGnFsFw/qIsWs2r2
 gxCKnK/DaLiiJtvYMrlbOkDTVXUVGGsDdv+x5knNqU8b8fpOKGyMo6HD2DVCYerk1iMu
 oOLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:from:to:cc:subject:date:message-id:in-reply-to
 :references:mime-version:content-transfer-encoding;
 bh=aUeGWYJtzqVvyvFMb5kM0UVW2wnoeGl/8MMn7uBVodM=;
 b=qDXREzGE2xbTl/0IdLa4+WKUiiUS6eMH2aTllWvBuCAHXS38nvUQ0K8KJAsOkHDCGm
 GOnKh1Cet9KT4/Hv9R0UWUwpIDotuQXmlKM9UnllrWqHIziV21hLTZCtM4iOo/0cY8uc
 RyqZm1LDByYF6A9ee5KRPDHs4Tx9T/Co74YYH0Xksduch+JiwaHTFYB2MT4ONfOlnWC0
 WzbwSiSnI6v7TiTglW2apzz//5COQGEERtKFKSz2Jahgejs7vDO5sFfz/BqyCsnq9+in
 /Nxl2ZaT0UjLzEv5bdqPfjQ8KVZhvna29RmdyJnyCJv/iRlUc9Vr7XAofhY1vGxQEKJv
 jT0Q==
X-Gm-Message-State: AOAM533VWQvboDdpodBpH2/JiHqZoDTZ7rSE7YXCj0v78/RWEekDlsqB
 TyDFsnliqUWv6m/mnTa5Jnrr+/SRbMtJMw==
X-Google-Smtp-Source: ABdhPJyYjWwiMdE5Y+8RaDHSaBr90z2L/L5vHbnxwUe9MokrY/lJiTdZeuAWw+1wK5LfdYfw8oFWeA==
X-Received: by 2002:a05:622a:4cd:b0:2e1:ec2f:8c22 with SMTP id
 q13-20020a05622a04cd00b002e1ec2f8c22mr25320647qtx.494.1649659414208; 
 Sun, 10 Apr 2022 23:43:34 -0700 (PDT)
Received: from localhost.localdomain (yal.riseup.net. [199.58.83.9])
 by smtp.gmail.com with ESMTPSA id
 i19-20020a05620a27d300b0069c1c7986eesm1662307qkp.89.2022.04.10.23.43.32
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 10 Apr 2022 23:43:34 -0700 (PDT)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org,
	Daniel Kiper <dkiper@net-space.pl>
Cc: Denis 'GNUtoo' Carikli <GNUtoo@cyberdimension.org>,
 Patrick Steinhardt <ps@pks.im>, John Lane <john@lane.uk.net>,
 Glenn Washburn <development@efficientek.com>
Subject: [PATCH v9 4/7] cryptodisk: Add support for LUKS1 detached headers
Date: Mon, 11 Apr 2022 06:40:25 +0000
Message-Id: <05c7ca844cf3a1703fa8e7633e116c331919e59d.1649658484.git.development@efficientek.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <cover.1649658484.git.development@efficientek.com>
References: <cover.1649658484.git.development@efficientek.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::835;
 envelope-from=development@efficientek.com; helo=mail-qt1-x835.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001, T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Mon, 11 Apr 2022 06:43:37 -0000

From: John Lane <john@lane.uk.net>

cryptsetup supports having a detached header through the --header command
line argument for both LUKS1 and LUKS2. Allow the LUKS1 backend to use a
given file as the LUKS1 header (aka detached header) instead of looking for
the header on the disk.

Signed-off-by: John Lane <john@lane.uk.net>
GNUtoo@cyberdimension.org: rebase, small fixes, commit message
Signed-off-by: Denis 'GNUtoo' Carikli <GNUtoo@cyberdimension.org>
development@efficientek.com: rebase, improve commit message
Signed-off-by: Glenn Washburn <development@efficientek.com>
---
 grub-core/disk/luks.c | 48 ++++++++++++++++++++++++++++++-------------
 1 file changed, 34 insertions(+), 14 deletions(-)

diff --git a/grub-core/disk/luks.c b/grub-core/disk/luks.c
index fe1655c3c2..195c4bb8da 100644
--- a/grub-core/disk/luks.c
+++ b/grub-core/disk/luks.c
@@ -23,6 +23,7 @@
 #include <grub/dl.h>
 #include <grub/err.h>
 #include <grub/disk.h>
+#include <grub/file.h>
 #include <grub/crypto.h>
 #include <grub/partition.h>
 #include <grub/i18n.h>
@@ -73,17 +74,23 @@ luks_scan (grub_disk_t disk, grub_cryptomount_args_t cargs)
   char ciphername[sizeof (header.cipherName) + 1];
   char ciphermode[sizeof (header.cipherMode) + 1];
   char hashspec[sizeof (header.hashSpec) + 1];
-  grub_err_t err;
-
-  /* Detached headers are not implemented yet */
-  if (cargs->hdr_file)
-    return NULL;
+  grub_err_t err = GRUB_ERR_NONE;
 
   if (cargs->check_boot)
     return NULL;
 
   /* Read the LUKS header.  */
-  err = grub_disk_read (disk, 0, 0, sizeof (header), &header);
+  if (cargs->hdr_file)
+    {
+      if (grub_file_seek (cargs->hdr_file, 0) == (grub_off_t) -1)
+	return NULL;
+
+      if (grub_file_read (cargs->hdr_file, &header, sizeof (header)) != sizeof (header))
+	return NULL;
+    }
+  else
+    err = grub_disk_read (disk, 0, 0, sizeof (header), &header);
+
   if (err)
     {
       if (err == GRUB_ERR_OUT_OF_RANGE)
@@ -162,17 +169,24 @@ luks_recover_key (grub_disk_t source,
   grub_uint8_t candidate_digest[sizeof (header.mkDigest)];
   unsigned i;
   grub_size_t length;
-  grub_err_t err;
+  grub_err_t err = GRUB_ERR_NONE;
   grub_size_t max_stripes = 1;
+  grub_uint32_t sector;
 
   if (cargs->key_data == NULL || cargs->key_len == 0)
     return grub_error (GRUB_ERR_BAD_ARGUMENT, "no key data");
 
-  /* Detached headers are not implemented yet */
   if (cargs->hdr_file)
-     return GRUB_ERR_NOT_IMPLEMENTED_YET;
+    {
+      if (grub_file_seek (cargs->hdr_file, 0) == (grub_off_t) -1)
+	return grub_errno;
+
+      if (grub_file_read (cargs->hdr_file, &header, sizeof (header)) != sizeof (header))
+	return grub_errno;
+    }
+  else
+    err = grub_disk_read (source, 0, 0, sizeof (header), &header);
 
-  err = grub_disk_read (source, 0, 0, sizeof (header), &header);
   if (err)
     return err;
 
@@ -227,13 +241,19 @@ luks_recover_key (grub_disk_t source,
 	  return grub_crypto_gcry_error (gcry_err);
 	}
 
+      sector = grub_be_to_cpu32 (header.keyblock[i].keyMaterialOffset);
       length = (keysize * grub_be_to_cpu32 (header.keyblock[i].stripes));
 
       /* Read and decrypt the key material from the disk.  */
-      err = grub_disk_read (source,
-			    grub_be_to_cpu32 (header.keyblock
-					      [i].keyMaterialOffset), 0,
-			    length, split_key);
+      if (cargs->hdr_file)
+      {
+        if (grub_file_seek (cargs->hdr_file, sector * 512) == (grub_off_t) -1)
+          return grub_errno;
+        if (grub_file_read (cargs->hdr_file, split_key, length) != (grub_ssize_t)length)
+          return grub_errno;
+      }
+      else
+        err = grub_disk_read (source, sector, 0, length, split_key);
       if (err)
 	{
 	  grub_free (split_key);
-- 
2.25.1


