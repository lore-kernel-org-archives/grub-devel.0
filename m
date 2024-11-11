Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 58233D3ABEB
	for <grub-devel@archiver.kernel.org>; Mon, 11 Nov 2024 18:33:33 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tAZE0-0005K0-6W; Mon, 11 Nov 2024 13:33:21 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <simonpatp@gmail.com>)
 id 1tAZDs-0005Ib-53
 for grub-devel@gnu.org; Mon, 11 Nov 2024 13:33:14 -0500
Received: from mail-lf1-x12e.google.com ([2a00:1450:4864:20::12e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <simonpatp@gmail.com>)
 id 1tAZDp-0007xg-4m
 for grub-devel@gnu.org; Mon, 11 Nov 2024 13:33:11 -0500
Received: by mail-lf1-x12e.google.com with SMTP id
 2adb3069b0e04-539d9fffea1so4857939e87.2
 for <grub-devel@gnu.org>; Mon, 11 Nov 2024 10:33:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1731349987; x=1731954787; darn=gnu.org;
 h=to:subject:message-id:date:from:mime-version:from:to:cc:subject
 :date:message-id:reply-to;
 bh=BszHpK94KF19oPOrjqty7RloWO2E4rMgJa49bBGnRKY=;
 b=RQ/2ybnNJiBmaXU3it1Gag64hk+8DtuDJN0i5f9e5OT76T76IsJQ0WMOEYW2lZN28N
 MHnBsi0+2CBZL4ElNOyyOAZiiNTwOypBcoMnpo13YU1tExUOXOqT5HOQBEVdzs+ukwwX
 Svmy4ypxMeABqrJSKzUkZh5jeadNjRgvemzUFA0CQLr4nAuIiWoLJamA8q8/Q8noGB5M
 CVDqW73K6KDmipbrz5SOaEn4LqT3KI4FaGfx7PlOZTrELOexPDXlALmThK9t+T4cwU+p
 M9wIVOxmklma1Qo6vXg+6LgwPjxjbOrLcJ9bzhL3SUN9wVD/vkZ3928l8sC8QnJWo4Lj
 cUQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1731349987; x=1731954787;
 h=to:subject:message-id:date:from:mime-version:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to;
 bh=BszHpK94KF19oPOrjqty7RloWO2E4rMgJa49bBGnRKY=;
 b=ck64pbCnylqXa/fGsprCUNg5i61y5SBFwCvSeO0UcryS4Oe+AGaAc7EzaWL3CYdbi5
 S7xXBMuO7r+3tQ2WL40cvzQuvPfmAefeB8oV/rCBodfnFY4Bd5K7FS5fMALn1AC2iZgn
 fAljI1T175o3HLwXXXSmJbR8QD1jwwcXHg+6vZbN7CCyvUb948eiG0cjOIh+HTXRYebM
 cjXwzJ+uX2GU+oUjXDm+YmhjJF2RZk+a53ws4T5v2aeEVy/cmCS9qK+XLCpRYew3tk9R
 3xZLRKnhdGoK5ORny6mmfs48iQIkVo5wxS1ZK/EA7gUvjGyJX0dV28lXo5AtF6hrsqyB
 zL+w==
X-Forwarded-Encrypted: i=1;
 AJvYcCX+O/oO0InFhCaJERDctsUv3OpR5+UsFjFCJbac1xG2IwFauHsmETdyCzLjxXneCrdogycvVUInkvKc@gnu.org
X-Gm-Message-State: AOJu0Yy8F8/yYn/Nwtdv60AcehJUbfZq1rreqonwwrOTPhpR9sR+L2tg
 vezl5ILMdl8US9HquUreADWVtYleffT3QNxmNCMj8b+beMJVuVBo+IsdWAMr9UsWjxSndO5D8Mk
 GunXVzimAxx7hte5MSM4TN7U+VIgM4Zg2
X-Google-Smtp-Source: AGHT+IGjF0aZ0zrHkISFGLzwJom0s01Zcq7Hmz3trujlj9VMe1WM6/E4+3wAJMnTm6lucsr8Vu4kMk4BaVxmihh4zfI=
X-Received: by 2002:a05:6512:3ca5:b0:539:fcb7:8d53 with SMTP id
 2adb3069b0e04-53d862ebe27mr7316797e87.46.1731349987015; Mon, 11 Nov 2024
 10:33:07 -0800 (PST)
MIME-Version: 1.0
From: Patrick Plenefisch <simonpatp@gmail.com>
Date: Mon, 11 Nov 2024 13:32:54 -0500
Message-ID: <CAOCpoWcjpqq5LwMWdYgfGxgFRUvmVwT8y-EajXLkxhMzMX47aw@mail.gmail.com>
Subject: [PATCH 1/4 v11] disk/lvm: Make cache_lv more generic as
 ignored_feature_lv
To: Scottie Shore <scottie.shore@gmail.com>, Daniel Kiper <dkiper@net-space.pl>,
 The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary="000000000000f6036a0626a75409"
Received-SPF: pass client-ip=2a00:1450:4864:20::12e;
 envelope-from=simonpatp@gmail.com; helo=mail-lf1-x12e.google.com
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

--000000000000f6036a0626a75409
Content-Type: text/plain; charset="UTF-8"

This patch isn't necessary by itself, but when combined with the next
two patchs it enhances readability as ignored_features_lv is then used
for multiple types of extra LV's, not just cache LV's

Signed-off-by: Patrick Plenefisch <simonpatp@gmail.com>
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

--000000000000f6036a0626a75409
Content-Type: text/x-patch; charset="US-ASCII"; 
	name="0001-disk-lvm-Make-cache_lv-more-generic-as-ignored_featu.patch"
Content-Disposition: attachment; 
	filename="0001-disk-lvm-Make-cache_lv-more-generic-as-ignored_featu.patch"
Content-Transfer-Encoding: base64
Content-ID: <f_m3dczx500>
X-Attachment-Id: f_m3dczx500

RnJvbSAxMzE4YzgzYzk4ZmY0NzcyNTRmZDJjZjIyODk1YTE0YzM4Njg1MWQ4IE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBQYXRyaWNrIFBsZW5lZmlzY2ggPHNpbW9ucGF0cEBnbWFpbC5j
b20+CkRhdGU6IFR1ZSwgMTMgQXVnIDIwMjQgMjA6NDA6MDIgLTA0MDAKU3ViamVjdDogW1BBVENI
IDEvNF0gZGlzay9sdm06IE1ha2UgY2FjaGVfbHYgbW9yZSBnZW5lcmljIGFzCiBpZ25vcmVkX2Zl
YXR1cmVfbHYKClRoaXMgcGF0Y2ggaXNuJ3QgbmVjZXNzYXJ5IGJ5IGl0c2VsZiwgYnV0IHdoZW4g
Y29tYmluZWQgd2l0aCB0aGUgbmV4dCB0d28gcGF0Y2hzIGl0IGVuaGFuY2VzIHJlYWRhYmlsaXR5
IGFzIGlnbm9yZWRfZmVhdHVyZXNfbHYgaXMgdGhlbiB1c2VkIGZvciBtdWx0aXBsZSB0eXBlcyBv
ZiBleHRyYSBMVidzLCBub3QganVzdCBjYWNoZSBMVidzCgpTaWduZWQtb2ZmLWJ5OiBQYXRyaWNr
IFBsZW5lZmlzY2ggPHNpbW9ucGF0cEBnbWFpbC5jb20+Ci0tLQogZ3J1Yi1jb3JlL2Rpc2svbHZt
LmMgfCAxNzYgKysrKysrKysrKysrKysrKysrKysrLS0tLS0tLS0tLS0tLS0tLS0tLS0tLQogMSBm
aWxlIGNoYW5nZWQsIDg4IGluc2VydGlvbnMoKyksIDg4IGRlbGV0aW9ucygtKQoKZGlmZiAtLWdp
dCBhL2dydWItY29yZS9kaXNrL2x2bS5jIGIvZ3J1Yi1jb3JlL2Rpc2svbHZtLmMKaW5kZXggMGMz
MmM5NWY5Li4zNjAyMzI3OWYgMTAwNjQ0Ci0tLSBhL2dydWItY29yZS9kaXNrL2x2bS5jCisrKyBi
L2dydWItY29yZS9kaXNrL2x2bS5jCkBAIC0zNCwxMiArMzQsMTIgQEAKIAogR1JVQl9NT0RfTElD
RU5TRSAoIkdQTHYzKyIpOwogCi1zdHJ1Y3QgY2FjaGVfbHYKK3N0cnVjdCBpZ25vcmVkX2ZlYXR1
cmVfbHYKIHsKICAgc3RydWN0IGdydWJfZGlza2ZpbHRlcl9sdiAqbHY7CiAgIGNoYXIgKmNhY2hl
X3Bvb2w7CiAgIGNoYXIgKm9yaWdpbjsKLSAgc3RydWN0IGNhY2hlX2x2ICpuZXh0OworICBzdHJ1
Y3QgaWdub3JlZF9mZWF0dXJlX2x2ICpuZXh0OwogfTsKIAogDApAQCAtMTA1LDMwICsxMDUsMzAg
QEAgZ3J1Yl9sdm1fY2hlY2tfZmxhZyAoY29uc3QgY2hhciAqcCwgY29uc3QgY2hhciAqc3RyLCBj
b25zdCBjaGFyICpmbGFnKQogfQogCiBzdGF0aWMgdm9pZAotZ3J1Yl9sdm1fZnJlZV9jYWNoZV9s
dnMgKHN0cnVjdCBjYWNoZV9sdiAqY2FjaGVfbHZzKQorZ3J1Yl9sdm1fZnJlZV9pZ25vcmVkX2Zl
YXR1cmVfbHZzIChzdHJ1Y3QgaWdub3JlZF9mZWF0dXJlX2x2ICppZ25vcmVkX2ZlYXR1cmVfbHZz
KQogewotICBzdHJ1Y3QgY2FjaGVfbHYgKmNhY2hlOworICBzdHJ1Y3QgaWdub3JlZF9mZWF0dXJl
X2x2ICppZ25vcmVkX2ZlYXR1cmU7CiAKLSAgd2hpbGUgKChjYWNoZSA9IGNhY2hlX2x2cykpCisg
IHdoaWxlICgoaWdub3JlZF9mZWF0dXJlID0gaWdub3JlZF9mZWF0dXJlX2x2cykpCiAgICAgewot
ICAgICAgY2FjaGVfbHZzID0gY2FjaGVfbHZzLT5uZXh0OworICAgICAgaWdub3JlZF9mZWF0dXJl
X2x2cyA9IGlnbm9yZWRfZmVhdHVyZV9sdnMtPm5leHQ7CiAKLSAgICAgIGlmIChjYWNoZS0+bHYp
CisgICAgICBpZiAoaWdub3JlZF9mZWF0dXJlLT5sdikKIAl7CiAJICB1bnNpZ25lZCBpbnQgaTsK
IAotCSAgZm9yIChpID0gMDsgaSA8IGNhY2hlLT5sdi0+c2VnbWVudF9jb3VudDsgKytpKQotCSAg
ICBpZiAoY2FjaGUtPmx2LT5zZWdtZW50cykKLQkgICAgICBncnViX2ZyZWUgKGNhY2hlLT5sdi0+
c2VnbWVudHNbaV0ubm9kZXMpOwotCSAgZ3J1Yl9mcmVlIChjYWNoZS0+bHYtPnNlZ21lbnRzKTsK
LQkgIGdydWJfZnJlZSAoY2FjaGUtPmx2LT5mdWxsbmFtZSk7Ci0JICBncnViX2ZyZWUgKGNhY2hl
LT5sdi0+aWRuYW1lKTsKLQkgIGdydWJfZnJlZSAoY2FjaGUtPmx2LT5uYW1lKTsKKwkgIGZvciAo
aSA9IDA7IGkgPCBpZ25vcmVkX2ZlYXR1cmUtPmx2LT5zZWdtZW50X2NvdW50OyArK2kpCisJICAg
IGlmIChpZ25vcmVkX2ZlYXR1cmUtPmx2LT5zZWdtZW50cykKKwkgICAgICBncnViX2ZyZWUgKGln
bm9yZWRfZmVhdHVyZS0+bHYtPnNlZ21lbnRzW2ldLm5vZGVzKTsKKwkgIGdydWJfZnJlZSAoaWdu
b3JlZF9mZWF0dXJlLT5sdi0+c2VnbWVudHMpOworCSAgZ3J1Yl9mcmVlIChpZ25vcmVkX2ZlYXR1
cmUtPmx2LT5mdWxsbmFtZSk7CisJICBncnViX2ZyZWUgKGlnbm9yZWRfZmVhdHVyZS0+bHYtPmlk
bmFtZSk7CisJICBncnViX2ZyZWUgKGlnbm9yZWRfZmVhdHVyZS0+bHYtPm5hbWUpOwogCX0KLSAg
ICAgIGdydWJfZnJlZSAoY2FjaGUtPmx2KTsKLSAgICAgIGdydWJfZnJlZSAoY2FjaGUtPm9yaWdp
bik7Ci0gICAgICBncnViX2ZyZWUgKGNhY2hlLT5jYWNoZV9wb29sKTsKLSAgICAgIGdydWJfZnJl
ZSAoY2FjaGUpOworICAgICAgZ3J1Yl9mcmVlIChpZ25vcmVkX2ZlYXR1cmUtPmx2KTsKKyAgICAg
IGdydWJfZnJlZSAoaWdub3JlZF9mZWF0dXJlLT5vcmlnaW4pOworICAgICAgZ3J1Yl9mcmVlIChp
Z25vcmVkX2ZlYXR1cmUtPmNhY2hlX3Bvb2wpOworICAgICAgZ3J1Yl9mcmVlIChpZ25vcmVkX2Zl
YXR1cmUpOwogICAgIH0KIH0KIApAQCAtMzI1LDcgKzMyNSw3IEBAIGdydWJfbHZtX2RldGVjdCAo
Z3J1Yl9kaXNrX3QgZGlzaywKIAogICBpZiAoISB2ZykKICAgICB7Ci0gICAgICBzdHJ1Y3QgY2Fj
aGVfbHYgKmNhY2hlX2x2cyA9IE5VTEw7CisgICAgICBzdHJ1Y3QgaWdub3JlZF9mZWF0dXJlX2x2
ICppZ25vcmVkX2ZlYXR1cmVfbHZzID0gTlVMTDsKIAogICAgICAgLyogRmlyc3QgdGltZSB3ZSBz
ZWUgdGhpcyB2b2x1bWUgZ3JvdXAuIFdlJ3ZlIHRvIGNyZWF0ZSB0aGUKIAkgd2hvbGUgdm9sdW1l
IGdyb3VwIHN0cnVjdHVyZS4gKi8KQEAgLTgxMCwxMDUgKzgxMCwxMDUgQEAgZ3J1Yl9sdm1fZGV0
ZWN0IChncnViX2Rpc2tfdCBkaXNrLAogCQkgIGVsc2UgaWYgKGdydWJfbWVtY21wIChwLCAiY2Fj
aGVcIiIsCiAJCQkJICAgc2l6ZW9mICgiY2FjaGVcIiIpIC0gMSkgPT0gMCkKIAkJICAgIHsKLQkJ
ICAgICAgc3RydWN0IGNhY2hlX2x2ICpjYWNoZSA9IE5VTEw7CisJCSAgICAgIHN0cnVjdCBpZ25v
cmVkX2ZlYXR1cmVfbHYgKmlnbm9yZWRfZmVhdHVyZSA9IE5VTEw7CiAKIAkJICAgICAgY2hhciAq
cDIsICpwMzsKIAkJICAgICAgZ3J1Yl9zaXplX3Qgc3o7CiAKLQkJICAgICAgY2FjaGUgPSBncnVi
X3phbGxvYyAoc2l6ZW9mICgqY2FjaGUpKTsKLQkJICAgICAgaWYgKCFjYWNoZSkKLQkJCWdvdG8g
Y2FjaGVfbHZfZmFpbDsKLQkJICAgICAgY2FjaGUtPmx2ID0gZ3J1Yl96YWxsb2MgKHNpemVvZiAo
KmNhY2hlLT5sdikpOwotCQkgICAgICBpZiAoIWNhY2hlLT5sdikKLQkJCWdvdG8gY2FjaGVfbHZf
ZmFpbDsKLQkJICAgICAgZ3J1Yl9tZW1jcHkgKGNhY2hlLT5sdiwgbHYsIHNpemVvZiAoKmNhY2hl
LT5sdikpOworCQkgICAgICBpZ25vcmVkX2ZlYXR1cmUgPSBncnViX3phbGxvYyAoc2l6ZW9mICgq
aWdub3JlZF9mZWF0dXJlKSk7CisJCSAgICAgIGlmICghaWdub3JlZF9mZWF0dXJlKQorCQkJZ290
byBpZ25vcmVkX2ZlYXR1cmVfbHZfZmFpbDsKKwkJICAgICAgaWdub3JlZF9mZWF0dXJlLT5sdiA9
IGdydWJfemFsbG9jIChzaXplb2YgKCppZ25vcmVkX2ZlYXR1cmUtPmx2KSk7CisJCSAgICAgIGlm
ICghaWdub3JlZF9mZWF0dXJlLT5sdikKKwkJCWdvdG8gaWdub3JlZF9mZWF0dXJlX2x2X2ZhaWw7
CisJCSAgICAgIGdydWJfbWVtY3B5IChpZ25vcmVkX2ZlYXR1cmUtPmx2LCBsdiwgc2l6ZW9mICgq
aWdub3JlZF9mZWF0dXJlLT5sdikpOwogCiAJCSAgICAgIGlmIChsdi0+ZnVsbG5hbWUpCiAJCQl7
Ci0JCQkgIGNhY2hlLT5sdi0+ZnVsbG5hbWUgPSBncnViX3N0cmR1cCAobHYtPmZ1bGxuYW1lKTsK
LQkJCSAgaWYgKCFjYWNoZS0+bHYtPmZ1bGxuYW1lKQotCQkJICAgIGdvdG8gY2FjaGVfbHZfZmFp
bDsKKwkJCSAgaWdub3JlZF9mZWF0dXJlLT5sdi0+ZnVsbG5hbWUgPSBncnViX3N0cmR1cCAobHYt
PmZ1bGxuYW1lKTsKKwkJCSAgaWYgKCFpZ25vcmVkX2ZlYXR1cmUtPmx2LT5mdWxsbmFtZSkKKwkJ
CSAgICBnb3RvIGlnbm9yZWRfZmVhdHVyZV9sdl9mYWlsOwogCQkJfQogCQkgICAgICBpZiAobHYt
PmlkbmFtZSkKIAkJCXsKLQkJCSAgY2FjaGUtPmx2LT5pZG5hbWUgPSBncnViX3N0cmR1cCAobHYt
PmlkbmFtZSk7Ci0JCQkgIGlmICghY2FjaGUtPmx2LT5pZG5hbWUpCi0JCQkgICAgZ290byBjYWNo
ZV9sdl9mYWlsOworCQkJICBpZ25vcmVkX2ZlYXR1cmUtPmx2LT5pZG5hbWUgPSBncnViX3N0cmR1
cCAobHYtPmlkbmFtZSk7CisJCQkgIGlmICghaWdub3JlZF9mZWF0dXJlLT5sdi0+aWRuYW1lKQor
CQkJICAgIGdvdG8gaWdub3JlZF9mZWF0dXJlX2x2X2ZhaWw7CiAJCQl9CiAJCSAgICAgIGlmIChs
di0+bmFtZSkKIAkJCXsKLQkJCSAgY2FjaGUtPmx2LT5uYW1lID0gZ3J1Yl9zdHJkdXAgKGx2LT5u
YW1lKTsKLQkJCSAgaWYgKCFjYWNoZS0+bHYtPm5hbWUpCi0JCQkgICAgZ290byBjYWNoZV9sdl9m
YWlsOworCQkJICBpZ25vcmVkX2ZlYXR1cmUtPmx2LT5uYW1lID0gZ3J1Yl9zdHJkdXAgKGx2LT5u
YW1lKTsKKwkJCSAgaWYgKCFpZ25vcmVkX2ZlYXR1cmUtPmx2LT5uYW1lKQorCQkJICAgIGdvdG8g
aWdub3JlZF9mZWF0dXJlX2x2X2ZhaWw7CiAJCQl9CiAKIAkJICAgICAgc2tpcF9sdiA9IDE7CiAK
IAkJICAgICAgcDIgPSBncnViX3N0cnN0ciAocCwgImNhY2hlX3Bvb2wgPSBcIiIpOwogCQkgICAg
ICBpZiAoIXAyKQotCQkJZ290byBjYWNoZV9sdl9mYWlsOworCQkJZ290byBpZ25vcmVkX2ZlYXR1
cmVfbHZfZmFpbDsKIAogCQkgICAgICBwMiA9IGdydWJfc3RyY2hyIChwMiwgJyInKTsKIAkJICAg
ICAgaWYgKCFwMikKLQkJCWdvdG8gY2FjaGVfbHZfZmFpbDsKKwkJCWdvdG8gaWdub3JlZF9mZWF0
dXJlX2x2X2ZhaWw7CiAKIAkJICAgICAgcDMgPSArK3AyOwogCQkgICAgICBpZiAocDMgPT0gbWRh
X2VuZCkKLQkJCWdvdG8gY2FjaGVfbHZfZmFpbDsKKwkJCWdvdG8gaWdub3JlZF9mZWF0dXJlX2x2
X2ZhaWw7CiAJCSAgICAgIHAzID0gZ3J1Yl9zdHJjaHIgKHAzLCAnIicpOwogCQkgICAgICBpZiAo
IXAzKQotCQkJZ290byBjYWNoZV9sdl9mYWlsOworCQkJZ290byBpZ25vcmVkX2ZlYXR1cmVfbHZf
ZmFpbDsKIAogCQkgICAgICBzeiA9IHAzIC0gcDI7CiAKLQkJICAgICAgY2FjaGUtPmNhY2hlX3Bv
b2wgPSBncnViX21hbGxvYyAoc3ogKyAxKTsKLQkJICAgICAgaWYgKCFjYWNoZS0+Y2FjaGVfcG9v
bCkKLQkJCWdvdG8gY2FjaGVfbHZfZmFpbDsKLQkJICAgICAgZ3J1Yl9tZW1jcHkgKGNhY2hlLT5j
YWNoZV9wb29sLCBwMiwgc3opOwotCQkgICAgICBjYWNoZS0+Y2FjaGVfcG9vbFtzel0gPSAnXDAn
OworCQkgICAgICBpZ25vcmVkX2ZlYXR1cmUtPmNhY2hlX3Bvb2wgPSBncnViX21hbGxvYyAoc3og
KyAxKTsKKwkJICAgICAgaWYgKCFpZ25vcmVkX2ZlYXR1cmUtPmNhY2hlX3Bvb2wpCisJCQlnb3Rv
IGlnbm9yZWRfZmVhdHVyZV9sdl9mYWlsOworCQkgICAgICBncnViX21lbWNweSAoaWdub3JlZF9m
ZWF0dXJlLT5jYWNoZV9wb29sLCBwMiwgc3opOworCQkgICAgICBpZ25vcmVkX2ZlYXR1cmUtPmNh
Y2hlX3Bvb2xbc3pdID0gJ1wwJzsKIAogCQkgICAgICBwMiA9IGdydWJfc3Ryc3RyIChwLCAib3Jp
Z2luID0gXCIiKTsKIAkJICAgICAgaWYgKCFwMikKLQkJCWdvdG8gY2FjaGVfbHZfZmFpbDsKKwkJ
CWdvdG8gaWdub3JlZF9mZWF0dXJlX2x2X2ZhaWw7CiAKIAkJICAgICAgcDIgPSBncnViX3N0cmNo
ciAocDIsICciJyk7CiAJCSAgICAgIGlmICghcDIpCi0JCQlnb3RvIGNhY2hlX2x2X2ZhaWw7CisJ
CQlnb3RvIGlnbm9yZWRfZmVhdHVyZV9sdl9mYWlsOwogCiAJCSAgICAgIHAzID0gKytwMjsKIAkJ
ICAgICAgaWYgKHAzID09IG1kYV9lbmQpCi0JCQlnb3RvIGNhY2hlX2x2X2ZhaWw7CisJCQlnb3Rv
IGlnbm9yZWRfZmVhdHVyZV9sdl9mYWlsOwogCQkgICAgICBwMyA9IGdydWJfc3RyY2hyIChwMywg
JyInKTsKIAkJICAgICAgaWYgKCFwMykKLQkJCWdvdG8gY2FjaGVfbHZfZmFpbDsKKwkJCWdvdG8g
aWdub3JlZF9mZWF0dXJlX2x2X2ZhaWw7CiAKIAkJICAgICAgc3ogPSBwMyAtIHAyOwogCi0JCSAg
ICAgIGNhY2hlLT5vcmlnaW4gPSBncnViX21hbGxvYyAoc3ogKyAxKTsKLQkJICAgICAgaWYgKCFj
YWNoZS0+b3JpZ2luKQotCQkJZ290byBjYWNoZV9sdl9mYWlsOwotCQkgICAgICBncnViX21lbWNw
eSAoY2FjaGUtPm9yaWdpbiwgcDIsIHN6KTsKLQkJICAgICAgY2FjaGUtPm9yaWdpbltzel0gPSAn
XDAnOworCQkgICAgICBpZ25vcmVkX2ZlYXR1cmUtPm9yaWdpbiA9IGdydWJfbWFsbG9jIChzeiAr
IDEpOworCQkgICAgICBpZiAoIWlnbm9yZWRfZmVhdHVyZS0+b3JpZ2luKQorCQkJZ290byBpZ25v
cmVkX2ZlYXR1cmVfbHZfZmFpbDsKKwkJICAgICAgZ3J1Yl9tZW1jcHkgKGlnbm9yZWRfZmVhdHVy
ZS0+b3JpZ2luLCBwMiwgc3opOworCQkgICAgICBpZ25vcmVkX2ZlYXR1cmUtPm9yaWdpbltzel0g
PSAnXDAnOwogCi0JCSAgICAgIGNhY2hlLT5uZXh0ID0gY2FjaGVfbHZzOwotCQkgICAgICBjYWNo
ZV9sdnMgPSBjYWNoZTsKKwkJICAgICAgaWdub3JlZF9mZWF0dXJlLT5uZXh0ID0gaWdub3JlZF9m
ZWF0dXJlX2x2czsKKwkJICAgICAgaWdub3JlZF9mZWF0dXJlX2x2cyA9IGlnbm9yZWRfZmVhdHVy
ZTsKIAkJICAgICAgYnJlYWs7CiAKLQkJICAgIGNhY2hlX2x2X2ZhaWw6Ci0JCSAgICAgIGlmIChj
YWNoZSkKKwkJICAgIGlnbm9yZWRfZmVhdHVyZV9sdl9mYWlsOgorCQkgICAgICBpZiAoaWdub3Jl
ZF9mZWF0dXJlKQogCQkJewotCQkJICBncnViX2ZyZWUgKGNhY2hlLT5vcmlnaW4pOwotCQkJICBn
cnViX2ZyZWUgKGNhY2hlLT5jYWNoZV9wb29sKTsKLQkJCSAgaWYgKGNhY2hlLT5sdikKKwkJCSAg
Z3J1Yl9mcmVlIChpZ25vcmVkX2ZlYXR1cmUtPm9yaWdpbik7CisJCQkgIGdydWJfZnJlZSAoaWdu
b3JlZF9mZWF0dXJlLT5jYWNoZV9wb29sKTsKKwkJCSAgaWYgKGlnbm9yZWRfZmVhdHVyZS0+bHYp
CiAJCQkgICAgewotCQkJICAgICAgZ3J1Yl9mcmVlIChjYWNoZS0+bHYtPmZ1bGxuYW1lKTsKLQkJ
CSAgICAgIGdydWJfZnJlZSAoY2FjaGUtPmx2LT5pZG5hbWUpOwotCQkJICAgICAgZ3J1Yl9mcmVl
IChjYWNoZS0+bHYtPm5hbWUpOworCQkJICAgICAgZ3J1Yl9mcmVlIChpZ25vcmVkX2ZlYXR1cmUt
Pmx2LT5mdWxsbmFtZSk7CisJCQkgICAgICBncnViX2ZyZWUgKGlnbm9yZWRfZmVhdHVyZS0+bHYt
PmlkbmFtZSk7CisJCQkgICAgICBncnViX2ZyZWUgKGlnbm9yZWRfZmVhdHVyZS0+bHYtPm5hbWUp
OwogCQkJICAgIH0KLQkJCSAgZ3J1Yl9mcmVlIChjYWNoZS0+bHYpOwotCQkJICBncnViX2ZyZWUg
KGNhY2hlKTsKKwkJCSAgZ3J1Yl9mcmVlIChpZ25vcmVkX2ZlYXR1cmUtPmx2KTsKKwkJCSAgZ3J1
Yl9mcmVlIChpZ25vcmVkX2ZlYXR1cmUpOwogCQkJfQotCQkgICAgICBncnViX2x2bV9mcmVlX2Nh
Y2hlX2x2cyAoY2FjaGVfbHZzKTsKKwkJICAgICAgZ3J1Yl9sdm1fZnJlZV9pZ25vcmVkX2ZlYXR1
cmVfbHZzIChpZ25vcmVkX2ZlYXR1cmVfbHZzKTsKIAkJICAgICAgZ290byBmYWlsNDsKIAkJICAg
IH0KIAkJICBlbHNlCkBAIC05OTMsNTYgKzk5Myw1NiBAQCBncnViX2x2bV9kZXRlY3QgKGdydWJf
ZGlza190IGRpc2ssCiAgICAgICB9CiAKICAgICAgIHsKLQlzdHJ1Y3QgY2FjaGVfbHYgKmNhY2hl
OworCXN0cnVjdCBpZ25vcmVkX2ZlYXR1cmVfbHYgKmlnbm9yZWRfZmVhdHVyZTsKIAotCWZvciAo
Y2FjaGUgPSBjYWNoZV9sdnM7IGNhY2hlOyBjYWNoZSA9IGNhY2hlLT5uZXh0KQorCWZvciAoaWdu
b3JlZF9mZWF0dXJlID0gaWdub3JlZF9mZWF0dXJlX2x2czsgaWdub3JlZF9mZWF0dXJlOyBpZ25v
cmVkX2ZlYXR1cmUgPSBpZ25vcmVkX2ZlYXR1cmUtPm5leHQpCiAJICB7CiAJICAgIHN0cnVjdCBn
cnViX2Rpc2tmaWx0ZXJfbHYgKmx2OwogCiAJICAgIGZvciAobHYgPSB2Zy0+bHZzOyBsdjsgbHYg
PSBsdi0+bmV4dCkKLQkgICAgICBpZiAoZ3J1Yl9zdHJjbXAgKGx2LT5uYW1lLCBjYWNoZS0+b3Jp
Z2luKSA9PSAwKQorCSAgICAgIGlmIChncnViX3N0cmNtcCAobHYtPm5hbWUsIGlnbm9yZWRfZmVh
dHVyZS0+b3JpZ2luKSA9PSAwKQogCQlicmVhazsKIAkgICAgaWYgKGx2KQogCSAgICAgIHsKLQkJ
Y2FjaGUtPmx2LT5zZWdtZW50cyA9IGdydWJfY2FsbG9jIChsdi0+c2VnbWVudF9jb3VudCwgc2l6
ZW9mICgqbHYtPnNlZ21lbnRzKSk7Ci0JCWlmICghY2FjaGUtPmx2LT5zZWdtZW50cykKKwkJaWdu
b3JlZF9mZWF0dXJlLT5sdi0+c2VnbWVudHMgPSBncnViX2NhbGxvYyAobHYtPnNlZ21lbnRfY291
bnQsIHNpemVvZiAoKmx2LT5zZWdtZW50cykpOworCQlpZiAoIWlnbm9yZWRfZmVhdHVyZS0+bHYt
PnNlZ21lbnRzKQogCQkgIHsKLQkJICAgIGdydWJfbHZtX2ZyZWVfY2FjaGVfbHZzIChjYWNoZV9s
dnMpOworCQkgICAgZ3J1Yl9sdm1fZnJlZV9pZ25vcmVkX2ZlYXR1cmVfbHZzIChpZ25vcmVkX2Zl
YXR1cmVfbHZzKTsKIAkJICAgIGdvdG8gZmFpbDQ7CiAJCSAgfQotCQlncnViX21lbWNweSAoY2Fj
aGUtPmx2LT5zZWdtZW50cywgbHYtPnNlZ21lbnRzLCBsdi0+c2VnbWVudF9jb3VudCAqIHNpemVv
ZiAoKmx2LT5zZWdtZW50cykpOworCQlncnViX21lbWNweSAoaWdub3JlZF9mZWF0dXJlLT5sdi0+
c2VnbWVudHMsIGx2LT5zZWdtZW50cywgbHYtPnNlZ21lbnRfY291bnQgKiBzaXplb2YgKCpsdi0+
c2VnbWVudHMpKTsKIAogCQlmb3IgKGkgPSAwOyBpIDwgbHYtPnNlZ21lbnRfY291bnQ7ICsraSkK
IAkJICB7CiAJCSAgICBzdHJ1Y3QgZ3J1Yl9kaXNrZmlsdGVyX25vZGUgKm5vZGVzID0gbHYtPnNl
Z21lbnRzW2ldLm5vZGVzOwogCQkgICAgZ3J1Yl9zaXplX3Qgbm9kZV9jb3VudCA9IGx2LT5zZWdt
ZW50c1tpXS5ub2RlX2NvdW50OwogCi0JCSAgICBjYWNoZS0+bHYtPnNlZ21lbnRzW2ldLm5vZGVz
ID0gZ3J1Yl9jYWxsb2MgKG5vZGVfY291bnQsIHNpemVvZiAoKm5vZGVzKSk7Ci0JCSAgICBpZiAo
IWNhY2hlLT5sdi0+c2VnbWVudHNbaV0ubm9kZXMpCisJCSAgICBpZ25vcmVkX2ZlYXR1cmUtPmx2
LT5zZWdtZW50c1tpXS5ub2RlcyA9IGdydWJfY2FsbG9jIChub2RlX2NvdW50LCBzaXplb2YgKCpu
b2RlcykpOworCQkgICAgaWYgKCFpZ25vcmVkX2ZlYXR1cmUtPmx2LT5zZWdtZW50c1tpXS5ub2Rl
cykKIAkJICAgICAgewogCQkJZm9yIChqID0gMDsgaiA8IGk7ICsraikKLQkJCSAgZ3J1Yl9mcmVl
IChjYWNoZS0+bHYtPnNlZ21lbnRzW2pdLm5vZGVzKTsKLQkJCWdydWJfZnJlZSAoY2FjaGUtPmx2
LT5zZWdtZW50cyk7Ci0JCQljYWNoZS0+bHYtPnNlZ21lbnRzID0gTlVMTDsKLQkJCWdydWJfbHZt
X2ZyZWVfY2FjaGVfbHZzIChjYWNoZV9sdnMpOworCQkJICBncnViX2ZyZWUgKGlnbm9yZWRfZmVh
dHVyZS0+bHYtPnNlZ21lbnRzW2pdLm5vZGVzKTsKKwkJCWdydWJfZnJlZSAoaWdub3JlZF9mZWF0
dXJlLT5sdi0+c2VnbWVudHMpOworCQkJaWdub3JlZF9mZWF0dXJlLT5sdi0+c2VnbWVudHMgPSBO
VUxMOworCQkJZ3J1Yl9sdm1fZnJlZV9pZ25vcmVkX2ZlYXR1cmVfbHZzIChpZ25vcmVkX2ZlYXR1
cmVfbHZzKTsKIAkJCWdvdG8gZmFpbDQ7CiAJCSAgICAgIH0KLQkJICAgIGdydWJfbWVtY3B5IChj
YWNoZS0+bHYtPnNlZ21lbnRzW2ldLm5vZGVzLCBub2Rlcywgbm9kZV9jb3VudCAqIHNpemVvZiAo
Km5vZGVzKSk7CisJCSAgICBncnViX21lbWNweSAoaWdub3JlZF9mZWF0dXJlLT5sdi0+c2VnbWVu
dHNbaV0ubm9kZXMsIG5vZGVzLCBub2RlX2NvdW50ICogc2l6ZW9mICgqbm9kZXMpKTsKIAkJICB9
CiAKLQkJaWYgKGNhY2hlLT5sdi0+c2VnbWVudHMpCisJCWlmIChpZ25vcmVkX2ZlYXR1cmUtPmx2
LT5zZWdtZW50cykKIAkJICB7Ci0JCSAgICBjYWNoZS0+bHYtPnNlZ21lbnRfY291bnQgPSBsdi0+
c2VnbWVudF9jb3VudDsKLQkJICAgIGNhY2hlLT5sdi0+dmcgPSB2ZzsKLQkJICAgIGNhY2hlLT5s
di0+bmV4dCA9IHZnLT5sdnM7Ci0JCSAgICB2Zy0+bHZzID0gY2FjaGUtPmx2OwotCQkgICAgY2Fj
aGUtPmx2ID0gTlVMTDsKKwkJICAgIGlnbm9yZWRfZmVhdHVyZS0+bHYtPnNlZ21lbnRfY291bnQg
PSBsdi0+c2VnbWVudF9jb3VudDsKKwkJICAgIGlnbm9yZWRfZmVhdHVyZS0+bHYtPnZnID0gdmc7
CisJCSAgICBpZ25vcmVkX2ZlYXR1cmUtPmx2LT5uZXh0ID0gdmctPmx2czsKKwkJICAgIHZnLT5s
dnMgPSBpZ25vcmVkX2ZlYXR1cmUtPmx2OworCQkgICAgaWdub3JlZF9mZWF0dXJlLT5sdiA9IE5V
TEw7CiAJCSAgfQogCSAgICAgIH0KIAkgIH0KICAgICAgIH0KIAotICAgICAgZ3J1Yl9sdm1fZnJl
ZV9jYWNoZV9sdnMgKGNhY2hlX2x2cyk7CisJICBncnViX2x2bV9mcmVlX2lnbm9yZWRfZmVhdHVy
ZV9sdnMgKGlnbm9yZWRfZmVhdHVyZV9sdnMpOwogICAgICAgaWYgKGdydWJfZGlza2ZpbHRlcl92
Z19yZWdpc3RlciAodmcpKQogCWdvdG8gZmFpbDQ7CiAgICAgfQotLSAKMi4zOS41Cgo=
--000000000000f6036a0626a75409
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--000000000000f6036a0626a75409--

