Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 43D83E7717D
	for <grub-devel@archiver.kernel.org>; Sun,  8 Dec 2024 02:41:26 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tK7EU-0004zI-JK; Sat, 07 Dec 2024 21:41:19 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <simonpatp@gmail.com>)
 id 1tK7ER-0004z2-C7
 for grub-devel@gnu.org; Sat, 07 Dec 2024 21:41:15 -0500
Received: from mail-wm1-x336.google.com ([2a00:1450:4864:20::336])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <simonpatp@gmail.com>)
 id 1tK7EN-0006ce-TI
 for grub-devel@gnu.org; Sat, 07 Dec 2024 21:41:14 -0500
Received: by mail-wm1-x336.google.com with SMTP id
 5b1f17b1804b1-434a1fe2b43so33416485e9.2
 for <grub-devel@gnu.org>; Sat, 07 Dec 2024 18:41:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1733625670; x=1734230470; darn=gnu.org;
 h=to:subject:message-id:date:from:mime-version:from:to:cc:subject
 :date:message-id:reply-to;
 bh=vLGpZz/5XUh6gdorcCnDFrZ0Cp2tT2GYjpD9/pu0F4o=;
 b=mZ2JnjeSEFSr22uJvnyMC5dL30w+d3VdIdy30Qr+cyOMt01sT7LrwMP9KULXrAP1G4
 ywbyjXOnRHmIGZSb8cbrNh+qpiGtm/KOYOchxHjzfXvGAas4L7ubgz770/Yr3IAJzAyf
 5uBnffaE3emaggwQ7RPdm1D2rlH3jDH4ad+gJhNZYvFE3udE6p23Gd6wW7pXUGBTAT7y
 oC0woeVgjbgrAAsbvHk+Z0h1rClOQ1fmjBjazjB5+PMNHxV+Fjl+ZLv/XBVAt3ys/0Vw
 GaXB/tzOKsIORf1NVGyZPaXXxXJYAD3k6/I838CorL8S9s8aMrQ/G6rHqmAOkyahuvVK
 e2+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1733625670; x=1734230470;
 h=to:subject:message-id:date:from:mime-version:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to;
 bh=vLGpZz/5XUh6gdorcCnDFrZ0Cp2tT2GYjpD9/pu0F4o=;
 b=ULQN1npwNNzdSHyMY+0Y01TjB/3g1dJ0WDygYemlODb2x5CWKzEHpiddyKS/9uPPAp
 rChgJRn3lfAX1zxsLBg/eVrFNAlSXuY5vO8YmhiY8Zp87Z7GEfYhQwDyFKeAE1gvkciP
 krWJy575EznZA6orxF9yl97QH6JjJzho7jKZlkNA8Xd807g2xV4JNHCK9TZr1XKYiCHU
 lmDtG9e0ZRYS3L+bJPLEQLAzA6MtGbwyNDrZH2HXNofiJuK2Lwk6Eo0Soc+uSSZjCToC
 X3h+Qwg+DRiyt6N6JKLvCjOO+I9VF1/4SkLLsbs2wlmmrRdPQ2kwwJbBxqXVWUnAwAqz
 tfrw==
X-Forwarded-Encrypted: i=1;
 AJvYcCXTWbak+uVKH3phxUKbqVuQKWa5z7sbaTikNrXhFvlHLxRQUJDRpUojSf0HtDgomqJMEjh95JPjyxGf@gnu.org
X-Gm-Message-State: AOJu0Yx1ulxQ95bXBD+YJX82ay9sylTmDDfy0EJRm4xP3QB1UKyGKfRY
 Y069UH5FQtZ+60wd7m8RKVh4pGqWRzWnzcGUXu2268vutao8e7VXKeRt8w2bDkk5kzBG3man/f4
 qLa1/M/PNnkGqV0wDAs7jEzv3k10=
X-Gm-Gg: ASbGncuQGEf5xwGvdwK05lRs3Zfn7kigkZ2CB+BXAFg94hTcyPQJFXhaLRKfsbM6NOy
 ++hwb1jxAxq6xAK28ZIFod/ni4I9jIlFcrDu8UDuaLfQ9aA7mVTIoq2P7GaRBow==
X-Google-Smtp-Source: AGHT+IHTQCsNTh4HzmkHKB8rK4PYx7RlFTELZXRQttOKxnE2P3lDwucnP/R4MCp1skUZULMlM6BIiDPo4KmuahiMq0M=
X-Received: by 2002:a7b:c44a:0:b0:434:a169:6ff7 with SMTP id
 5b1f17b1804b1-434deb3d702mr65525505e9.9.1733625669924; Sat, 07 Dec 2024
 18:41:09 -0800 (PST)
MIME-Version: 1.0
From: Patrick Plenefisch <simonpatp@gmail.com>
Date: Sat, 7 Dec 2024 21:40:58 -0500
Message-ID: <CAOCpoWf=g2vELUUUmtZ48QdhVWKd64XBbqGnWDo0=eSZmw0RXg@mail.gmail.com>
Subject: [PATCH 1/6 v12] disk/lvm: Make cache_lv more generic as
 ignored_feature_lv
To: Scottie Shore <scottie.shore@gmail.com>, Daniel Kiper <dkiper@net-space.pl>,
 The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary="0000000000003adbe30628b92e54"
Received-SPF: pass client-ip=2a00:1450:4864:20::336;
 envelope-from=simonpatp@gmail.com; helo=mail-wm1-x336.google.com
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
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--0000000000003adbe30628b92e54
Content-Type: text/plain; charset="UTF-8"

This patch isn't necessary by itself, but when combined with the next
two patchs it enhances readability as ignored_features_lv is then used
for multiple types of extra LV's, not just cache LV's

Signed-off-by: Patrick Plenefisch <simonpatp@gmail.com>
Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
---
 grub-core/disk/lvm.c | 176 +++++++++++++++++++++----------------------
 1 file changed, 88 insertions(+), 88 deletions(-)

diff --git a/grub-core/disk/lvm.c b/grub-core/disk/lvm.c
index 0c32c95f9..36023279f 100644
--- a/grub-core/disk/lvm.c
+++ b/grub-core/disk/lvm.c
@@ -34,12 +34,12 @@

 GRUB_MOD_LICENSE ("GPLv3+");

-struct cache_lv
+struct ignored_feature_lv
 {
   struct grub_diskfilter_lv *lv;
   char *cache_pool;
   char *origin;
-  struct cache_lv *next;
+  struct ignored_feature_lv *next;
 };


