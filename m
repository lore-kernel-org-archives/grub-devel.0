Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1pXnYr-000656-Gh
	for mharc-grub-devel@gnu.org; Thu, 02 Mar 2023 13:21:49 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <osteffen@redhat.com>)
 id 1pXnYp-00063o-Pe
 for grub-devel@gnu.org; Thu, 02 Mar 2023 13:21:47 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <osteffen@redhat.com>)
 id 1pXnYn-00049i-Sc
 for grub-devel@gnu.org; Thu, 02 Mar 2023 13:21:47 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1677781305;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=zD7qzlxiOPCS03mOk1aZL3gSIRYW11hBPc2kAqzvo04=;
 b=Tfu6k7SZ1DrJJkg3+ZBuvQCre3RrG0Bnh60DOF7fpJ+LnaYxpIk64xiwnQjdETNpq2Dtgw
 v1RtNt6yk5AV3cloV43rKY4s8REtxl91flZL9b55qNVu35OVlYRA2FyBlmQdc2+oDQttPy
 seU5nEp+BzaM8iojg1uSBBdnOJJSiwk=
Received: from mimecast-mx02.redhat.com (mx3-rdu2.redhat.com
 [66.187.233.73]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 us-mta-669-ZoNNlOTMMpWZnWjr31saog-1; Thu, 02 Mar 2023 13:21:41 -0500
X-MC-Unique: ZoNNlOTMMpWZnWjr31saog-1
Received: from smtp.corp.redhat.com (int-mx10.intmail.prod.int.rdu2.redhat.com
 [10.11.54.10])
 (using TLSv1.2 with cipher AECDH-AES256-SHA (256/256 bits))
 (No client certificate requested)
 by mimecast-mx02.redhat.com (Postfix) with ESMTPS id C8EB91C08970;
 Thu,  2 Mar 2023 18:21:40 +0000 (UTC)
Received: from osteffen-laptop.redhat.com (unknown [10.39.192.19])
 by smtp.corp.redhat.com (Postfix) with ESMTP id E4217492C3E;
 Thu,  2 Mar 2023 18:21:39 +0000 (UTC)
From: Oliver Steffen <osteffen@redhat.com>
To: grub-devel@gnu.org
Cc: Daniel Kiper <dkiper@net-space.pl>, Gerd Hoffmann <kraxel@redhat.com>,
 Javier Martinez Canillas <javierm@redhat.com>,
 Oliver Steffen <osteffen@redhat.com>
Subject: [PATCH v3 09/10] commands/bli: Extract uft8 to utf16 conversion
Date: Thu,  2 Mar 2023 19:20:44 +0100
Message-Id: <20230302182045.810724-10-osteffen@redhat.com>
In-Reply-To: <20230302182045.810724-1-osteffen@redhat.com>
References: <20230302182045.810724-1-osteffen@redhat.com>
MIME-Version: 1.0
X-Scanned-By: MIMEDefang 3.1 on 10.11.54.10
X-Mimecast-Spam-Score: 0
X-Mimecast-Originator: redhat.com
Content-Transfer-Encoding: 8bit
Content-Type: text/plain; charset="US-ASCII"; x-default=true
Received-SPF: pass client-ip=170.10.129.124; envelope-from=osteffen@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H2=-0.001, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Thu, 02 Mar 2023 18:21:48 -0000

Create a new function for utf-8 to utf-16 conversion called
`grub_utf8_to_utf16_alloc` in the bli module.  It is modeled after the
`grub_utf8_to_ucs4_alloc` like functions in charset.h.  The goal is to
move this to a central place so that it can help reduce code
duplication.

Please comment: Where should this go?
---
 grub-core/commands/bli.c | 47 ++++++++++++++++++++++++++++++----------
 1 file changed, 35 insertions(+), 12 deletions(-)

diff --git a/grub-core/commands/bli.c b/grub-core/commands/bli.c
index 0ff44d58a..371eb7074 100644
--- a/grub-core/commands/bli.c
+++ b/grub-core/commands/bli.c
@@ -36,6 +36,37 @@ GRUB_MOD_LICENSE ("GPLv3+");
 
 static const grub_guid_t bli_vendor_guid = GRUB_EFI_VENDOR_BOOT_LOADER_INTERFACE_GUID;
 
+/* To be moved to a central place */
+static grub_ssize_t
+grub_utf8_to_utf16_alloc (const char *str8, grub_uint16_t **utf16_msg, grub_uint16_t **last_position)
+{
+  grub_size_t len;
+  grub_size_t len16;
+
+  len = grub_strlen (str8);
+
+  /* Check for integer overflow */
+  if (len > GRUB_SSIZE_MAX / GRUB_MAX_UTF16_PER_UTF8 - 1)
+    {
+      grub_error (GRUB_ERR_BAD_ARGUMENT, N_("string too large"));
+      *utf16_msg = NULL;
+      return -1;
+    }
+
+  len16 = len * GRUB_MAX_UTF16_PER_UTF8;
+
+  *utf16_msg = grub_calloc (len16 + 1, sizeof (*utf16_msg[0]));
+  if (*utf16_msg == NULL)
+    return -1;
+
+  len16 = grub_utf8_to_utf16 (*utf16_msg, len16, (grub_uint8_t *) str8, len, NULL);
+
+  if (last_position)
+    *last_position = *utf16_msg + len16;
+
+  return len16;
+}
+
 static grub_err_t
 get_part_uuid (grub_device_t dev, char **part_uuid)
 {
@@ -91,28 +122,20 @@ get_part_uuid (grub_device_t dev, char **part_uuid)
   return status;
 }
 
+
 static grub_err_t
 set_efi_str_variable (const char *name, const grub_guid_t *guid,
                       const char *value)
 {
-  grub_size_t len, len16;
   grub_efi_char16_t *value_16;
+  grub_ssize_t len16;
   grub_err_t status;
 
-  len = grub_strlen (value);
+  len16 = grub_utf8_to_utf16_alloc (value, &value_16, NULL);
 
-  /* Check for integer overflow */
-  if (len > GRUB_SIZE_MAX / GRUB_MAX_UTF16_PER_UTF8 - 1)
-    return grub_error (GRUB_ERR_BAD_ARGUMENT, N_("data too large"));
-
-  len16 = len * GRUB_MAX_UTF16_PER_UTF8;
-
-  value_16 = grub_calloc (len16 + 1, sizeof (value_16[0]));
-  if (value_16 == NULL)
+  if (len16 < 0)
     return grub_errno;
 
-  len16 = grub_utf8_to_utf16 (value_16, len16, (grub_uint8_t *) value, len, NULL);
-
   status = grub_efi_set_variable_with_attributes (name, guid,
 			(void *) value_16, (len16 + 1) * sizeof (value_16[0]),
 			GRUB_EFI_VARIABLE_BOOTSERVICE_ACCESS
-- 
2.39.2


