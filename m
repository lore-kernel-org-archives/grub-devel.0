Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 3C4E7C27C53
	for <grub-devel@archiver.kernel.org>; Sun,  9 Jun 2024 19:35:25 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sGOJw-0008BM-Hc; Sun, 09 Jun 2024 15:35:16 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <simonpatp@gmail.com>)
 id 1sGOJv-0008AS-0G
 for grub-devel@gnu.org; Sun, 09 Jun 2024 15:35:15 -0400
Received: from mail-lj1-x22f.google.com ([2a00:1450:4864:20::22f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <simonpatp@gmail.com>)
 id 1sGOJs-0003Ig-9T
 for grub-devel@gnu.org; Sun, 09 Jun 2024 15:35:14 -0400
Received: by mail-lj1-x22f.google.com with SMTP id
 38308e7fff4ca-2ebe0a81dc8so6681221fa.2
 for <grub-devel@gnu.org>; Sun, 09 Jun 2024 12:35:11 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1717961710; x=1718566510; darn=gnu.org;
 h=to:subject:message-id:date:from:mime-version:from:to:cc:subject
 :date:message-id:reply-to;
 bh=zIcThF2SlakHnogY+EMILG7fN6y3lAaLItx70nHkqFU=;
 b=NwoSNnS6mrTi2Rw5Tqx9OP6My3DNtzuZNgdwcUvvodvPYePhMBiARtusbkaB7yE/ui
 pi3/assdRxxaYmZ2J45wny2+WTa2zjxXDaLZr4db7nykEaN2mfHGfd9xtu0agkOuwBRM
 6okPZyDzq4bb9OFD4yXqTWpvYeqzTJDJ5c0SL1m1Eymv81Y660usk38L8lXLWYmGhYmc
 V0FlcxzMR4aNSUeUWE8rkh088abE8ss7fTH9+IWu50TXh50JHLUDeHYeNeccXhoPxNrC
 OY4yWz4moSKauEnCJDSI0hXk/zvdqP4g1wMJdCZp6NiPgtHFErTBm4YfNgl9qg0XEcVS
 tkMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1717961710; x=1718566510;
 h=to:subject:message-id:date:from:mime-version:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to;
 bh=zIcThF2SlakHnogY+EMILG7fN6y3lAaLItx70nHkqFU=;
 b=Z6kEUcxhueIIeRCs/E5eu8Jd1FmUnCf4rUiDLnSAaCLF1Woe64N5OXtF1DmwsTdHGY
 ZeQHqCpi4Zcm7GaE6KfA8xF7gFc0ShLo+8PJ3DfBMDvg6iZPvd7eqfbl380QrGMb/ySj
 pWw6W3dMc7o4vwpxyvgHlbCPwktpXJcoGWfOqlpCKgmFjGAU9o4GRGfAdtmf0JCFifk0
 rsYN2WCf8Lg+nJWGU4dVOFxxZ9VOwIthfBNhhioGX06p89PDAuTLhQnoixTXHvtiCVmd
 /Kaci2bSydQJSxEDuHbAX3wPz7vxFnzUwkU4M+hpEHjjnRuReENv1yeLvx4eb5oK8l0p
 EtQw==
X-Gm-Message-State: AOJu0YzaN82/laRUjA8ZHrLE5TZh7kwCuBAxP0/xBVsBnzbDJ4Q2TZKE
 qBiEKHhhvoRJbYsi1QU/5E/93z+MH7ulWawMjPcgQ7VgvlJ0ohABiWmWvPwBBToUsgZL8+6Gx+2
 e1xDPkf8lTY8xslJrdsCqLDTAuG67QhSx
X-Google-Smtp-Source: AGHT+IFl44QVHfFunytYepu6Z+g711VZwbOLS+bT3l1hq3CioDfJxQ5iStAy74zJ2J5fwRg0I7LEqyZ/v2tmKhK3X5k=
X-Received: by 2002:a2e:2202:0:b0:2eb:17fe:a14b with SMTP id
 38308e7fff4ca-2eb17fea1b8mr40712451fa.3.1717961709263; Sun, 09 Jun 2024
 12:35:09 -0700 (PDT)
MIME-Version: 1.0
From: Patrick Plenefisch <simonpatp@gmail.com>
Date: Sun, 9 Jun 2024 15:34:58 -0400
Message-ID: <CAOCpoWcMf9xeg8x1gB=56ZK4L-WRKcNq-WfnqUa7WKm0jiJULQ@mail.gmail.com>
Subject: [PATCH 1/2] disk/lvm: Make cache_lv more generic as ignored_feature_lv
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary="0000000000006b3a66061a7a212f"
Received-SPF: pass client-ip=2a00:1450:4864:20::22f;
 envelope-from=simonpatp@gmail.com; helo=mail-lj1-x22f.google.com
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
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--0000000000006b3a66061a7a212f
Content-Type: text/plain; charset="UTF-8"

This patch isn't necessary by itself, but when combined with the next
patch it enhances readability as ignored_features_lv is then used for
multiple types of extra LV's, not just cache LV's

Signed-off-by: Patrick Plenefisch <simonpatp@gmail.com>
---
 grub-core/disk/lvm.c | 179 +++++++++++++++++++------------------------
 1 file changed, 77 insertions(+), 102 deletions(-)

diff --git a/grub-core/disk/lvm.c b/grub-core/disk/lvm.c
index 794248540..10bc965a4 100644
--- a/grub-core/disk/lvm.c
+++ b/grub-core/disk/lvm.c
@@ -34,12 +34,11 @@

 GRUB_MOD_LICENSE ("GPLv3+");

-struct cache_lv
+struct ignored_feature_lv
 {
   struct grub_diskfilter_lv *lv;
-  char *cache_pool;
   char *origin;
-  struct cache_lv *next;
+  struct ignored_feature_lv *next;
 };


@@ -105,30 +104,29 @@ grub_lvm_check_flag (const char *p, const char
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
+      grub_free (ignored_feature);
     }
 }