@@ -105,30 +105,30 @@ grub_lvm_check_flag (const char *p, const char
*str, const char *flag)
 }

 static void
-grub_lvm_free_cache_lvs (struct cache_lv *cache_lvs)
+grub_lvm_free_ignored_feature_lvs (struct ignored_feature_lv
*ignored_feature_lvs)
 {
-  struct cache_lv *cache;
+  struct ignored_feature_lv *ignored_feature;

-  while ((cache = cache_lvs))
+  while ((ignored_feature = ignored_feature_lvs))
     {
-      cache_lvs = cache_lvs->next;
+      ignored_feature_lvs = ignored_feature_lvs->next;

-      if (cache->lv)
+      if (ignored_feature->lv)
     {
       unsigned int i;

-      for (i = 0; i < cache->lv->segment_count; ++i)
-        if (cache->lv->segments)
-          grub_free (cache->lv->segments[i].nodes);
-      grub_free (cache->lv->segments);
-      grub_free (cache->lv->fullname);
-      grub_free (cache->lv->idname);
-      grub_free (cache->lv->name);
+      for (i = 0; i < ignored_feature->lv->segment_count; ++i)
+        if (ignored_feature->lv->segments)
+          grub_free (ignored_feature->lv->segments[i].nodes);
+      grub_free (ignored_feature->lv->segments);
+      grub_free (ignored_feature->lv->fullname);
+      grub_free (ignored_feature->lv->idname);
+      grub_free (ignored_feature->lv->name);
     }
-      grub_free (cache->lv);
-      grub_free (cache->origin);
-      grub_free (cache->cache_pool);
-      grub_free (cache);
+      grub_free (ignored_feature->lv);
+      grub_free (ignored_feature->origin);
+      grub_free (ignored_feature->cache_pool);
+      grub_free (ignored_feature);
     }
 }

@@ -325,7 +325,7 @@ grub_lvm_detect (grub_disk_t disk,

   if (! vg)
     {
-      struct cache_lv *cache_lvs = NULL;
+      struct ignored_feature_lv *ignored_feature_lvs = NULL;

       /* First time we see this volume group. We've to create the
      whole volume group structure. */
@@ -810,105 +810,105 @@ grub_lvm_detect (grub_disk_t disk,
           else if (grub_memcmp (p, "cache\"",
                    sizeof ("cache\"") - 1) == 0)
             {
-              struct cache_lv *cache = NULL;
+              struct ignored_feature_lv *ignored_feature = NULL;

               char *p2, *p3;
               grub_size_t sz;

-              cache = grub_zalloc (sizeof (*cache));
-              if (!cache)
-            goto cache_lv_fail;
-              cache->lv = grub_zalloc (sizeof (*cache->lv));
-              if (!cache->lv)
-            goto cache_lv_fail;
-              grub_memcpy (cache->lv, lv, sizeof (*cache->lv));
+              ignored_feature = grub_zalloc (sizeof (*ignored_feature));
+              if (!ignored_feature)
+            goto ignored_feature_lv_fail;
+              ignored_feature->lv = grub_zalloc (sizeof
(*ignored_feature->lv));
+              if (!ignored_feature->lv)
+            goto ignored_feature_lv_fail;
+              grub_memcpy (ignored_feature->lv, lv, sizeof
(*ignored_feature->lv));

               if (lv->fullname)
             {
-              cache->lv->fullname = grub_strdup (lv->fullname);
-              if (!cache->lv->fullname)
-                goto cache_lv_fail;
+              ignored_feature->lv->fullname = grub_strdup (lv->fullname);
+              if (!ignored_feature->lv->fullname)
+                goto ignored_feature_lv_fail;
             }
               if (lv->idname)
             {
-              cache->lv->idname = grub_strdup (lv->idname);
-              if (!cache->lv->idname)
-                goto cache_lv_fail;
+              ignored_feature->lv->idname = grub_strdup (lv->idname);
+              if (!ignored_feature->lv->idname)
+                goto ignored_feature_lv_fail;
             }
               if (lv->name)
             {
-              cache->lv->name = grub_strdup (lv->name);
-              if (!cache->lv->name)
-                goto cache_lv_fail;
+              ignored_feature->lv->name = grub_strdup (lv->name);
+              if (!ignored_feature->lv->name)
+                goto ignored_feature_lv_fail;
             }

               skip_lv = 1;

               p2 = grub_strstr (p, "cache_pool = \"");
               if (!p2)
-            goto cache_lv_fail;
+            goto ignored_feature_lv_fail;

               p2 = grub_strchr (p2, '"');
               if (!p2)
-            goto cache_lv_fail;
+            goto ignored_feature_lv_fail;

               p3 = ++p2;
               if (p3 == mda_end)
-            goto cache_lv_fail;
+            goto ignored_feature_lv_fail;
               p3 = grub_strchr (p3, '"');
               if (!p3)
-            goto cache_lv_fail;
+            goto ignored_feature_lv_fail;

               sz = p3 - p2;

-              cache->cache_pool = grub_malloc (sz + 1);
-              if (!cache->cache_pool)
-            goto cache_lv_fail;
-              grub_memcpy (cache->cache_pool, p2, sz);
-              cache->cache_pool[sz] = '\0';
+              ignored_feature->cache_pool = grub_malloc (sz + 1);
+              if (!ignored_feature->cache_pool)
+            goto ignored_feature_lv_fail;
+              grub_memcpy (ignored_feature->cache_pool, p2, sz);
+              ignored_feature->cache_pool[sz] = '\0';

               p2 = grub_strstr (p, "origin = \"");
               if (!p2)
-            goto cache_lv_fail;
+            goto ignored_feature_lv_fail;

               p2 = grub_strchr (p2, '"');
               if (!p2)
-            goto cache_lv_fail;
+            goto ignored_feature_lv_fail;

               p3 = ++p2;
               if (p3 == mda_end)
-            goto cache_lv_fail;
+            goto ignored_feature_lv_fail;
               p3 = grub_strchr (p3, '"');
               if (!p3)
-            goto cache_lv_fail;
+            goto ignored_feature_lv_fail;

               sz = p3 - p2;

-              cache->origin = grub_malloc (sz + 1);
-              if (!cache->origin)
-            goto cache_lv_fail;
-              grub_memcpy (cache->origin, p2, sz);
-              cache->origin[sz] = '\0';
+              ignored_feature->origin = grub_malloc (sz + 1);
+              if (!ignored_feature->origin)
+            goto ignored_feature_lv_fail;
+              grub_memcpy (ignored_feature->origin, p2, sz);
+              ignored_feature->origin[sz] = '\0';

-              cache->next = cache_lvs;
-              cache_lvs = cache;
+              ignored_feature->next = ignored_feature_lvs;
+              ignored_feature_lvs = ignored_feature;
               break;

-            cache_lv_fail:
-              if (cache)
+            ignored_feature_lv_fail:
+              if (ignored_feature)
             {
-              grub_free (cache->origin);
-              grub_free (cache->cache_pool);
-              if (cache->lv)
+              grub_free (ignored_feature->origin);
+              grub_free (ignored_feature->cache_pool);
+              if (ignored_feature->lv)
                 {
-                  grub_free (cache->lv->fullname);
-                  grub_free (cache->lv->idname);
-                  grub_free (cache->lv->name);
+                  grub_free (ignored_feature->lv->fullname);
+                  grub_free (ignored_feature->lv->idname);
+                  grub_free (ignored_feature->lv->name);
                 }
-              grub_free (cache->lv);
-              grub_free (cache);
+              grub_free (ignored_feature->lv);
+              grub_free (ignored_feature);
             }
-              grub_lvm_free_cache_lvs (cache_lvs);
+              grub_lvm_free_ignored_feature_lvs (ignored_feature_lvs);
               goto fail4;
             }
           else
@@ -993,56 +993,56 @@ grub_lvm_detect (grub_disk_t disk,
       }

       {
-    struct cache_lv *cache;
+    struct ignored_feature_lv *ignored_feature;

-    for (cache = cache_lvs; cache; cache = cache->next)
+    for (ignored_feature = ignored_feature_lvs; ignored_feature;
ignored_feature = ignored_feature->next)
       {
         struct grub_diskfilter_lv *lv;

         for (lv = vg->lvs; lv; lv = lv->next)
-          if (grub_strcmp (lv->name, cache->origin) == 0)
+          if (grub_strcmp (lv->name, ignored_feature->origin) == 0)
         break;
         if (lv)
           {
-        cache->lv->segments = grub_calloc (lv->segment_count, sizeof
(*lv->segments));
-        if (!cache->lv->segments)
+        ignored_feature->lv->segments = grub_calloc
(lv->segment_count, sizeof (*lv->segments));
+        if (!ignored_feature->lv->segments)
           {
-            grub_lvm_free_cache_lvs (cache_lvs);
+            grub_lvm_free_ignored_feature_lvs (ignored_feature_lvs);
             goto fail4;
           }
-        grub_memcpy (cache->lv->segments, lv->segments,
lv->segment_count * sizeof (*lv->segments));
+        grub_memcpy (ignored_feature->lv->segments, lv->segments,
lv->segment_count * sizeof (*lv->segments));

         for (i = 0; i < lv->segment_count; ++i)
           {
             struct grub_diskfilter_node *nodes = lv->segments[i].nodes;
             grub_size_t node_count = lv->segments[i].node_count;

-            cache->lv->segments[i].nodes = grub_calloc (node_count,
sizeof (*nodes));
-            if (!cache->lv->segments[i].nodes)
+            ignored_feature->lv->segments[i].nodes = grub_calloc
(node_count, sizeof (*nodes));
+            if (!ignored_feature->lv->segments[i].nodes)
               {
             for (j = 0; j < i; ++j)
-              grub_free (cache->lv->segments[j].nodes);
-            grub_free (cache->lv->segments);
-            cache->lv->segments = NULL;
-            grub_lvm_free_cache_lvs (cache_lvs);
+              grub_free (ignored_feature->lv->segments[j].nodes);
+            grub_free (ignored_feature->lv->segments);
+            ignored_feature->lv->segments = NULL;
+            grub_lvm_free_ignored_feature_lvs (ignored_feature_lvs);
             goto fail4;
               }
-            grub_memcpy (cache->lv->segments[i].nodes, nodes,
node_count * sizeof (*nodes));
+            grub_memcpy (ignored_feature->lv->segments[i].nodes,
nodes, node_count * sizeof (*nodes));
           }

-        if (cache->lv->segments)
+        if (ignored_feature->lv->segments)
           {
-            cache->lv->segment_count = lv->segment_count;
-            cache->lv->vg = vg;
-            cache->lv->next = vg->lvs;
-            vg->lvs = cache->lv;
-            cache->lv = NULL;
+            ignored_feature->lv->segment_count = lv->segment_count;
+            ignored_feature->lv->vg = vg;
+            ignored_feature->lv->next = vg->lvs;
+            vg->lvs = ignored_feature->lv;
+            ignored_feature->lv = NULL;
           }
           }
       }
       }

-      grub_lvm_free_cache_lvs (cache_lvs);
+      grub_lvm_free_ignored_feature_lvs (ignored_feature_lvs);
       if (grub_diskfilter_vg_register (vg))
     goto fail4;
     }
-- 
2.39.5

--0000000000003adbe30628b92e54
Content-Type: text/x-patch; charset="US-ASCII"; 
	name="0001-disk-lvm-Make-cache_lv-more-generic-as-ignored_featu.patch"
Content-Disposition: attachment; 
	filename="0001-disk-lvm-Make-cache_lv-more-generic-as-ignored_featu.patch"
Content-Transfer-Encoding: base64
Content-ID: <f_m4ezxwmz0>
X-Attachment-Id: f_m4ezxwmz0

RnJvbSAwMDhkYzRmNGNkZWZmZmM0OWMwYzMyODY0OGMxY2Q1NmIwZGU5YTdhIE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBQYXRyaWNrIFBsZW5lZmlzY2ggPHNpbW9ucGF0cEBnbWFpbC5j
b20+CkRhdGU6IFR1ZSwgMTMgQXVnIDIwMjQgMjA6NDA6MDIgLTA0MDAKU3ViamVjdDogW1BBVENI
IDEvNl0gZGlzay9sdm06IE1ha2UgY2FjaGVfbHYgbW9yZSBnZW5lcmljIGFzCiBpZ25vcmVkX2Zl
YXR1cmVfbHYKClRoaXMgcGF0Y2ggaXNuJ3QgbmVjZXNzYXJ5IGJ5IGl0c2VsZiwgYnV0IHdoZW4g
Y29tYmluZWQgd2l0aCB0aGUgbmV4dCB0d28gcGF0Y2hzIGl0IGVuaGFuY2VzIHJlYWRhYmlsaXR5
IGFzIGlnbm9yZWRfZmVhdHVyZXNfbHYgaXMgdGhlbiB1c2VkIGZvciBtdWx0aXBsZSB0eXBlcyBv
ZiBleHRyYSBMVidzLCBub3QganVzdCBjYWNoZSBMVidzCgpTaWduZWQtb2ZmLWJ5OiBQYXRyaWNr
IFBsZW5lZmlzY2ggPHNpbW9ucGF0cEBnbWFpbC5jb20+ClJldmlld2VkLWJ5OiBEYW5pZWwgS2lw
ZXIgPGRhbmllbC5raXBlckBvcmFjbGUuY29tPgotLS0KIGdydWItY29yZS9kaXNrL2x2bS5jIHwg
MTc2ICsrKysrKysrKysrKysrKysrKysrKy0tLS0tLS0tLS0tLS0tLS0tLS0tLS0KIDEgZmlsZSBj
aGFuZ2VkLCA4OCBpbnNlcnRpb25zKCspLCA4OCBkZWxldGlvbnMoLSkKCmRpZmYgLS1naXQgYS9n
cnViLWNvcmUvZGlzay9sdm0uYyBiL2dydWItY29yZS9kaXNrL2x2bS5jCmluZGV4IDBjMzJjOTVm
OS4uMzYwMjMyNzlmIDEwMDY0NAotLS0gYS9ncnViLWNvcmUvZGlzay9sdm0uYworKysgYi9ncnVi
LWNvcmUvZGlzay9sdm0uYwpAQCAtMzQsMTIgKzM0LDEyIEBACiAKIEdSVUJfTU9EX0xJQ0VOU0Ug
KCJHUEx2MysiKTsKIAotc3RydWN0IGNhY2hlX2x2CitzdHJ1Y3QgaWdub3JlZF9mZWF0dXJlX2x2
CiB7CiAgIHN0cnVjdCBncnViX2Rpc2tmaWx0ZXJfbHYgKmx2OwogICBjaGFyICpjYWNoZV9wb29s
OwogICBjaGFyICpvcmlnaW47Ci0gIHN0cnVjdCBjYWNoZV9sdiAqbmV4dDsKKyAgc3RydWN0IGln
bm9yZWRfZmVhdHVyZV9sdiAqbmV4dDsKIH07CiAKIAwKQEAgLTEwNSwzMCArMTA1LDMwIEBAIGdy
dWJfbHZtX2NoZWNrX2ZsYWcgKGNvbnN0IGNoYXIgKnAsIGNvbnN0IGNoYXIgKnN0ciwgY29uc3Qg
Y2hhciAqZmxhZykKIH0KIAogc3RhdGljIHZvaWQKLWdydWJfbHZtX2ZyZWVfY2FjaGVfbHZzIChz
dHJ1Y3QgY2FjaGVfbHYgKmNhY2hlX2x2cykKK2dydWJfbHZtX2ZyZWVfaWdub3JlZF9mZWF0dXJl
X2x2cyAoc3RydWN0IGlnbm9yZWRfZmVhdHVyZV9sdiAqaWdub3JlZF9mZWF0dXJlX2x2cykKIHsK
LSAgc3RydWN0IGNhY2hlX2x2ICpjYWNoZTsKKyAgc3RydWN0IGlnbm9yZWRfZmVhdHVyZV9sdiAq
aWdub3JlZF9mZWF0dXJlOwogCi0gIHdoaWxlICgoY2FjaGUgPSBjYWNoZV9sdnMpKQorICB3aGls
ZSAoKGlnbm9yZWRfZmVhdHVyZSA9IGlnbm9yZWRfZmVhdHVyZV9sdnMpKQogICAgIHsKLSAgICAg
IGNhY2hlX2x2cyA9IGNhY2hlX2x2cy0+bmV4dDsKKyAgICAgIGlnbm9yZWRfZmVhdHVyZV9sdnMg
PSBpZ25vcmVkX2ZlYXR1cmVfbHZzLT5uZXh0OwogCi0gICAgICBpZiAoY2FjaGUtPmx2KQorICAg
ICAgaWYgKGlnbm9yZWRfZmVhdHVyZS0+bHYpCiAJewogCSAgdW5zaWduZWQgaW50IGk7CiAKLQkg
IGZvciAoaSA9IDA7IGkgPCBjYWNoZS0+bHYtPnNlZ21lbnRfY291bnQ7ICsraSkKLQkgICAgaWYg
KGNhY2hlLT5sdi0+c2VnbWVudHMpCi0JICAgICAgZ3J1Yl9mcmVlIChjYWNoZS0+bHYtPnNlZ21l
bnRzW2ldLm5vZGVzKTsKLQkgIGdydWJfZnJlZSAoY2FjaGUtPmx2LT5zZWdtZW50cyk7Ci0JICBn
cnViX2ZyZWUgKGNhY2hlLT5sdi0+ZnVsbG5hbWUpOwotCSAgZ3J1Yl9mcmVlIChjYWNoZS0+bHYt
PmlkbmFtZSk7Ci0JICBncnViX2ZyZWUgKGNhY2hlLT5sdi0+bmFtZSk7CisJICBmb3IgKGkgPSAw
OyBpIDwgaWdub3JlZF9mZWF0dXJlLT5sdi0+c2VnbWVudF9jb3VudDsgKytpKQorCSAgICBpZiAo
aWdub3JlZF9mZWF0dXJlLT5sdi0+c2VnbWVudHMpCisJICAgICAgZ3J1Yl9mcmVlIChpZ25vcmVk
X2ZlYXR1cmUtPmx2LT5zZWdtZW50c1tpXS5ub2Rlcyk7CisJICBncnViX2ZyZWUgKGlnbm9yZWRf
ZmVhdHVyZS0+bHYtPnNlZ21lbnRzKTsKKwkgIGdydWJfZnJlZSAoaWdub3JlZF9mZWF0dXJlLT5s
di0+ZnVsbG5hbWUpOworCSAgZ3J1Yl9mcmVlIChpZ25vcmVkX2ZlYXR1cmUtPmx2LT5pZG5hbWUp
OworCSAgZ3J1Yl9mcmVlIChpZ25vcmVkX2ZlYXR1cmUtPmx2LT5uYW1lKTsKIAl9Ci0gICAgICBn
cnViX2ZyZWUgKGNhY2hlLT5sdik7Ci0gICAgICBncnViX2ZyZWUgKGNhY2hlLT5vcmlnaW4pOwot
ICAgICAgZ3J1Yl9mcmVlIChjYWNoZS0+Y2FjaGVfcG9vbCk7Ci0gICAgICBncnViX2ZyZWUgKGNh
Y2hlKTsKKyAgICAgIGdydWJfZnJlZSAoaWdub3JlZF9mZWF0dXJlLT5sdik7CisgICAgICBncnVi
X2ZyZWUgKGlnbm9yZWRfZmVhdHVyZS0+b3JpZ2luKTsKKyAgICAgIGdydWJfZnJlZSAoaWdub3Jl
ZF9mZWF0dXJlLT5jYWNoZV9wb29sKTsKKyAgICAgIGdydWJfZnJlZSAoaWdub3JlZF9mZWF0dXJl
KTsKICAgICB9CiB9CiAKQEAgLTMyNSw3ICszMjUsNyBAQCBncnViX2x2bV9kZXRlY3QgKGdydWJf
ZGlza190IGRpc2ssCiAKICAgaWYgKCEgdmcpCiAgICAgewotICAgICAgc3RydWN0IGNhY2hlX2x2
ICpjYWNoZV9sdnMgPSBOVUxMOworICAgICAgc3RydWN0IGlnbm9yZWRfZmVhdHVyZV9sdiAqaWdu
b3JlZF9mZWF0dXJlX2x2cyA9IE5VTEw7CiAKICAgICAgIC8qIEZpcnN0IHRpbWUgd2Ugc2VlIHRo
aXMgdm9sdW1lIGdyb3VwLiBXZSd2ZSB0byBjcmVhdGUgdGhlCiAJIHdob2xlIHZvbHVtZSBncm91
cCBzdHJ1Y3R1cmUuICovCkBAIC04MTAsMTA1ICs4MTAsMTA1IEBAIGdydWJfbHZtX2RldGVjdCAo
Z3J1Yl9kaXNrX3QgZGlzaywKIAkJICBlbHNlIGlmIChncnViX21lbWNtcCAocCwgImNhY2hlXCIi
LAogCQkJCSAgIHNpemVvZiAoImNhY2hlXCIiKSAtIDEpID09IDApCiAJCSAgICB7Ci0JCSAgICAg
IHN0cnVjdCBjYWNoZV9sdiAqY2FjaGUgPSBOVUxMOworCQkgICAgICBzdHJ1Y3QgaWdub3JlZF9m
ZWF0dXJlX2x2ICppZ25vcmVkX2ZlYXR1cmUgPSBOVUxMOwogCiAJCSAgICAgIGNoYXIgKnAyLCAq
cDM7CiAJCSAgICAgIGdydWJfc2l6ZV90IHN6OwogCi0JCSAgICAgIGNhY2hlID0gZ3J1Yl96YWxs
b2MgKHNpemVvZiAoKmNhY2hlKSk7Ci0JCSAgICAgIGlmICghY2FjaGUpCi0JCQlnb3RvIGNhY2hl
X2x2X2ZhaWw7Ci0JCSAgICAgIGNhY2hlLT5sdiA9IGdydWJfemFsbG9jIChzaXplb2YgKCpjYWNo
ZS0+bHYpKTsKLQkJICAgICAgaWYgKCFjYWNoZS0+bHYpCi0JCQlnb3RvIGNhY2hlX2x2X2ZhaWw7
Ci0JCSAgICAgIGdydWJfbWVtY3B5IChjYWNoZS0+bHYsIGx2LCBzaXplb2YgKCpjYWNoZS0+bHYp
KTsKKwkJICAgICAgaWdub3JlZF9mZWF0dXJlID0gZ3J1Yl96YWxsb2MgKHNpemVvZiAoKmlnbm9y
ZWRfZmVhdHVyZSkpOworCQkgICAgICBpZiAoIWlnbm9yZWRfZmVhdHVyZSkKKwkJCWdvdG8gaWdu
b3JlZF9mZWF0dXJlX2x2X2ZhaWw7CisJCSAgICAgIGlnbm9yZWRfZmVhdHVyZS0+bHYgPSBncnVi
X3phbGxvYyAoc2l6ZW9mICgqaWdub3JlZF9mZWF0dXJlLT5sdikpOworCQkgICAgICBpZiAoIWln
bm9yZWRfZmVhdHVyZS0+bHYpCisJCQlnb3RvIGlnbm9yZWRfZmVhdHVyZV9sdl9mYWlsOworCQkg
ICAgICBncnViX21lbWNweSAoaWdub3JlZF9mZWF0dXJlLT5sdiwgbHYsIHNpemVvZiAoKmlnbm9y
ZWRfZmVhdHVyZS0+bHYpKTsKIAogCQkgICAgICBpZiAobHYtPmZ1bGxuYW1lKQogCQkJewotCQkJ
ICBjYWNoZS0+bHYtPmZ1bGxuYW1lID0gZ3J1Yl9zdHJkdXAgKGx2LT5mdWxsbmFtZSk7Ci0JCQkg
IGlmICghY2FjaGUtPmx2LT5mdWxsbmFtZSkKLQkJCSAgICBnb3RvIGNhY2hlX2x2X2ZhaWw7CisJ
CQkgIGlnbm9yZWRfZmVhdHVyZS0+bHYtPmZ1bGxuYW1lID0gZ3J1Yl9zdHJkdXAgKGx2LT5mdWxs
bmFtZSk7CisJCQkgIGlmICghaWdub3JlZF9mZWF0dXJlLT5sdi0+ZnVsbG5hbWUpCisJCQkgICAg
Z290byBpZ25vcmVkX2ZlYXR1cmVfbHZfZmFpbDsKIAkJCX0KIAkJICAgICAgaWYgKGx2LT5pZG5h
bWUpCiAJCQl7Ci0JCQkgIGNhY2hlLT5sdi0+aWRuYW1lID0gZ3J1Yl9zdHJkdXAgKGx2LT5pZG5h
bWUpOwotCQkJICBpZiAoIWNhY2hlLT5sdi0+aWRuYW1lKQotCQkJICAgIGdvdG8gY2FjaGVfbHZf
ZmFpbDsKKwkJCSAgaWdub3JlZF9mZWF0dXJlLT5sdi0+aWRuYW1lID0gZ3J1Yl9zdHJkdXAgKGx2
LT5pZG5hbWUpOworCQkJICBpZiAoIWlnbm9yZWRfZmVhdHVyZS0+bHYtPmlkbmFtZSkKKwkJCSAg
ICBnb3RvIGlnbm9yZWRfZmVhdHVyZV9sdl9mYWlsOwogCQkJfQogCQkgICAgICBpZiAobHYtPm5h
bWUpCiAJCQl7Ci0JCQkgIGNhY2hlLT5sdi0+bmFtZSA9IGdydWJfc3RyZHVwIChsdi0+bmFtZSk7
Ci0JCQkgIGlmICghY2FjaGUtPmx2LT5uYW1lKQotCQkJICAgIGdvdG8gY2FjaGVfbHZfZmFpbDsK
KwkJCSAgaWdub3JlZF9mZWF0dXJlLT5sdi0+bmFtZSA9IGdydWJfc3RyZHVwIChsdi0+bmFtZSk7
CisJCQkgIGlmICghaWdub3JlZF9mZWF0dXJlLT5sdi0+bmFtZSkKKwkJCSAgICBnb3RvIGlnbm9y
ZWRfZmVhdHVyZV9sdl9mYWlsOwogCQkJfQogCiAJCSAgICAgIHNraXBfbHYgPSAxOwogCiAJCSAg
ICAgIHAyID0gZ3J1Yl9zdHJzdHIgKHAsICJjYWNoZV9wb29sID0gXCIiKTsKIAkJICAgICAgaWYg
KCFwMikKLQkJCWdvdG8gY2FjaGVfbHZfZmFpbDsKKwkJCWdvdG8gaWdub3JlZF9mZWF0dXJlX2x2
X2ZhaWw7CiAKIAkJICAgICAgcDIgPSBncnViX3N0cmNociAocDIsICciJyk7CiAJCSAgICAgIGlm
ICghcDIpCi0JCQlnb3RvIGNhY2hlX2x2X2ZhaWw7CisJCQlnb3RvIGlnbm9yZWRfZmVhdHVyZV9s
dl9mYWlsOwogCiAJCSAgICAgIHAzID0gKytwMjsKIAkJICAgICAgaWYgKHAzID09IG1kYV9lbmQp
Ci0JCQlnb3RvIGNhY2hlX2x2X2ZhaWw7CisJCQlnb3RvIGlnbm9yZWRfZmVhdHVyZV9sdl9mYWls
OwogCQkgICAgICBwMyA9IGdydWJfc3RyY2hyIChwMywgJyInKTsKIAkJICAgICAgaWYgKCFwMykK
LQkJCWdvdG8gY2FjaGVfbHZfZmFpbDsKKwkJCWdvdG8gaWdub3JlZF9mZWF0dXJlX2x2X2ZhaWw7
CiAKIAkJICAgICAgc3ogPSBwMyAtIHAyOwogCi0JCSAgICAgIGNhY2hlLT5jYWNoZV9wb29sID0g
Z3J1Yl9tYWxsb2MgKHN6ICsgMSk7Ci0JCSAgICAgIGlmICghY2FjaGUtPmNhY2hlX3Bvb2wpCi0J
CQlnb3RvIGNhY2hlX2x2X2ZhaWw7Ci0JCSAgICAgIGdydWJfbWVtY3B5IChjYWNoZS0+Y2FjaGVf
cG9vbCwgcDIsIHN6KTsKLQkJICAgICAgY2FjaGUtPmNhY2hlX3Bvb2xbc3pdID0gJ1wwJzsKKwkJ
ICAgICAgaWdub3JlZF9mZWF0dXJlLT5jYWNoZV9wb29sID0gZ3J1Yl9tYWxsb2MgKHN6ICsgMSk7
CisJCSAgICAgIGlmICghaWdub3JlZF9mZWF0dXJlLT5jYWNoZV9wb29sKQorCQkJZ290byBpZ25v
cmVkX2ZlYXR1cmVfbHZfZmFpbDsKKwkJICAgICAgZ3J1Yl9tZW1jcHkgKGlnbm9yZWRfZmVhdHVy
ZS0+Y2FjaGVfcG9vbCwgcDIsIHN6KTsKKwkJICAgICAgaWdub3JlZF9mZWF0dXJlLT5jYWNoZV9w
b29sW3N6XSA9ICdcMCc7CiAKIAkJICAgICAgcDIgPSBncnViX3N0cnN0ciAocCwgIm9yaWdpbiA9
IFwiIik7CiAJCSAgICAgIGlmICghcDIpCi0JCQlnb3RvIGNhY2hlX2x2X2ZhaWw7CisJCQlnb3Rv
IGlnbm9yZWRfZmVhdHVyZV9sdl9mYWlsOwogCiAJCSAgICAgIHAyID0gZ3J1Yl9zdHJjaHIgKHAy
LCAnIicpOwogCQkgICAgICBpZiAoIXAyKQotCQkJZ290byBjYWNoZV9sdl9mYWlsOworCQkJZ290
byBpZ25vcmVkX2ZlYXR1cmVfbHZfZmFpbDsKIAogCQkgICAgICBwMyA9ICsrcDI7CiAJCSAgICAg
IGlmIChwMyA9PSBtZGFfZW5kKQotCQkJZ290byBjYWNoZV9sdl9mYWlsOworCQkJZ290byBpZ25v
cmVkX2ZlYXR1cmVfbHZfZmFpbDsKIAkJICAgICAgcDMgPSBncnViX3N0cmNociAocDMsICciJyk7
CiAJCSAgICAgIGlmICghcDMpCi0JCQlnb3RvIGNhY2hlX2x2X2ZhaWw7CisJCQlnb3RvIGlnbm9y
ZWRfZmVhdHVyZV9sdl9mYWlsOwogCiAJCSAgICAgIHN6ID0gcDMgLSBwMjsKIAotCQkgICAgICBj
YWNoZS0+b3JpZ2luID0gZ3J1Yl9tYWxsb2MgKHN6ICsgMSk7Ci0JCSAgICAgIGlmICghY2FjaGUt
Pm9yaWdpbikKLQkJCWdvdG8gY2FjaGVfbHZfZmFpbDsKLQkJICAgICAgZ3J1Yl9tZW1jcHkgKGNh
Y2hlLT5vcmlnaW4sIHAyLCBzeik7Ci0JCSAgICAgIGNhY2hlLT5vcmlnaW5bc3pdID0gJ1wwJzsK
KwkJICAgICAgaWdub3JlZF9mZWF0dXJlLT5vcmlnaW4gPSBncnViX21hbGxvYyAoc3ogKyAxKTsK
KwkJICAgICAgaWYgKCFpZ25vcmVkX2ZlYXR1cmUtPm9yaWdpbikKKwkJCWdvdG8gaWdub3JlZF9m
ZWF0dXJlX2x2X2ZhaWw7CisJCSAgICAgIGdydWJfbWVtY3B5IChpZ25vcmVkX2ZlYXR1cmUtPm9y
aWdpbiwgcDIsIHN6KTsKKwkJICAgICAgaWdub3JlZF9mZWF0dXJlLT5vcmlnaW5bc3pdID0gJ1ww
JzsKIAotCQkgICAgICBjYWNoZS0+bmV4dCA9IGNhY2hlX2x2czsKLQkJICAgICAgY2FjaGVfbHZz
ID0gY2FjaGU7CisJCSAgICAgIGlnbm9yZWRfZmVhdHVyZS0+bmV4dCA9IGlnbm9yZWRfZmVhdHVy
ZV9sdnM7CisJCSAgICAgIGlnbm9yZWRfZmVhdHVyZV9sdnMgPSBpZ25vcmVkX2ZlYXR1cmU7CiAJ
CSAgICAgIGJyZWFrOwogCi0JCSAgICBjYWNoZV9sdl9mYWlsOgotCQkgICAgICBpZiAoY2FjaGUp
CisJCSAgICBpZ25vcmVkX2ZlYXR1cmVfbHZfZmFpbDoKKwkJICAgICAgaWYgKGlnbm9yZWRfZmVh
dHVyZSkKIAkJCXsKLQkJCSAgZ3J1Yl9mcmVlIChjYWNoZS0+b3JpZ2luKTsKLQkJCSAgZ3J1Yl9m
cmVlIChjYWNoZS0+Y2FjaGVfcG9vbCk7Ci0JCQkgIGlmIChjYWNoZS0+bHYpCisJCQkgIGdydWJf
ZnJlZSAoaWdub3JlZF9mZWF0dXJlLT5vcmlnaW4pOworCQkJICBncnViX2ZyZWUgKGlnbm9yZWRf
ZmVhdHVyZS0+Y2FjaGVfcG9vbCk7CisJCQkgIGlmIChpZ25vcmVkX2ZlYXR1cmUtPmx2KQogCQkJ
ICAgIHsKLQkJCSAgICAgIGdydWJfZnJlZSAoY2FjaGUtPmx2LT5mdWxsbmFtZSk7Ci0JCQkgICAg
ICBncnViX2ZyZWUgKGNhY2hlLT5sdi0+aWRuYW1lKTsKLQkJCSAgICAgIGdydWJfZnJlZSAoY2Fj
aGUtPmx2LT5uYW1lKTsKKwkJCSAgICAgIGdydWJfZnJlZSAoaWdub3JlZF9mZWF0dXJlLT5sdi0+
ZnVsbG5hbWUpOworCQkJICAgICAgZ3J1Yl9mcmVlIChpZ25vcmVkX2ZlYXR1cmUtPmx2LT5pZG5h
bWUpOworCQkJICAgICAgZ3J1Yl9mcmVlIChpZ25vcmVkX2ZlYXR1cmUtPmx2LT5uYW1lKTsKIAkJ
CSAgICB9Ci0JCQkgIGdydWJfZnJlZSAoY2FjaGUtPmx2KTsKLQkJCSAgZ3J1Yl9mcmVlIChjYWNo
ZSk7CisJCQkgIGdydWJfZnJlZSAoaWdub3JlZF9mZWF0dXJlLT5sdik7CisJCQkgIGdydWJfZnJl
ZSAoaWdub3JlZF9mZWF0dXJlKTsKIAkJCX0KLQkJICAgICAgZ3J1Yl9sdm1fZnJlZV9jYWNoZV9s
dnMgKGNhY2hlX2x2cyk7CisJCSAgICAgIGdydWJfbHZtX2ZyZWVfaWdub3JlZF9mZWF0dXJlX2x2
cyAoaWdub3JlZF9mZWF0dXJlX2x2cyk7CiAJCSAgICAgIGdvdG8gZmFpbDQ7CiAJCSAgICB9CiAJ
CSAgZWxzZQpAQCAtOTkzLDU2ICs5OTMsNTYgQEAgZ3J1Yl9sdm1fZGV0ZWN0IChncnViX2Rpc2tf
dCBkaXNrLAogICAgICAgfQogCiAgICAgICB7Ci0Jc3RydWN0IGNhY2hlX2x2ICpjYWNoZTsKKwlz
dHJ1Y3QgaWdub3JlZF9mZWF0dXJlX2x2ICppZ25vcmVkX2ZlYXR1cmU7CiAKLQlmb3IgKGNhY2hl
ID0gY2FjaGVfbHZzOyBjYWNoZTsgY2FjaGUgPSBjYWNoZS0+bmV4dCkKKwlmb3IgKGlnbm9yZWRf
ZmVhdHVyZSA9IGlnbm9yZWRfZmVhdHVyZV9sdnM7IGlnbm9yZWRfZmVhdHVyZTsgaWdub3JlZF9m
ZWF0dXJlID0gaWdub3JlZF9mZWF0dXJlLT5uZXh0KQogCSAgewogCSAgICBzdHJ1Y3QgZ3J1Yl9k
aXNrZmlsdGVyX2x2ICpsdjsKIAogCSAgICBmb3IgKGx2ID0gdmctPmx2czsgbHY7IGx2ID0gbHYt
Pm5leHQpCi0JICAgICAgaWYgKGdydWJfc3RyY21wIChsdi0+bmFtZSwgY2FjaGUtPm9yaWdpbikg
PT0gMCkKKwkgICAgICBpZiAoZ3J1Yl9zdHJjbXAgKGx2LT5uYW1lLCBpZ25vcmVkX2ZlYXR1cmUt
Pm9yaWdpbikgPT0gMCkKIAkJYnJlYWs7CiAJICAgIGlmIChsdikKIAkgICAgICB7Ci0JCWNhY2hl
LT5sdi0+c2VnbWVudHMgPSBncnViX2NhbGxvYyAobHYtPnNlZ21lbnRfY291bnQsIHNpemVvZiAo
Kmx2LT5zZWdtZW50cykpOwotCQlpZiAoIWNhY2hlLT5sdi0+c2VnbWVudHMpCisJCWlnbm9yZWRf
ZmVhdHVyZS0+bHYtPnNlZ21lbnRzID0gZ3J1Yl9jYWxsb2MgKGx2LT5zZWdtZW50X2NvdW50LCBz
aXplb2YgKCpsdi0+c2VnbWVudHMpKTsKKwkJaWYgKCFpZ25vcmVkX2ZlYXR1cmUtPmx2LT5zZWdt
ZW50cykKIAkJICB7Ci0JCSAgICBncnViX2x2bV9mcmVlX2NhY2hlX2x2cyAoY2FjaGVfbHZzKTsK
KwkJICAgIGdydWJfbHZtX2ZyZWVfaWdub3JlZF9mZWF0dXJlX2x2cyAoaWdub3JlZF9mZWF0dXJl
X2x2cyk7CiAJCSAgICBnb3RvIGZhaWw0OwogCQkgIH0KLQkJZ3J1Yl9tZW1jcHkgKGNhY2hlLT5s
di0+c2VnbWVudHMsIGx2LT5zZWdtZW50cywgbHYtPnNlZ21lbnRfY291bnQgKiBzaXplb2YgKCps
di0+c2VnbWVudHMpKTsKKwkJZ3J1Yl9tZW1jcHkgKGlnbm9yZWRfZmVhdHVyZS0+bHYtPnNlZ21l
bnRzLCBsdi0+c2VnbWVudHMsIGx2LT5zZWdtZW50X2NvdW50ICogc2l6ZW9mICgqbHYtPnNlZ21l
bnRzKSk7CiAKIAkJZm9yIChpID0gMDsgaSA8IGx2LT5zZWdtZW50X2NvdW50OyArK2kpCiAJCSAg
ewogCQkgICAgc3RydWN0IGdydWJfZGlza2ZpbHRlcl9ub2RlICpub2RlcyA9IGx2LT5zZWdtZW50
c1tpXS5ub2RlczsKIAkJICAgIGdydWJfc2l6ZV90IG5vZGVfY291bnQgPSBsdi0+c2VnbWVudHNb
aV0ubm9kZV9jb3VudDsKIAotCQkgICAgY2FjaGUtPmx2LT5zZWdtZW50c1tpXS5ub2RlcyA9IGdy
dWJfY2FsbG9jIChub2RlX2NvdW50LCBzaXplb2YgKCpub2RlcykpOwotCQkgICAgaWYgKCFjYWNo
ZS0+bHYtPnNlZ21lbnRzW2ldLm5vZGVzKQorCQkgICAgaWdub3JlZF9mZWF0dXJlLT5sdi0+c2Vn
bWVudHNbaV0ubm9kZXMgPSBncnViX2NhbGxvYyAobm9kZV9jb3VudCwgc2l6ZW9mICgqbm9kZXMp
KTsKKwkJICAgIGlmICghaWdub3JlZF9mZWF0dXJlLT5sdi0+c2VnbWVudHNbaV0ubm9kZXMpCiAJ
CSAgICAgIHsKIAkJCWZvciAoaiA9IDA7IGogPCBpOyArK2opCi0JCQkgIGdydWJfZnJlZSAoY2Fj
aGUtPmx2LT5zZWdtZW50c1tqXS5ub2Rlcyk7Ci0JCQlncnViX2ZyZWUgKGNhY2hlLT5sdi0+c2Vn
bWVudHMpOwotCQkJY2FjaGUtPmx2LT5zZWdtZW50cyA9IE5VTEw7Ci0JCQlncnViX2x2bV9mcmVl
X2NhY2hlX2x2cyAoY2FjaGVfbHZzKTsKKwkJCSAgZ3J1Yl9mcmVlIChpZ25vcmVkX2ZlYXR1cmUt
Pmx2LT5zZWdtZW50c1tqXS5ub2Rlcyk7CisJCQlncnViX2ZyZWUgKGlnbm9yZWRfZmVhdHVyZS0+
bHYtPnNlZ21lbnRzKTsKKwkJCWlnbm9yZWRfZmVhdHVyZS0+bHYtPnNlZ21lbnRzID0gTlVMTDsK
KwkJCWdydWJfbHZtX2ZyZWVfaWdub3JlZF9mZWF0dXJlX2x2cyAoaWdub3JlZF9mZWF0dXJlX2x2
cyk7CiAJCQlnb3RvIGZhaWw0OwogCQkgICAgICB9Ci0JCSAgICBncnViX21lbWNweSAoY2FjaGUt
Pmx2LT5zZWdtZW50c1tpXS5ub2Rlcywgbm9kZXMsIG5vZGVfY291bnQgKiBzaXplb2YgKCpub2Rl
cykpOworCQkgICAgZ3J1Yl9tZW1jcHkgKGlnbm9yZWRfZmVhdHVyZS0+bHYtPnNlZ21lbnRzW2ld
Lm5vZGVzLCBub2Rlcywgbm9kZV9jb3VudCAqIHNpemVvZiAoKm5vZGVzKSk7CiAJCSAgfQogCi0J
CWlmIChjYWNoZS0+bHYtPnNlZ21lbnRzKQorCQlpZiAoaWdub3JlZF9mZWF0dXJlLT5sdi0+c2Vn
bWVudHMpCiAJCSAgewotCQkgICAgY2FjaGUtPmx2LT5zZWdtZW50X2NvdW50ID0gbHYtPnNlZ21l
bnRfY291bnQ7Ci0JCSAgICBjYWNoZS0+bHYtPnZnID0gdmc7Ci0JCSAgICBjYWNoZS0+bHYtPm5l
eHQgPSB2Zy0+bHZzOwotCQkgICAgdmctPmx2cyA9IGNhY2hlLT5sdjsKLQkJICAgIGNhY2hlLT5s
diA9IE5VTEw7CisJCSAgICBpZ25vcmVkX2ZlYXR1cmUtPmx2LT5zZWdtZW50X2NvdW50ID0gbHYt
PnNlZ21lbnRfY291bnQ7CisJCSAgICBpZ25vcmVkX2ZlYXR1cmUtPmx2LT52ZyA9IHZnOworCQkg
ICAgaWdub3JlZF9mZWF0dXJlLT5sdi0+bmV4dCA9IHZnLT5sdnM7CisJCSAgICB2Zy0+bHZzID0g
aWdub3JlZF9mZWF0dXJlLT5sdjsKKwkJICAgIGlnbm9yZWRfZmVhdHVyZS0+bHYgPSBOVUxMOwog
CQkgIH0KIAkgICAgICB9CiAJICB9CiAgICAgICB9CiAKLSAgICAgIGdydWJfbHZtX2ZyZWVfY2Fj
aGVfbHZzIChjYWNoZV9sdnMpOworCSAgZ3J1Yl9sdm1fZnJlZV9pZ25vcmVkX2ZlYXR1cmVfbHZz
IChpZ25vcmVkX2ZlYXR1cmVfbHZzKTsKICAgICAgIGlmIChncnViX2Rpc2tmaWx0ZXJfdmdfcmVn
aXN0ZXIgKHZnKSkKIAlnb3RvIGZhaWw0OwogICAgIH0KLS0gCjIuMzkuNQoK
--0000000000003adbe30628b92e54
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--0000000000003adbe30628b92e54--