@@ -325,7 +323,7 @@ grub_lvm_detect (grub_disk_t disk,

   if (! vg)
     {
-      struct cache_lv *cache_lvs = NULL;
+      struct ignored_feature_lv *ignored_feature_lvs = NULL;

       /* First time we see this volume group. We've to create the
      whole volume group structure. */
@@ -810,105 +808,82 @@ grub_lvm_detect (grub_disk_t disk,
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

-              p2 = grub_strstr (p, "cache_pool = \"");
-              if (!p2)
-            goto cache_lv_fail;
-
-              p2 = grub_strchr (p2, '"');
-              if (!p2)
-            goto cache_lv_fail;
-
-              p3 = ++p2;
-              if (p3 == mda_end)
-            goto cache_lv_fail;
-              p3 = grub_strchr (p3, '"');
-              if (!p3)
-            goto cache_lv_fail;
-
-              sz = p3 - p2;
-
-              cache->cache_pool = grub_malloc (sz + 1);
-              if (!cache->cache_pool)
-            goto cache_lv_fail;
-              grub_memcpy (cache->cache_pool, p2, sz);
-              cache->cache_pool[sz] = '\0';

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
@@ -993,56 +968,56 @@ grub_lvm_detect (grub_disk_t disk,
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
2.39.2

--0000000000006b3a66061a7a212f
Content-Type: text/x-patch; charset="US-ASCII"; 
	name="0001-disk-lvm-Make-cache_lv-more-generic-as-ignored_featu.patch"
Content-Disposition: attachment; 
	filename="0001-disk-lvm-Make-cache_lv-more-generic-as-ignored_featu.patch"
Content-Transfer-Encoding: base64
Content-ID: <f_lx7xzv540>
X-Attachment-Id: f_lx7xzv540

RnJvbSA5MDMzZjMxYTQyOTU4ZDA2NjY2ZGQ5NWU3MGFjNWNiNWI2NmNhYTVkIE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBQYXRyaWNrIFBsZW5lZmlzY2ggPHNpbW9ucGF0cEBnbWFpbC5j
b20+CkRhdGU6IFN1biwgMTggRmViIDIwMjQgMTg6Mjk6NDMgLTA1MDAKU3ViamVjdDogW1BBVENI
IDEvMl0gZGlzay9sdm06IE1ha2UgY2FjaGVfbHYgbW9yZSBnZW5lcmljIGFzCiBpZ25vcmVkX2Zl
YXR1cmVfbHYKClRoaXMgcGF0Y2ggaXNuJ3QgbmVjZXNzYXJ5IGJ5IGl0c2VsZiwgYnV0IHdoZW4g
Y29tYmluZWQgd2l0aCB0aGUgbmV4dCBwYXRjaCBpdCBlbmhhbmNlcyByZWFkYWJpbGl0eSBhcyBp
Z25vcmVkX2ZlYXR1cmVzX2x2IGlzIHRoZW4gdXNlZCBmb3IgbXVsdGlwbGUgdHlwZXMgb2YgZXh0
cmEgTFYncywgbm90IGp1c3QgY2FjaGUgTFYncwoKU2lnbmVkLW9mZi1ieTogUGF0cmljayBQbGVu
ZWZpc2NoIDxzaW1vbnBhdHBAZ21haWwuY29tPgotLS0KIGdydWItY29yZS9kaXNrL2x2bS5jIHwg
MTc5ICsrKysrKysrKysrKysrKysrKystLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0KIDEgZmlsZSBj
aGFuZ2VkLCA3NyBpbnNlcnRpb25zKCspLCAxMDIgZGVsZXRpb25zKC0pCgpkaWZmIC0tZ2l0IGEv
Z3J1Yi1jb3JlL2Rpc2svbHZtLmMgYi9ncnViLWNvcmUvZGlzay9sdm0uYwppbmRleCA3OTQyNDg1
NDAuLjEwYmM5NjVhNCAxMDA2NDQKLS0tIGEvZ3J1Yi1jb3JlL2Rpc2svbHZtLmMKKysrIGIvZ3J1
Yi1jb3JlL2Rpc2svbHZtLmMKQEAgLTM0LDEyICszNCwxMSBAQAogCiBHUlVCX01PRF9MSUNFTlNF
ICgiR1BMdjMrIik7CiAKLXN0cnVjdCBjYWNoZV9sdgorc3RydWN0IGlnbm9yZWRfZmVhdHVyZV9s
dgogewogICBzdHJ1Y3QgZ3J1Yl9kaXNrZmlsdGVyX2x2ICpsdjsKLSAgY2hhciAqY2FjaGVfcG9v
bDsKICAgY2hhciAqb3JpZ2luOwotICBzdHJ1Y3QgY2FjaGVfbHYgKm5leHQ7CisgIHN0cnVjdCBp
Z25vcmVkX2ZlYXR1cmVfbHYgKm5leHQ7CiB9OwogCiAMCkBAIC0xMDUsMzAgKzEwNCwyOSBAQCBn
cnViX2x2bV9jaGVja19mbGFnIChjb25zdCBjaGFyICpwLCBjb25zdCBjaGFyICpzdHIsIGNvbnN0
IGNoYXIgKmZsYWcpCiB9CiAKIHN0YXRpYyB2b2lkCi1ncnViX2x2bV9mcmVlX2NhY2hlX2x2cyAo
c3RydWN0IGNhY2hlX2x2ICpjYWNoZV9sdnMpCitncnViX2x2bV9mcmVlX2lnbm9yZWRfZmVhdHVy
ZV9sdnMgKHN0cnVjdCBpZ25vcmVkX2ZlYXR1cmVfbHYgKmlnbm9yZWRfZmVhdHVyZV9sdnMpCiB7
Ci0gIHN0cnVjdCBjYWNoZV9sdiAqY2FjaGU7CisgIHN0cnVjdCBpZ25vcmVkX2ZlYXR1cmVfbHYg
Kmlnbm9yZWRfZmVhdHVyZTsKIAotICB3aGlsZSAoKGNhY2hlID0gY2FjaGVfbHZzKSkKKyAgd2hp
bGUgKChpZ25vcmVkX2ZlYXR1cmUgPSBpZ25vcmVkX2ZlYXR1cmVfbHZzKSkKICAgICB7Ci0gICAg
ICBjYWNoZV9sdnMgPSBjYWNoZV9sdnMtPm5leHQ7CisgICAgICBpZ25vcmVkX2ZlYXR1cmVfbHZz
ID0gaWdub3JlZF9mZWF0dXJlX2x2cy0+bmV4dDsKIAotICAgICAgaWYgKGNhY2hlLT5sdikKKyAg
ICAgIGlmIChpZ25vcmVkX2ZlYXR1cmUtPmx2KQogCXsKIAkgIHVuc2lnbmVkIGludCBpOwogCi0J
ICBmb3IgKGkgPSAwOyBpIDwgY2FjaGUtPmx2LT5zZWdtZW50X2NvdW50OyArK2kpCi0JICAgIGlm
IChjYWNoZS0+bHYtPnNlZ21lbnRzKQotCSAgICAgIGdydWJfZnJlZSAoY2FjaGUtPmx2LT5zZWdt
ZW50c1tpXS5ub2Rlcyk7Ci0JICBncnViX2ZyZWUgKGNhY2hlLT5sdi0+c2VnbWVudHMpOwotCSAg
Z3J1Yl9mcmVlIChjYWNoZS0+bHYtPmZ1bGxuYW1lKTsKLQkgIGdydWJfZnJlZSAoY2FjaGUtPmx2
LT5pZG5hbWUpOwotCSAgZ3J1Yl9mcmVlIChjYWNoZS0+bHYtPm5hbWUpOworCSAgZm9yIChpID0g
MDsgaSA8IGlnbm9yZWRfZmVhdHVyZS0+bHYtPnNlZ21lbnRfY291bnQ7ICsraSkKKwkgICAgaWYg
KGlnbm9yZWRfZmVhdHVyZS0+bHYtPnNlZ21lbnRzKQorCSAgICAgIGdydWJfZnJlZSAoaWdub3Jl
ZF9mZWF0dXJlLT5sdi0+c2VnbWVudHNbaV0ubm9kZXMpOworCSAgZ3J1Yl9mcmVlIChpZ25vcmVk
X2ZlYXR1cmUtPmx2LT5zZWdtZW50cyk7CisJICBncnViX2ZyZWUgKGlnbm9yZWRfZmVhdHVyZS0+
bHYtPmZ1bGxuYW1lKTsKKwkgIGdydWJfZnJlZSAoaWdub3JlZF9mZWF0dXJlLT5sdi0+aWRuYW1l
KTsKKwkgIGdydWJfZnJlZSAoaWdub3JlZF9mZWF0dXJlLT5sdi0+bmFtZSk7CiAJfQotICAgICAg
Z3J1Yl9mcmVlIChjYWNoZS0+bHYpOwotICAgICAgZ3J1Yl9mcmVlIChjYWNoZS0+b3JpZ2luKTsK
LSAgICAgIGdydWJfZnJlZSAoY2FjaGUtPmNhY2hlX3Bvb2wpOwotICAgICAgZ3J1Yl9mcmVlIChj
YWNoZSk7CisgICAgICBncnViX2ZyZWUgKGlnbm9yZWRfZmVhdHVyZS0+bHYpOworICAgICAgZ3J1
Yl9mcmVlIChpZ25vcmVkX2ZlYXR1cmUtPm9yaWdpbik7CisgICAgICBncnViX2ZyZWUgKGlnbm9y
ZWRfZmVhdHVyZSk7CiAgICAgfQogfQogCkBAIC0zMjUsNyArMzIzLDcgQEAgZ3J1Yl9sdm1fZGV0
ZWN0IChncnViX2Rpc2tfdCBkaXNrLAogCiAgIGlmICghIHZnKQogICAgIHsKLSAgICAgIHN0cnVj
dCBjYWNoZV9sdiAqY2FjaGVfbHZzID0gTlVMTDsKKyAgICAgIHN0cnVjdCBpZ25vcmVkX2ZlYXR1
cmVfbHYgKmlnbm9yZWRfZmVhdHVyZV9sdnMgPSBOVUxMOwogCiAgICAgICAvKiBGaXJzdCB0aW1l
IHdlIHNlZSB0aGlzIHZvbHVtZSBncm91cC4gV2UndmUgdG8gY3JlYXRlIHRoZQogCSB3aG9sZSB2
b2x1bWUgZ3JvdXAgc3RydWN0dXJlLiAqLwpAQCAtODEwLDEwNSArODA4LDgyIEBAIGdydWJfbHZt
X2RldGVjdCAoZ3J1Yl9kaXNrX3QgZGlzaywKIAkJICBlbHNlIGlmIChncnViX21lbWNtcCAocCwg
ImNhY2hlXCIiLAogCQkJCSAgIHNpemVvZiAoImNhY2hlXCIiKSAtIDEpID09IDApCiAJCSAgICB7
Ci0JCSAgICAgIHN0cnVjdCBjYWNoZV9sdiAqY2FjaGUgPSBOVUxMOworCQkgICAgICBzdHJ1Y3Qg
aWdub3JlZF9mZWF0dXJlX2x2ICppZ25vcmVkX2ZlYXR1cmUgPSBOVUxMOwogCiAJCSAgICAgIGNo
YXIgKnAyLCAqcDM7CiAJCSAgICAgIGdydWJfc2l6ZV90IHN6OwogCi0JCSAgICAgIGNhY2hlID0g
Z3J1Yl96YWxsb2MgKHNpemVvZiAoKmNhY2hlKSk7Ci0JCSAgICAgIGlmICghY2FjaGUpCi0JCQln
b3RvIGNhY2hlX2x2X2ZhaWw7Ci0JCSAgICAgIGNhY2hlLT5sdiA9IGdydWJfemFsbG9jIChzaXpl
b2YgKCpjYWNoZS0+bHYpKTsKLQkJICAgICAgaWYgKCFjYWNoZS0+bHYpCi0JCQlnb3RvIGNhY2hl
X2x2X2ZhaWw7Ci0JCSAgICAgIGdydWJfbWVtY3B5IChjYWNoZS0+bHYsIGx2LCBzaXplb2YgKCpj
YWNoZS0+bHYpKTsKKwkJICAgICAgaWdub3JlZF9mZWF0dXJlID0gZ3J1Yl96YWxsb2MgKHNpemVv
ZiAoKmlnbm9yZWRfZmVhdHVyZSkpOworCQkgICAgICBpZiAoIWlnbm9yZWRfZmVhdHVyZSkKKwkJ
CWdvdG8gaWdub3JlZF9mZWF0dXJlX2x2X2ZhaWw7CisJCSAgICAgIGlnbm9yZWRfZmVhdHVyZS0+
bHYgPSBncnViX3phbGxvYyAoc2l6ZW9mICgqaWdub3JlZF9mZWF0dXJlLT5sdikpOworCQkgICAg
ICBpZiAoIWlnbm9yZWRfZmVhdHVyZS0+bHYpCisJCQlnb3RvIGlnbm9yZWRfZmVhdHVyZV9sdl9m
YWlsOworCQkgICAgICBncnViX21lbWNweSAoaWdub3JlZF9mZWF0dXJlLT5sdiwgbHYsIHNpemVv
ZiAoKmlnbm9yZWRfZmVhdHVyZS0+bHYpKTsKIAogCQkgICAgICBpZiAobHYtPmZ1bGxuYW1lKQog
CQkJewotCQkJICBjYWNoZS0+bHYtPmZ1bGxuYW1lID0gZ3J1Yl9zdHJkdXAgKGx2LT5mdWxsbmFt
ZSk7Ci0JCQkgIGlmICghY2FjaGUtPmx2LT5mdWxsbmFtZSkKLQkJCSAgICBnb3RvIGNhY2hlX2x2
X2ZhaWw7CisJCQkgIGlnbm9yZWRfZmVhdHVyZS0+bHYtPmZ1bGxuYW1lID0gZ3J1Yl9zdHJkdXAg
KGx2LT5mdWxsbmFtZSk7CisJCQkgIGlmICghaWdub3JlZF9mZWF0dXJlLT5sdi0+ZnVsbG5hbWUp
CisJCQkgICAgZ290byBpZ25vcmVkX2ZlYXR1cmVfbHZfZmFpbDsKIAkJCX0KIAkJICAgICAgaWYg
KGx2LT5pZG5hbWUpCiAJCQl7Ci0JCQkgIGNhY2hlLT5sdi0+aWRuYW1lID0gZ3J1Yl9zdHJkdXAg
KGx2LT5pZG5hbWUpOwotCQkJICBpZiAoIWNhY2hlLT5sdi0+aWRuYW1lKQotCQkJICAgIGdvdG8g
Y2FjaGVfbHZfZmFpbDsKKwkJCSAgaWdub3JlZF9mZWF0dXJlLT5sdi0+aWRuYW1lID0gZ3J1Yl9z
dHJkdXAgKGx2LT5pZG5hbWUpOworCQkJICBpZiAoIWlnbm9yZWRfZmVhdHVyZS0+bHYtPmlkbmFt
ZSkKKwkJCSAgICBnb3RvIGlnbm9yZWRfZmVhdHVyZV9sdl9mYWlsOwogCQkJfQogCQkgICAgICBp
ZiAobHYtPm5hbWUpCiAJCQl7Ci0JCQkgIGNhY2hlLT5sdi0+bmFtZSA9IGdydWJfc3RyZHVwIChs
di0+bmFtZSk7Ci0JCQkgIGlmICghY2FjaGUtPmx2LT5uYW1lKQotCQkJICAgIGdvdG8gY2FjaGVf
bHZfZmFpbDsKKwkJCSAgaWdub3JlZF9mZWF0dXJlLT5sdi0+bmFtZSA9IGdydWJfc3RyZHVwIChs
di0+bmFtZSk7CisJCQkgIGlmICghaWdub3JlZF9mZWF0dXJlLT5sdi0+bmFtZSkKKwkJCSAgICBn
b3RvIGlnbm9yZWRfZmVhdHVyZV9sdl9mYWlsOwogCQkJfQogCiAJCSAgICAgIHNraXBfbHYgPSAx
OwogCi0JCSAgICAgIHAyID0gZ3J1Yl9zdHJzdHIgKHAsICJjYWNoZV9wb29sID0gXCIiKTsKLQkJ
ICAgICAgaWYgKCFwMikKLQkJCWdvdG8gY2FjaGVfbHZfZmFpbDsKLQotCQkgICAgICBwMiA9IGdy
dWJfc3RyY2hyIChwMiwgJyInKTsKLQkJICAgICAgaWYgKCFwMikKLQkJCWdvdG8gY2FjaGVfbHZf
ZmFpbDsKLQotCQkgICAgICBwMyA9ICsrcDI7Ci0JCSAgICAgIGlmIChwMyA9PSBtZGFfZW5kKQot
CQkJZ290byBjYWNoZV9sdl9mYWlsOwotCQkgICAgICBwMyA9IGdydWJfc3RyY2hyIChwMywgJyIn
KTsKLQkJICAgICAgaWYgKCFwMykKLQkJCWdvdG8gY2FjaGVfbHZfZmFpbDsKLQotCQkgICAgICBz
eiA9IHAzIC0gcDI7Ci0KLQkJICAgICAgY2FjaGUtPmNhY2hlX3Bvb2wgPSBncnViX21hbGxvYyAo
c3ogKyAxKTsKLQkJICAgICAgaWYgKCFjYWNoZS0+Y2FjaGVfcG9vbCkKLQkJCWdvdG8gY2FjaGVf
bHZfZmFpbDsKLQkJICAgICAgZ3J1Yl9tZW1jcHkgKGNhY2hlLT5jYWNoZV9wb29sLCBwMiwgc3op
OwotCQkgICAgICBjYWNoZS0+Y2FjaGVfcG9vbFtzel0gPSAnXDAnOwogCiAJCSAgICAgIHAyID0g
Z3J1Yl9zdHJzdHIgKHAsICJvcmlnaW4gPSBcIiIpOwogCQkgICAgICBpZiAoIXAyKQotCQkJZ290
byBjYWNoZV9sdl9mYWlsOworCQkJZ290byBpZ25vcmVkX2ZlYXR1cmVfbHZfZmFpbDsKIAogCQkg
ICAgICBwMiA9IGdydWJfc3RyY2hyIChwMiwgJyInKTsKIAkJICAgICAgaWYgKCFwMikKLQkJCWdv
dG8gY2FjaGVfbHZfZmFpbDsKKwkJCWdvdG8gaWdub3JlZF9mZWF0dXJlX2x2X2ZhaWw7CiAKIAkJ
ICAgICAgcDMgPSArK3AyOwogCQkgICAgICBpZiAocDMgPT0gbWRhX2VuZCkKLQkJCWdvdG8gY2Fj
aGVfbHZfZmFpbDsKKwkJCWdvdG8gaWdub3JlZF9mZWF0dXJlX2x2X2ZhaWw7CiAJCSAgICAgIHAz
ID0gZ3J1Yl9zdHJjaHIgKHAzLCAnIicpOwogCQkgICAgICBpZiAoIXAzKQotCQkJZ290byBjYWNo
ZV9sdl9mYWlsOworCQkJZ290byBpZ25vcmVkX2ZlYXR1cmVfbHZfZmFpbDsKIAogCQkgICAgICBz
eiA9IHAzIC0gcDI7CiAKLQkJICAgICAgY2FjaGUtPm9yaWdpbiA9IGdydWJfbWFsbG9jIChzeiAr
IDEpOwotCQkgICAgICBpZiAoIWNhY2hlLT5vcmlnaW4pCi0JCQlnb3RvIGNhY2hlX2x2X2ZhaWw7
Ci0JCSAgICAgIGdydWJfbWVtY3B5IChjYWNoZS0+b3JpZ2luLCBwMiwgc3opOwotCQkgICAgICBj
YWNoZS0+b3JpZ2luW3N6XSA9ICdcMCc7CisJCSAgICAgIGlnbm9yZWRfZmVhdHVyZS0+b3JpZ2lu
ID0gZ3J1Yl9tYWxsb2MgKHN6ICsgMSk7CisJCSAgICAgIGlmICghaWdub3JlZF9mZWF0dXJlLT5v
cmlnaW4pCisJCQlnb3RvIGlnbm9yZWRfZmVhdHVyZV9sdl9mYWlsOworCQkgICAgICBncnViX21l
bWNweSAoaWdub3JlZF9mZWF0dXJlLT5vcmlnaW4sIHAyLCBzeik7CisJCSAgICAgIGlnbm9yZWRf
ZmVhdHVyZS0+b3JpZ2luW3N6XSA9ICdcMCc7CiAKLQkJICAgICAgY2FjaGUtPm5leHQgPSBjYWNo
ZV9sdnM7Ci0JCSAgICAgIGNhY2hlX2x2cyA9IGNhY2hlOworCQkgICAgICBpZ25vcmVkX2ZlYXR1
cmUtPm5leHQgPSBpZ25vcmVkX2ZlYXR1cmVfbHZzOworCQkgICAgICBpZ25vcmVkX2ZlYXR1cmVf
bHZzID0gaWdub3JlZF9mZWF0dXJlOwogCQkgICAgICBicmVhazsKIAotCQkgICAgY2FjaGVfbHZf
ZmFpbDoKLQkJICAgICAgaWYgKGNhY2hlKQorCQkgICAgaWdub3JlZF9mZWF0dXJlX2x2X2ZhaWw6
CisJCSAgICAgIGlmIChpZ25vcmVkX2ZlYXR1cmUpCiAJCQl7Ci0JCQkgIGdydWJfZnJlZSAoY2Fj
aGUtPm9yaWdpbik7Ci0JCQkgIGdydWJfZnJlZSAoY2FjaGUtPmNhY2hlX3Bvb2wpOwotCQkJICBp
ZiAoY2FjaGUtPmx2KQorCQkJICBncnViX2ZyZWUgKGlnbm9yZWRfZmVhdHVyZS0+b3JpZ2luKTsK
KwkJCSAgaWYgKGlnbm9yZWRfZmVhdHVyZS0+bHYpCiAJCQkgICAgewotCQkJICAgICAgZ3J1Yl9m
cmVlIChjYWNoZS0+bHYtPmZ1bGxuYW1lKTsKLQkJCSAgICAgIGdydWJfZnJlZSAoY2FjaGUtPmx2
LT5pZG5hbWUpOwotCQkJICAgICAgZ3J1Yl9mcmVlIChjYWNoZS0+bHYtPm5hbWUpOworCQkJICAg
ICAgZ3J1Yl9mcmVlIChpZ25vcmVkX2ZlYXR1cmUtPmx2LT5mdWxsbmFtZSk7CisJCQkgICAgICBn
cnViX2ZyZWUgKGlnbm9yZWRfZmVhdHVyZS0+bHYtPmlkbmFtZSk7CisJCQkgICAgICBncnViX2Zy
ZWUgKGlnbm9yZWRfZmVhdHVyZS0+bHYtPm5hbWUpOwogCQkJICAgIH0KLQkJCSAgZ3J1Yl9mcmVl
IChjYWNoZS0+bHYpOwotCQkJICBncnViX2ZyZWUgKGNhY2hlKTsKKwkJCSAgZ3J1Yl9mcmVlIChp
Z25vcmVkX2ZlYXR1cmUtPmx2KTsKKwkJCSAgZ3J1Yl9mcmVlIChpZ25vcmVkX2ZlYXR1cmUpOwog
CQkJfQotCQkgICAgICBncnViX2x2bV9mcmVlX2NhY2hlX2x2cyAoY2FjaGVfbHZzKTsKKwkJICAg
ICAgZ3J1Yl9sdm1fZnJlZV9pZ25vcmVkX2ZlYXR1cmVfbHZzIChpZ25vcmVkX2ZlYXR1cmVfbHZz
KTsKIAkJICAgICAgZ290byBmYWlsNDsKIAkJICAgIH0KIAkJICBlbHNlCkBAIC05OTMsNTYgKzk2
OCw1NiBAQCBncnViX2x2bV9kZXRlY3QgKGdydWJfZGlza190IGRpc2ssCiAgICAgICB9CiAKICAg
ICAgIHsKLQlzdHJ1Y3QgY2FjaGVfbHYgKmNhY2hlOworCXN0cnVjdCBpZ25vcmVkX2ZlYXR1cmVf
bHYgKmlnbm9yZWRfZmVhdHVyZTsKIAotCWZvciAoY2FjaGUgPSBjYWNoZV9sdnM7IGNhY2hlOyBj
YWNoZSA9IGNhY2hlLT5uZXh0KQorCWZvciAoaWdub3JlZF9mZWF0dXJlID0gaWdub3JlZF9mZWF0
dXJlX2x2czsgaWdub3JlZF9mZWF0dXJlOyBpZ25vcmVkX2ZlYXR1cmUgPSBpZ25vcmVkX2ZlYXR1
cmUtPm5leHQpCiAJICB7CiAJICAgIHN0cnVjdCBncnViX2Rpc2tmaWx0ZXJfbHYgKmx2OwogCiAJ
ICAgIGZvciAobHYgPSB2Zy0+bHZzOyBsdjsgbHYgPSBsdi0+bmV4dCkKLQkgICAgICBpZiAoZ3J1
Yl9zdHJjbXAgKGx2LT5uYW1lLCBjYWNoZS0+b3JpZ2luKSA9PSAwKQorCSAgICAgIGlmIChncnVi
X3N0cmNtcCAobHYtPm5hbWUsIGlnbm9yZWRfZmVhdHVyZS0+b3JpZ2luKSA9PSAwKQogCQlicmVh
azsKIAkgICAgaWYgKGx2KQogCSAgICAgIHsKLQkJY2FjaGUtPmx2LT5zZWdtZW50cyA9IGdydWJf
Y2FsbG9jIChsdi0+c2VnbWVudF9jb3VudCwgc2l6ZW9mICgqbHYtPnNlZ21lbnRzKSk7Ci0JCWlm
ICghY2FjaGUtPmx2LT5zZWdtZW50cykKKwkJaWdub3JlZF9mZWF0dXJlLT5sdi0+c2VnbWVudHMg
PSBncnViX2NhbGxvYyAobHYtPnNlZ21lbnRfY291bnQsIHNpemVvZiAoKmx2LT5zZWdtZW50cykp
OworCQlpZiAoIWlnbm9yZWRfZmVhdHVyZS0+bHYtPnNlZ21lbnRzKQogCQkgIHsKLQkJICAgIGdy
dWJfbHZtX2ZyZWVfY2FjaGVfbHZzIChjYWNoZV9sdnMpOworCQkgICAgZ3J1Yl9sdm1fZnJlZV9p
Z25vcmVkX2ZlYXR1cmVfbHZzIChpZ25vcmVkX2ZlYXR1cmVfbHZzKTsKIAkJICAgIGdvdG8gZmFp
bDQ7CiAJCSAgfQotCQlncnViX21lbWNweSAoY2FjaGUtPmx2LT5zZWdtZW50cywgbHYtPnNlZ21l
bnRzLCBsdi0+c2VnbWVudF9jb3VudCAqIHNpemVvZiAoKmx2LT5zZWdtZW50cykpOworCQlncnVi
X21lbWNweSAoaWdub3JlZF9mZWF0dXJlLT5sdi0+c2VnbWVudHMsIGx2LT5zZWdtZW50cywgbHYt
PnNlZ21lbnRfY291bnQgKiBzaXplb2YgKCpsdi0+c2VnbWVudHMpKTsKIAogCQlmb3IgKGkgPSAw
OyBpIDwgbHYtPnNlZ21lbnRfY291bnQ7ICsraSkKIAkJICB7CiAJCSAgICBzdHJ1Y3QgZ3J1Yl9k
aXNrZmlsdGVyX25vZGUgKm5vZGVzID0gbHYtPnNlZ21lbnRzW2ldLm5vZGVzOwogCQkgICAgZ3J1
Yl9zaXplX3Qgbm9kZV9jb3VudCA9IGx2LT5zZWdtZW50c1tpXS5ub2RlX2NvdW50OwogCi0JCSAg
ICBjYWNoZS0+bHYtPnNlZ21lbnRzW2ldLm5vZGVzID0gZ3J1Yl9jYWxsb2MgKG5vZGVfY291bnQs
IHNpemVvZiAoKm5vZGVzKSk7Ci0JCSAgICBpZiAoIWNhY2hlLT5sdi0+c2VnbWVudHNbaV0ubm9k
ZXMpCisJCSAgICBpZ25vcmVkX2ZlYXR1cmUtPmx2LT5zZWdtZW50c1tpXS5ub2RlcyA9IGdydWJf
Y2FsbG9jIChub2RlX2NvdW50LCBzaXplb2YgKCpub2RlcykpOworCQkgICAgaWYgKCFpZ25vcmVk
X2ZlYXR1cmUtPmx2LT5zZWdtZW50c1tpXS5ub2RlcykKIAkJICAgICAgewogCQkJZm9yIChqID0g
MDsgaiA8IGk7ICsraikKLQkJCSAgZ3J1Yl9mcmVlIChjYWNoZS0+bHYtPnNlZ21lbnRzW2pdLm5v
ZGVzKTsKLQkJCWdydWJfZnJlZSAoY2FjaGUtPmx2LT5zZWdtZW50cyk7Ci0JCQljYWNoZS0+bHYt
PnNlZ21lbnRzID0gTlVMTDsKLQkJCWdydWJfbHZtX2ZyZWVfY2FjaGVfbHZzIChjYWNoZV9sdnMp
OworCQkJICBncnViX2ZyZWUgKGlnbm9yZWRfZmVhdHVyZS0+bHYtPnNlZ21lbnRzW2pdLm5vZGVz
KTsKKwkJCWdydWJfZnJlZSAoaWdub3JlZF9mZWF0dXJlLT5sdi0+c2VnbWVudHMpOworCQkJaWdu
b3JlZF9mZWF0dXJlLT5sdi0+c2VnbWVudHMgPSBOVUxMOworCQkJZ3J1Yl9sdm1fZnJlZV9pZ25v
cmVkX2ZlYXR1cmVfbHZzIChpZ25vcmVkX2ZlYXR1cmVfbHZzKTsKIAkJCWdvdG8gZmFpbDQ7CiAJ
CSAgICAgIH0KLQkJICAgIGdydWJfbWVtY3B5IChjYWNoZS0+bHYtPnNlZ21lbnRzW2ldLm5vZGVz
LCBub2Rlcywgbm9kZV9jb3VudCAqIHNpemVvZiAoKm5vZGVzKSk7CisJCSAgICBncnViX21lbWNw
eSAoaWdub3JlZF9mZWF0dXJlLT5sdi0+c2VnbWVudHNbaV0ubm9kZXMsIG5vZGVzLCBub2RlX2Nv
dW50ICogc2l6ZW9mICgqbm9kZXMpKTsKIAkJICB9CiAKLQkJaWYgKGNhY2hlLT5sdi0+c2VnbWVu
dHMpCisJCWlmIChpZ25vcmVkX2ZlYXR1cmUtPmx2LT5zZWdtZW50cykKIAkJICB7Ci0JCSAgICBj
YWNoZS0+bHYtPnNlZ21lbnRfY291bnQgPSBsdi0+c2VnbWVudF9jb3VudDsKLQkJICAgIGNhY2hl
LT5sdi0+dmcgPSB2ZzsKLQkJICAgIGNhY2hlLT5sdi0+bmV4dCA9IHZnLT5sdnM7Ci0JCSAgICB2
Zy0+bHZzID0gY2FjaGUtPmx2OwotCQkgICAgY2FjaGUtPmx2ID0gTlVMTDsKKwkJICAgIGlnbm9y
ZWRfZmVhdHVyZS0+bHYtPnNlZ21lbnRfY291bnQgPSBsdi0+c2VnbWVudF9jb3VudDsKKwkJICAg
IGlnbm9yZWRfZmVhdHVyZS0+bHYtPnZnID0gdmc7CisJCSAgICBpZ25vcmVkX2ZlYXR1cmUtPmx2
LT5uZXh0ID0gdmctPmx2czsKKwkJICAgIHZnLT5sdnMgPSBpZ25vcmVkX2ZlYXR1cmUtPmx2Owor
CQkgICAgaWdub3JlZF9mZWF0dXJlLT5sdiA9IE5VTEw7CiAJCSAgfQogCSAgICAgIH0KIAkgIH0K
ICAgICAgIH0KIAotICAgICAgZ3J1Yl9sdm1fZnJlZV9jYWNoZV9sdnMgKGNhY2hlX2x2cyk7CisJ
ICBncnViX2x2bV9mcmVlX2lnbm9yZWRfZmVhdHVyZV9sdnMgKGlnbm9yZWRfZmVhdHVyZV9sdnMp
OwogICAgICAgaWYgKGdydWJfZGlza2ZpbHRlcl92Z19yZWdpc3RlciAodmcpKQogCWdvdG8gZmFp
bDQ7CiAgICAgfQotLSAKMi4zOS4yCgo=
--0000000000006b3a66061a7a212f
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--0000000000006b3a66061a7a212f--

