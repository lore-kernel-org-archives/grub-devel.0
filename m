Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 97078C52D7C
	for <grub-devel@archiver.kernel.org>; Wed, 14 Aug 2024 00:30:30 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1se1u1-0002x2-Vo; Tue, 13 Aug 2024 20:30:14 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <simonpatp@gmail.com>)
 id 1se1tz-0002wb-2F
 for grub-devel@gnu.org; Tue, 13 Aug 2024 20:30:11 -0400
Received: from mail-wr1-x42e.google.com ([2a00:1450:4864:20::42e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <simonpatp@gmail.com>)
 id 1se1tw-000060-Kh
 for grub-devel@gnu.org; Tue, 13 Aug 2024 20:30:10 -0400
Received: by mail-wr1-x42e.google.com with SMTP id
 ffacd0b85a97d-36fe10ec0d1so1436593f8f.0
 for <grub-devel@gnu.org>; Tue, 13 Aug 2024 17:30:08 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1723595406; x=1724200206; darn=gnu.org;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :from:to:cc:subject:date:message-id:reply-to;
 bh=GNX3ECRTKfiwlwAfOiW/g8IjtSLWIK2yruNDsF5UWao=;
 b=Pa70DYXi40+jGoWcSL8MvGouR3mGLoIjy8lugt6RL9SHevweZR2QtFq2exYHQI542x
 b7qhJlYm0UDYV1sqJ33HHM78MhkX9Y6m8a0G7F2SfW9UM7Ez6DaJlGTXQSxhqsJtC0xQ
 bsPrqvlxRnVbOYkTOcciAANNWqMYwApCTgmWdHhzW/nxtgP5TjkK9hxO39S01e4qgqxN
 fo4yD9VdX6Wo1hSaYzFOcID5u+LCN1Unqier4LmQFvFLinEgtz9rNzHglrSdyT6pfYz/
 vLJGrbbFPwxggNclqGGwtF9w4O333dnSBwweZK/Bj6LA+IDO6CzuKZ0z/J6LWiUW8NT9
 FWdQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1723595406; x=1724200206;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=GNX3ECRTKfiwlwAfOiW/g8IjtSLWIK2yruNDsF5UWao=;
 b=lEesB7ODFflODpMGq41hpahHiamvwUDmnFlB6Y46Ho29Xs1IiOmNN7SULVNDBKUS0t
 YWCMePiownrSND8rskq2t2gijwTDeCLGAgY85zWctHNigTejC29ngN/G3nrR/1kwrj9+
 cGnJ1GV1v1MQuoQJGb8qzWD5mejrOATlTT3zrDr+1ZLtpfOvT2YO2bgQe8Gb98Z01nLg
 IyTgWQMRKv7J4UWinFAJ+T3X2HtePOHKs5BsQoZvFpS344ELXn+CD0xPX1m1qUfYQ+eI
 QDtnzojcW9o00J3Nm8N2NGbTvSx/6kg2fuvRe2MOQ/grWfRihMExWJMk8WdASIWdNfqn
 JDxg==
X-Gm-Message-State: AOJu0YwIEJyVCWoi19XygvcRwyXoZVN5eI5LSZG5O/dwoAZnmzfq3eXm
 17Sd2pkaPZC5yByXq+BA3g1bFbbpI4qldbVknWYCeeND/9QjuvWHTXAaSAh7WaCuvOSBG7w8105
 YIfLEWyHD7LT1Sc8Vy3VOXE4wK4Qz/A==
X-Google-Smtp-Source: AGHT+IHbp7gHk5zrU8hXYRMXP1v77uH+fgHeycZPwKOgEsiSEzx+NIX2Aj3dAxh5LdL0UQWEmh7ti2ZBEjvkRC9UC7s=
X-Received: by 2002:a5d:456d:0:b0:368:3717:10aa with SMTP id
 ffacd0b85a97d-37177761400mr754709f8f.11.1723595406102; Tue, 13 Aug 2024
 17:30:06 -0700 (PDT)
MIME-Version: 1.0
References: <CAOCpoWdmAZfTEjwwFUHOwjoQGALc7Ju8yMgQ3Jab7ukTamPXkQ@mail.gmail.com>
In-Reply-To: <CAOCpoWdmAZfTEjwwFUHOwjoQGALc7Ju8yMgQ3Jab7ukTamPXkQ@mail.gmail.com>
From: Patrick Plenefisch <simonpatp@gmail.com>
Date: Tue, 13 Aug 2024 20:29:54 -0400
Message-ID: <CAOCpoWd8jM=KJ_pDpQcMxC_kp_LrenNVzMH66g4tYvUFqPNxFA@mail.gmail.com>
Subject: [PATCH 1/3] disk/lvm: Make cache_lv more generic as ignored_feature_lv
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary="000000000000eafa9f061f99d365"
Received-SPF: pass client-ip=2a00:1450:4864:20::42e;
 envelope-from=simonpatp@gmail.com; helo=mail-wr1-x42e.google.com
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

--000000000000eafa9f061f99d365
Content-Type: text/plain; charset="UTF-8"

This patch isn't necessary by itself, but when combined with the next
patch it enhances readability as ignored_features_lv is then used for
multiple types of extra LV's, not just cache LV's

Signed-off-by: Patrick Plenefisch <simonpatp@gmail.com>
---
 grub-core/disk/lvm.c | 261 +++++++++++++++++++++++--------------------
 1 file changed, 141 insertions(+), 120 deletions(-)

diff --git a/grub-core/disk/lvm.c b/grub-core/disk/lvm.c
index 794248540..3d226fad5 100644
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
@@ -807,108 +807,122 @@ grub_lvm_detect (grub_disk_t disk,
               seg->nodes[seg->node_count - 1].name = tmp;
             }
             }
+          /* Cache and integrity LVs have extra parts that
+           * we can ignore for our read-only access */
           else if (grub_memcmp (p, "cache\"",
-                   sizeof ("cache\"") - 1) == 0)
+                   sizeof ("cache\"") - 1) == 0
+                   || grub_memcmp (p, "cache+CACHE_USES_CACHEVOL\"",
+                   sizeof ("cache+CACHE_USES_CACHEVOL\"") - 1) == 0
+                   || grub_memcmp (p, "integrity\"",
+                   sizeof ("integrity\"") - 1) == 0)
             {
-              struct cache_lv *cache = NULL;
+              struct ignored_feature_lv *ignored_feature = NULL;

               char *p2, *p3;
               grub_size_t sz;
+#ifdef GRUB_UTIL
+              p2 = grub_strchr (p, '"');
+              if (p2)
+            *p2 = '\0';
+              grub_util_info ("Ignoring extra metadata type '%s' for
%s", p, lv->name);
+              if (p2)
+            *p2 ='"';
+#endif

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
@@ -917,7 +931,7 @@ grub_lvm_detect (grub_disk_t disk,
               char *p2;
               p2 = grub_strchr (p, '"');
               if (p2)
-            *p2 = 0;
+            *p2 = '\0';
               grub_util_info ("unknown LVM type %s", p);
               if (p2)
             *p2 ='"';
@@ -961,88 +975,95 @@ grub_lvm_detect (grub_disk_t disk,
         }
     }

-      /* Match lvs.  */
-      {
-    struct grub_diskfilter_lv *lv1;
-    struct grub_diskfilter_lv *lv2;
-    for (lv1 = vg->lvs; lv1; lv1 = lv1->next)
-      for (i = 0; i < lv1->segment_count; i++)
-        for (j = 0; j < lv1->segments[i].node_count; j++)
-          {
-        if (vg->pvs)
-          for (pv = vg->pvs; pv; pv = pv->next)
-            {
-              if (! grub_strcmp (pv->name,
-                     lv1->segments[i].nodes[j].name))
-            {
-              lv1->segments[i].nodes[j].pv = pv;
-              break;
-            }
-            }
-        if (lv1->segments[i].nodes[j].pv == NULL)
-          for (lv2 = vg->lvs; lv2; lv2 = lv2->next)
-            {
-              if (lv1 == lv2)
-                continue;
-              if (grub_strcmp (lv2->name,
-                       lv1->segments[i].nodes[j].name) == 0)
-            lv1->segments[i].nodes[j].lv = lv2;
-            }
-          }
-
-      }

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
+          else
+          {
+
+#ifdef GRUB_UTIL
+              grub_util_info ("Couldn't find LVM part of ignored
feature on %s", ignored_feature->origin);
+#endif
+          }
       }
       }

-      grub_lvm_free_cache_lvs (cache_lvs);
+      /* Match lvs. Must be done after cache and integrity are found  */
+      {
+    struct grub_diskfilter_lv *lv1;
+    struct grub_diskfilter_lv *lv2;
+    for (lv1 = vg->lvs; lv1; lv1 = lv1->next)
+      for (i = 0; i < lv1->segment_count; i++)
+        for (j = 0; j < lv1->segments[i].node_count; j++)
+          {
+        if (vg->pvs)
+          for (pv = vg->pvs; pv; pv = pv->next)
+            {
+              if (! grub_strcmp (pv->name,
+                     lv1->segments[i].nodes[j].name))
+            {
+              lv1->segments[i].nodes[j].pv = pv;
+              break;
+            }
+            }
+        if (lv1->segments[i].nodes[j].pv == NULL)
+          for (lv2 = vg->lvs; lv2; lv2 = lv2->next)
+            {
+              if (lv1 == lv2)
+                continue;
+              if (grub_strcmp (lv2->name,
+                       lv1->segments[i].nodes[j].name) == 0)
+            lv1->segments[i].nodes[j].lv = lv2;
+            }
+          }
+      }
+
+      grub_lvm_free_ignored_feature_lvs (ignored_feature_lvs);
       if (grub_diskfilter_vg_register (vg))
     goto fail4;
     }
-- 
2.39.2

--000000000000eafa9f061f99d365
Content-Type: application/x-patch; 
	name="0001-disk-lvm-Make-cache_lv-more-generic-as-ignored_featu.patch"
Content-Disposition: attachment; 
	filename="0001-disk-lvm-Make-cache_lv-more-generic-as-ignored_featu.patch"
Content-Transfer-Encoding: base64
Content-ID: <f_lzt465zt0>
X-Attachment-Id: f_lzt465zt0

RnJvbSA0YTM0YmRiYWM5MjExZDZjMDFlMTkwYjgwNjY0ZTkyZTE4M2VmNjk3IE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBQYXRyaWNrIFBsZW5lZmlzY2ggPHNpbW9ucGF0cEBnbWFpbC5j
b20+CkRhdGU6IFR1ZSwgMTMgQXVnIDIwMjQgMjA6MTQ6MTggLTA0MDAKU3ViamVjdDogW1BBVENI
IDEvM10gZGlzay9sdm06IE1ha2UgY2FjaGVfbHYgbW9yZSBnZW5lcmljIGFzCiBpZ25vcmVkX2Zl
YXR1cmVfbHYKClRoaXMgcGF0Y2ggaXNuJ3QgbmVjZXNzYXJ5IGJ5IGl0c2VsZiwgYnV0IHdoZW4g
Y29tYmluZWQgd2l0aCB0aGUgbmV4dCBwYXRjaCBpdCBlbmhhbmNlcyByZWFkYWJpbGl0eSBhcyBp
Z25vcmVkX2ZlYXR1cmVzX2x2IGlzIHRoZW4gdXNlZCBmb3IgbXVsdGlwbGUgdHlwZXMgb2YgZXh0
cmEgTFYncywgbm90IGp1c3QgY2FjaGUgTFYncwoKU2lnbmVkLW9mZi1ieTogUGF0cmljayBQbGVu
ZWZpc2NoIDxzaW1vbnBhdHBAZ21haWwuY29tPgotLS0KIGdydWItY29yZS9kaXNrL2x2bS5jIHwg
MjYxICsrKysrKysrKysrKysrKysrKysrKysrLS0tLS0tLS0tLS0tLS0tLS0tLS0KIDEgZmlsZSBj
aGFuZ2VkLCAxNDEgaW5zZXJ0aW9ucygrKSwgMTIwIGRlbGV0aW9ucygtKQoKZGlmZiAtLWdpdCBh
L2dydWItY29yZS9kaXNrL2x2bS5jIGIvZ3J1Yi1jb3JlL2Rpc2svbHZtLmMKaW5kZXggNzk0MjQ4
NTQwLi4zZDIyNmZhZDUgMTAwNjQ0Ci0tLSBhL2dydWItY29yZS9kaXNrL2x2bS5jCisrKyBiL2dy
dWItY29yZS9kaXNrL2x2bS5jCkBAIC0zNCwxMiArMzQsMTIgQEAKIAogR1JVQl9NT0RfTElDRU5T
RSAoIkdQTHYzKyIpOwogCi1zdHJ1Y3QgY2FjaGVfbHYKK3N0cnVjdCBpZ25vcmVkX2ZlYXR1cmVf
bHYKIHsKICAgc3RydWN0IGdydWJfZGlza2ZpbHRlcl9sdiAqbHY7CiAgIGNoYXIgKmNhY2hlX3Bv
b2w7CiAgIGNoYXIgKm9yaWdpbjsKLSAgc3RydWN0IGNhY2hlX2x2ICpuZXh0OworICBzdHJ1Y3Qg
aWdub3JlZF9mZWF0dXJlX2x2ICpuZXh0OwogfTsKIAogDApAQCAtMTA1LDMwICsxMDUsMzAgQEAg
Z3J1Yl9sdm1fY2hlY2tfZmxhZyAoY29uc3QgY2hhciAqcCwgY29uc3QgY2hhciAqc3RyLCBjb25z
dCBjaGFyICpmbGFnKQogfQogCiBzdGF0aWMgdm9pZAotZ3J1Yl9sdm1fZnJlZV9jYWNoZV9sdnMg
KHN0cnVjdCBjYWNoZV9sdiAqY2FjaGVfbHZzKQorZ3J1Yl9sdm1fZnJlZV9pZ25vcmVkX2ZlYXR1
cmVfbHZzIChzdHJ1Y3QgaWdub3JlZF9mZWF0dXJlX2x2ICppZ25vcmVkX2ZlYXR1cmVfbHZzKQog
ewotICBzdHJ1Y3QgY2FjaGVfbHYgKmNhY2hlOworICBzdHJ1Y3QgaWdub3JlZF9mZWF0dXJlX2x2
ICppZ25vcmVkX2ZlYXR1cmU7CiAKLSAgd2hpbGUgKChjYWNoZSA9IGNhY2hlX2x2cykpCisgIHdo
aWxlICgoaWdub3JlZF9mZWF0dXJlID0gaWdub3JlZF9mZWF0dXJlX2x2cykpCiAgICAgewotICAg
ICAgY2FjaGVfbHZzID0gY2FjaGVfbHZzLT5uZXh0OworICAgICAgaWdub3JlZF9mZWF0dXJlX2x2
cyA9IGlnbm9yZWRfZmVhdHVyZV9sdnMtPm5leHQ7CiAKLSAgICAgIGlmIChjYWNoZS0+bHYpCisg
ICAgICBpZiAoaWdub3JlZF9mZWF0dXJlLT5sdikKIAl7CiAJICB1bnNpZ25lZCBpbnQgaTsKIAot
CSAgZm9yIChpID0gMDsgaSA8IGNhY2hlLT5sdi0+c2VnbWVudF9jb3VudDsgKytpKQotCSAgICBp
ZiAoY2FjaGUtPmx2LT5zZWdtZW50cykKLQkgICAgICBncnViX2ZyZWUgKGNhY2hlLT5sdi0+c2Vn
bWVudHNbaV0ubm9kZXMpOwotCSAgZ3J1Yl9mcmVlIChjYWNoZS0+bHYtPnNlZ21lbnRzKTsKLQkg
IGdydWJfZnJlZSAoY2FjaGUtPmx2LT5mdWxsbmFtZSk7Ci0JICBncnViX2ZyZWUgKGNhY2hlLT5s
di0+aWRuYW1lKTsKLQkgIGdydWJfZnJlZSAoY2FjaGUtPmx2LT5uYW1lKTsKKwkgIGZvciAoaSA9
IDA7IGkgPCBpZ25vcmVkX2ZlYXR1cmUtPmx2LT5zZWdtZW50X2NvdW50OyArK2kpCisJICAgIGlm
IChpZ25vcmVkX2ZlYXR1cmUtPmx2LT5zZWdtZW50cykKKwkgICAgICBncnViX2ZyZWUgKGlnbm9y
ZWRfZmVhdHVyZS0+bHYtPnNlZ21lbnRzW2ldLm5vZGVzKTsKKwkgIGdydWJfZnJlZSAoaWdub3Jl
ZF9mZWF0dXJlLT5sdi0+c2VnbWVudHMpOworCSAgZ3J1Yl9mcmVlIChpZ25vcmVkX2ZlYXR1cmUt
Pmx2LT5mdWxsbmFtZSk7CisJICBncnViX2ZyZWUgKGlnbm9yZWRfZmVhdHVyZS0+bHYtPmlkbmFt
ZSk7CisJICBncnViX2ZyZWUgKGlnbm9yZWRfZmVhdHVyZS0+bHYtPm5hbWUpOwogCX0KLSAgICAg
IGdydWJfZnJlZSAoY2FjaGUtPmx2KTsKLSAgICAgIGdydWJfZnJlZSAoY2FjaGUtPm9yaWdpbik7
Ci0gICAgICBncnViX2ZyZWUgKGNhY2hlLT5jYWNoZV9wb29sKTsKLSAgICAgIGdydWJfZnJlZSAo
Y2FjaGUpOworICAgICAgZ3J1Yl9mcmVlIChpZ25vcmVkX2ZlYXR1cmUtPmx2KTsKKyAgICAgIGdy
dWJfZnJlZSAoaWdub3JlZF9mZWF0dXJlLT5vcmlnaW4pOworICAgICAgZ3J1Yl9mcmVlIChpZ25v
cmVkX2ZlYXR1cmUtPmNhY2hlX3Bvb2wpOworICAgICAgZ3J1Yl9mcmVlIChpZ25vcmVkX2ZlYXR1
cmUpOwogICAgIH0KIH0KIApAQCAtMzI1LDcgKzMyNSw3IEBAIGdydWJfbHZtX2RldGVjdCAoZ3J1
Yl9kaXNrX3QgZGlzaywKIAogICBpZiAoISB2ZykKICAgICB7Ci0gICAgICBzdHJ1Y3QgY2FjaGVf
bHYgKmNhY2hlX2x2cyA9IE5VTEw7CisgICAgICBzdHJ1Y3QgaWdub3JlZF9mZWF0dXJlX2x2ICpp
Z25vcmVkX2ZlYXR1cmVfbHZzID0gTlVMTDsKIAogICAgICAgLyogRmlyc3QgdGltZSB3ZSBzZWUg
dGhpcyB2b2x1bWUgZ3JvdXAuIFdlJ3ZlIHRvIGNyZWF0ZSB0aGUKIAkgd2hvbGUgdm9sdW1lIGdy
b3VwIHN0cnVjdHVyZS4gKi8KQEAgLTgwNywxMDggKzgwNywxMjIgQEAgZ3J1Yl9sdm1fZGV0ZWN0
IChncnViX2Rpc2tfdCBkaXNrLAogCQkJICBzZWctPm5vZGVzW3NlZy0+bm9kZV9jb3VudCAtIDFd
Lm5hbWUgPSB0bXA7CiAJCQl9CiAJCSAgICB9CisJCSAgLyogQ2FjaGUgYW5kIGludGVncml0eSBM
VnMgaGF2ZSBleHRyYSBwYXJ0cyB0aGF0CisJCSAgICogd2UgY2FuIGlnbm9yZSBmb3Igb3VyIHJl
YWQtb25seSBhY2Nlc3MgKi8KIAkJICBlbHNlIGlmIChncnViX21lbWNtcCAocCwgImNhY2hlXCIi
LAotCQkJCSAgIHNpemVvZiAoImNhY2hlXCIiKSAtIDEpID09IDApCisJCQkJICAgc2l6ZW9mICgi
Y2FjaGVcIiIpIC0gMSkgPT0gMAorCQkJCSAgIHx8IGdydWJfbWVtY21wIChwLCAiY2FjaGUrQ0FD
SEVfVVNFU19DQUNIRVZPTFwiIiwKKwkJCQkgICBzaXplb2YgKCJjYWNoZStDQUNIRV9VU0VTX0NB
Q0hFVk9MXCIiKSAtIDEpID09IDAKKwkJCQkgICB8fCBncnViX21lbWNtcCAocCwgImludGVncml0
eVwiIiwKKwkJCQkgICBzaXplb2YgKCJpbnRlZ3JpdHlcIiIpIC0gMSkgPT0gMCkKIAkJICAgIHsK
LQkJICAgICAgc3RydWN0IGNhY2hlX2x2ICpjYWNoZSA9IE5VTEw7CisJCSAgICAgIHN0cnVjdCBp
Z25vcmVkX2ZlYXR1cmVfbHYgKmlnbm9yZWRfZmVhdHVyZSA9IE5VTEw7CiAKIAkJICAgICAgY2hh
ciAqcDIsICpwMzsKIAkJICAgICAgZ3J1Yl9zaXplX3Qgc3o7CisjaWZkZWYgR1JVQl9VVElMCisJ
CSAgICAgIHAyID0gZ3J1Yl9zdHJjaHIgKHAsICciJyk7CisJCSAgICAgIGlmIChwMikKKwkJCSpw
MiA9ICdcMCc7CisJCSAgICAgIGdydWJfdXRpbF9pbmZvICgiSWdub3JpbmcgZXh0cmEgbWV0YWRh
dGEgdHlwZSAnJXMnIGZvciAlcyIsIHAsIGx2LT5uYW1lKTsKKwkJICAgICAgaWYgKHAyKQorCQkJ
KnAyID0nIic7CisjZW5kaWYKIAotCQkgICAgICBjYWNoZSA9IGdydWJfemFsbG9jIChzaXplb2Yg
KCpjYWNoZSkpOwotCQkgICAgICBpZiAoIWNhY2hlKQotCQkJZ290byBjYWNoZV9sdl9mYWlsOwot
CQkgICAgICBjYWNoZS0+bHYgPSBncnViX3phbGxvYyAoc2l6ZW9mICgqY2FjaGUtPmx2KSk7Ci0J
CSAgICAgIGlmICghY2FjaGUtPmx2KQotCQkJZ290byBjYWNoZV9sdl9mYWlsOwotCQkgICAgICBn
cnViX21lbWNweSAoY2FjaGUtPmx2LCBsdiwgc2l6ZW9mICgqY2FjaGUtPmx2KSk7CisJCSAgICAg
IGlnbm9yZWRfZmVhdHVyZSA9IGdydWJfemFsbG9jIChzaXplb2YgKCppZ25vcmVkX2ZlYXR1cmUp
KTsKKwkJICAgICAgaWYgKCFpZ25vcmVkX2ZlYXR1cmUpCisJCQlnb3RvIGlnbm9yZWRfZmVhdHVy
ZV9sdl9mYWlsOworCQkgICAgICBpZ25vcmVkX2ZlYXR1cmUtPmx2ID0gZ3J1Yl96YWxsb2MgKHNp
emVvZiAoKmlnbm9yZWRfZmVhdHVyZS0+bHYpKTsKKwkJICAgICAgaWYgKCFpZ25vcmVkX2ZlYXR1
cmUtPmx2KQorCQkJZ290byBpZ25vcmVkX2ZlYXR1cmVfbHZfZmFpbDsKKwkJICAgICAgZ3J1Yl9t
ZW1jcHkgKGlnbm9yZWRfZmVhdHVyZS0+bHYsIGx2LCBzaXplb2YgKCppZ25vcmVkX2ZlYXR1cmUt
Pmx2KSk7CiAKIAkJICAgICAgaWYgKGx2LT5mdWxsbmFtZSkKIAkJCXsKLQkJCSAgY2FjaGUtPmx2
LT5mdWxsbmFtZSA9IGdydWJfc3RyZHVwIChsdi0+ZnVsbG5hbWUpOwotCQkJICBpZiAoIWNhY2hl
LT5sdi0+ZnVsbG5hbWUpCi0JCQkgICAgZ290byBjYWNoZV9sdl9mYWlsOworCQkJICBpZ25vcmVk
X2ZlYXR1cmUtPmx2LT5mdWxsbmFtZSA9IGdydWJfc3RyZHVwIChsdi0+ZnVsbG5hbWUpOworCQkJ
ICBpZiAoIWlnbm9yZWRfZmVhdHVyZS0+bHYtPmZ1bGxuYW1lKQorCQkJICAgIGdvdG8gaWdub3Jl
ZF9mZWF0dXJlX2x2X2ZhaWw7CiAJCQl9CiAJCSAgICAgIGlmIChsdi0+aWRuYW1lKQogCQkJewot
CQkJICBjYWNoZS0+bHYtPmlkbmFtZSA9IGdydWJfc3RyZHVwIChsdi0+aWRuYW1lKTsKLQkJCSAg
aWYgKCFjYWNoZS0+bHYtPmlkbmFtZSkKLQkJCSAgICBnb3RvIGNhY2hlX2x2X2ZhaWw7CisJCQkg
IGlnbm9yZWRfZmVhdHVyZS0+bHYtPmlkbmFtZSA9IGdydWJfc3RyZHVwIChsdi0+aWRuYW1lKTsK
KwkJCSAgaWYgKCFpZ25vcmVkX2ZlYXR1cmUtPmx2LT5pZG5hbWUpCisJCQkgICAgZ290byBpZ25v
cmVkX2ZlYXR1cmVfbHZfZmFpbDsKIAkJCX0KIAkJICAgICAgaWYgKGx2LT5uYW1lKQogCQkJewot
CQkJICBjYWNoZS0+bHYtPm5hbWUgPSBncnViX3N0cmR1cCAobHYtPm5hbWUpOwotCQkJICBpZiAo
IWNhY2hlLT5sdi0+bmFtZSkKLQkJCSAgICBnb3RvIGNhY2hlX2x2X2ZhaWw7CisJCQkgIGlnbm9y
ZWRfZmVhdHVyZS0+bHYtPm5hbWUgPSBncnViX3N0cmR1cCAobHYtPm5hbWUpOworCQkJICBpZiAo
IWlnbm9yZWRfZmVhdHVyZS0+bHYtPm5hbWUpCisJCQkgICAgZ290byBpZ25vcmVkX2ZlYXR1cmVf
bHZfZmFpbDsKIAkJCX0KIAogCQkgICAgICBza2lwX2x2ID0gMTsKIAogCQkgICAgICBwMiA9IGdy
dWJfc3Ryc3RyIChwLCAiY2FjaGVfcG9vbCA9IFwiIik7CiAJCSAgICAgIGlmICghcDIpCi0JCQln
b3RvIGNhY2hlX2x2X2ZhaWw7CisJCQlnb3RvIGlnbm9yZWRfZmVhdHVyZV9sdl9mYWlsOwogCiAJ
CSAgICAgIHAyID0gZ3J1Yl9zdHJjaHIgKHAyLCAnIicpOwogCQkgICAgICBpZiAoIXAyKQotCQkJ
Z290byBjYWNoZV9sdl9mYWlsOworCQkJZ290byBpZ25vcmVkX2ZlYXR1cmVfbHZfZmFpbDsKIAog
CQkgICAgICBwMyA9ICsrcDI7CiAJCSAgICAgIGlmIChwMyA9PSBtZGFfZW5kKQotCQkJZ290byBj
YWNoZV9sdl9mYWlsOworCQkJZ290byBpZ25vcmVkX2ZlYXR1cmVfbHZfZmFpbDsKIAkJICAgICAg
cDMgPSBncnViX3N0cmNociAocDMsICciJyk7CiAJCSAgICAgIGlmICghcDMpCi0JCQlnb3RvIGNh
Y2hlX2x2X2ZhaWw7CisJCQlnb3RvIGlnbm9yZWRfZmVhdHVyZV9sdl9mYWlsOwogCiAJCSAgICAg
IHN6ID0gcDMgLSBwMjsKIAotCQkgICAgICBjYWNoZS0+Y2FjaGVfcG9vbCA9IGdydWJfbWFsbG9j
IChzeiArIDEpOwotCQkgICAgICBpZiAoIWNhY2hlLT5jYWNoZV9wb29sKQotCQkJZ290byBjYWNo
ZV9sdl9mYWlsOwotCQkgICAgICBncnViX21lbWNweSAoY2FjaGUtPmNhY2hlX3Bvb2wsIHAyLCBz
eik7Ci0JCSAgICAgIGNhY2hlLT5jYWNoZV9wb29sW3N6XSA9ICdcMCc7CisJCSAgICAgIGlnbm9y
ZWRfZmVhdHVyZS0+Y2FjaGVfcG9vbCA9IGdydWJfbWFsbG9jIChzeiArIDEpOworCQkgICAgICBp
ZiAoIWlnbm9yZWRfZmVhdHVyZS0+Y2FjaGVfcG9vbCkKKwkJCWdvdG8gaWdub3JlZF9mZWF0dXJl
X2x2X2ZhaWw7CisJCSAgICAgIGdydWJfbWVtY3B5IChpZ25vcmVkX2ZlYXR1cmUtPmNhY2hlX3Bv
b2wsIHAyLCBzeik7CisJCSAgICAgIGlnbm9yZWRfZmVhdHVyZS0+Y2FjaGVfcG9vbFtzel0gPSAn
XDAnOwogCiAJCSAgICAgIHAyID0gZ3J1Yl9zdHJzdHIgKHAsICJvcmlnaW4gPSBcIiIpOwogCQkg
ICAgICBpZiAoIXAyKQotCQkJZ290byBjYWNoZV9sdl9mYWlsOworCQkJZ290byBpZ25vcmVkX2Zl
YXR1cmVfbHZfZmFpbDsKIAogCQkgICAgICBwMiA9IGdydWJfc3RyY2hyIChwMiwgJyInKTsKIAkJ
ICAgICAgaWYgKCFwMikKLQkJCWdvdG8gY2FjaGVfbHZfZmFpbDsKKwkJCWdvdG8gaWdub3JlZF9m
ZWF0dXJlX2x2X2ZhaWw7CiAKIAkJICAgICAgcDMgPSArK3AyOwogCQkgICAgICBpZiAocDMgPT0g
bWRhX2VuZCkKLQkJCWdvdG8gY2FjaGVfbHZfZmFpbDsKKwkJCWdvdG8gaWdub3JlZF9mZWF0dXJl
X2x2X2ZhaWw7CiAJCSAgICAgIHAzID0gZ3J1Yl9zdHJjaHIgKHAzLCAnIicpOwogCQkgICAgICBp
ZiAoIXAzKQotCQkJZ290byBjYWNoZV9sdl9mYWlsOworCQkJZ290byBpZ25vcmVkX2ZlYXR1cmVf
bHZfZmFpbDsKIAogCQkgICAgICBzeiA9IHAzIC0gcDI7CiAKLQkJICAgICAgY2FjaGUtPm9yaWdp
biA9IGdydWJfbWFsbG9jIChzeiArIDEpOwotCQkgICAgICBpZiAoIWNhY2hlLT5vcmlnaW4pCi0J
CQlnb3RvIGNhY2hlX2x2X2ZhaWw7Ci0JCSAgICAgIGdydWJfbWVtY3B5IChjYWNoZS0+b3JpZ2lu
LCBwMiwgc3opOwotCQkgICAgICBjYWNoZS0+b3JpZ2luW3N6XSA9ICdcMCc7CisJCSAgICAgIGln
bm9yZWRfZmVhdHVyZS0+b3JpZ2luID0gZ3J1Yl9tYWxsb2MgKHN6ICsgMSk7CisJCSAgICAgIGlm
ICghaWdub3JlZF9mZWF0dXJlLT5vcmlnaW4pCisJCQlnb3RvIGlnbm9yZWRfZmVhdHVyZV9sdl9m
YWlsOworCQkgICAgICBncnViX21lbWNweSAoaWdub3JlZF9mZWF0dXJlLT5vcmlnaW4sIHAyLCBz
eik7CisJCSAgICAgIGlnbm9yZWRfZmVhdHVyZS0+b3JpZ2luW3N6XSA9ICdcMCc7CiAKLQkJICAg
ICAgY2FjaGUtPm5leHQgPSBjYWNoZV9sdnM7Ci0JCSAgICAgIGNhY2hlX2x2cyA9IGNhY2hlOwor
CQkgICAgICBpZ25vcmVkX2ZlYXR1cmUtPm5leHQgPSBpZ25vcmVkX2ZlYXR1cmVfbHZzOworCQkg
ICAgICBpZ25vcmVkX2ZlYXR1cmVfbHZzID0gaWdub3JlZF9mZWF0dXJlOwogCQkgICAgICBicmVh
azsKIAotCQkgICAgY2FjaGVfbHZfZmFpbDoKLQkJICAgICAgaWYgKGNhY2hlKQorCQkgICAgaWdu
b3JlZF9mZWF0dXJlX2x2X2ZhaWw6CisJCSAgICAgIGlmIChpZ25vcmVkX2ZlYXR1cmUpCiAJCQl7
Ci0JCQkgIGdydWJfZnJlZSAoY2FjaGUtPm9yaWdpbik7Ci0JCQkgIGdydWJfZnJlZSAoY2FjaGUt
PmNhY2hlX3Bvb2wpOwotCQkJICBpZiAoY2FjaGUtPmx2KQorCQkJICBncnViX2ZyZWUgKGlnbm9y
ZWRfZmVhdHVyZS0+b3JpZ2luKTsKKwkJCSAgZ3J1Yl9mcmVlIChpZ25vcmVkX2ZlYXR1cmUtPmNh
Y2hlX3Bvb2wpOworCQkJICBpZiAoaWdub3JlZF9mZWF0dXJlLT5sdikKIAkJCSAgICB7Ci0JCQkg
ICAgICBncnViX2ZyZWUgKGNhY2hlLT5sdi0+ZnVsbG5hbWUpOwotCQkJICAgICAgZ3J1Yl9mcmVl
IChjYWNoZS0+bHYtPmlkbmFtZSk7Ci0JCQkgICAgICBncnViX2ZyZWUgKGNhY2hlLT5sdi0+bmFt
ZSk7CisJCQkgICAgICBncnViX2ZyZWUgKGlnbm9yZWRfZmVhdHVyZS0+bHYtPmZ1bGxuYW1lKTsK
KwkJCSAgICAgIGdydWJfZnJlZSAoaWdub3JlZF9mZWF0dXJlLT5sdi0+aWRuYW1lKTsKKwkJCSAg
ICAgIGdydWJfZnJlZSAoaWdub3JlZF9mZWF0dXJlLT5sdi0+bmFtZSk7CiAJCQkgICAgfQotCQkJ
ICBncnViX2ZyZWUgKGNhY2hlLT5sdik7Ci0JCQkgIGdydWJfZnJlZSAoY2FjaGUpOworCQkJICBn
cnViX2ZyZWUgKGlnbm9yZWRfZmVhdHVyZS0+bHYpOworCQkJICBncnViX2ZyZWUgKGlnbm9yZWRf
ZmVhdHVyZSk7CiAJCQl9Ci0JCSAgICAgIGdydWJfbHZtX2ZyZWVfY2FjaGVfbHZzIChjYWNoZV9s
dnMpOworCQkgICAgICBncnViX2x2bV9mcmVlX2lnbm9yZWRfZmVhdHVyZV9sdnMgKGlnbm9yZWRf
ZmVhdHVyZV9sdnMpOwogCQkgICAgICBnb3RvIGZhaWw0OwogCQkgICAgfQogCQkgIGVsc2UKQEAg
LTkxNyw3ICs5MzEsNyBAQCBncnViX2x2bV9kZXRlY3QgKGdydWJfZGlza190IGRpc2ssCiAJCSAg
ICAgIGNoYXIgKnAyOwogCQkgICAgICBwMiA9IGdydWJfc3RyY2hyIChwLCAnIicpOwogCQkgICAg
ICBpZiAocDIpCi0JCQkqcDIgPSAwOworCQkJKnAyID0gJ1wwJzsKIAkJICAgICAgZ3J1Yl91dGls
X2luZm8gKCJ1bmtub3duIExWTSB0eXBlICVzIiwgcCk7CiAJCSAgICAgIGlmIChwMikKIAkJCSpw
MiA9JyInOwpAQCAtOTYxLDg4ICs5NzUsOTUgQEAgZ3J1Yl9sdm1fZGV0ZWN0IChncnViX2Rpc2tf
dCBkaXNrLAogCSAgICB9CiAJfQogCi0gICAgICAvKiBNYXRjaCBsdnMuICAqLwotICAgICAgewot
CXN0cnVjdCBncnViX2Rpc2tmaWx0ZXJfbHYgKmx2MTsKLQlzdHJ1Y3QgZ3J1Yl9kaXNrZmlsdGVy
X2x2ICpsdjI7Ci0JZm9yIChsdjEgPSB2Zy0+bHZzOyBsdjE7IGx2MSA9IGx2MS0+bmV4dCkKLQkg
IGZvciAoaSA9IDA7IGkgPCBsdjEtPnNlZ21lbnRfY291bnQ7IGkrKykKLQkgICAgZm9yIChqID0g
MDsgaiA8IGx2MS0+c2VnbWVudHNbaV0ubm9kZV9jb3VudDsgaisrKQotCSAgICAgIHsKLQkJaWYg
KHZnLT5wdnMpCi0JCSAgZm9yIChwdiA9IHZnLT5wdnM7IHB2OyBwdiA9IHB2LT5uZXh0KQotCQkg
ICAgewotCQkgICAgICBpZiAoISBncnViX3N0cmNtcCAocHYtPm5hbWUsCi0JCQkJCSBsdjEtPnNl
Z21lbnRzW2ldLm5vZGVzW2pdLm5hbWUpKQotCQkJewotCQkJICBsdjEtPnNlZ21lbnRzW2ldLm5v
ZGVzW2pdLnB2ID0gcHY7Ci0JCQkgIGJyZWFrOwotCQkJfQotCQkgICAgfQotCQlpZiAobHYxLT5z
ZWdtZW50c1tpXS5ub2Rlc1tqXS5wdiA9PSBOVUxMKQotCQkgIGZvciAobHYyID0gdmctPmx2czsg
bHYyOyBsdjIgPSBsdjItPm5leHQpCi0JCSAgICB7Ci0JCSAgICAgIGlmIChsdjEgPT0gbHYyKQot
CQkgICAgICAgIGNvbnRpbnVlOwotCQkgICAgICBpZiAoZ3J1Yl9zdHJjbXAgKGx2Mi0+bmFtZSwK
LQkJCQkgICAgICAgbHYxLT5zZWdtZW50c1tpXS5ub2Rlc1tqXS5uYW1lKSA9PSAwKQotCQkJbHYx
LT5zZWdtZW50c1tpXS5ub2Rlc1tqXS5sdiA9IGx2MjsKLQkJICAgIH0KLQkgICAgICB9Ci0KLSAg
ICAgIH0KIAogICAgICAgewotCXN0cnVjdCBjYWNoZV9sdiAqY2FjaGU7CisJc3RydWN0IGlnbm9y
ZWRfZmVhdHVyZV9sdiAqaWdub3JlZF9mZWF0dXJlOwogCi0JZm9yIChjYWNoZSA9IGNhY2hlX2x2
czsgY2FjaGU7IGNhY2hlID0gY2FjaGUtPm5leHQpCisJZm9yIChpZ25vcmVkX2ZlYXR1cmUgPSBp
Z25vcmVkX2ZlYXR1cmVfbHZzOyBpZ25vcmVkX2ZlYXR1cmU7IGlnbm9yZWRfZmVhdHVyZSA9IGln
bm9yZWRfZmVhdHVyZS0+bmV4dCkKIAkgIHsKIAkgICAgc3RydWN0IGdydWJfZGlza2ZpbHRlcl9s
diAqbHY7CiAKIAkgICAgZm9yIChsdiA9IHZnLT5sdnM7IGx2OyBsdiA9IGx2LT5uZXh0KQotCSAg
ICAgIGlmIChncnViX3N0cmNtcCAobHYtPm5hbWUsIGNhY2hlLT5vcmlnaW4pID09IDApCisJICAg
ICAgaWYgKGdydWJfc3RyY21wIChsdi0+bmFtZSwgaWdub3JlZF9mZWF0dXJlLT5vcmlnaW4pID09
IDApCiAJCWJyZWFrOwogCSAgICBpZiAobHYpCiAJICAgICAgewotCQljYWNoZS0+bHYtPnNlZ21l
bnRzID0gZ3J1Yl9jYWxsb2MgKGx2LT5zZWdtZW50X2NvdW50LCBzaXplb2YgKCpsdi0+c2VnbWVu
dHMpKTsKLQkJaWYgKCFjYWNoZS0+bHYtPnNlZ21lbnRzKQorCQlpZ25vcmVkX2ZlYXR1cmUtPmx2
LT5zZWdtZW50cyA9IGdydWJfY2FsbG9jIChsdi0+c2VnbWVudF9jb3VudCwgc2l6ZW9mICgqbHYt
PnNlZ21lbnRzKSk7CisJCWlmICghaWdub3JlZF9mZWF0dXJlLT5sdi0+c2VnbWVudHMpCiAJCSAg
ewotCQkgICAgZ3J1Yl9sdm1fZnJlZV9jYWNoZV9sdnMgKGNhY2hlX2x2cyk7CisJCSAgICBncnVi
X2x2bV9mcmVlX2lnbm9yZWRfZmVhdHVyZV9sdnMgKGlnbm9yZWRfZmVhdHVyZV9sdnMpOwogCQkg
ICAgZ290byBmYWlsNDsKIAkJICB9Ci0JCWdydWJfbWVtY3B5IChjYWNoZS0+bHYtPnNlZ21lbnRz
LCBsdi0+c2VnbWVudHMsIGx2LT5zZWdtZW50X2NvdW50ICogc2l6ZW9mICgqbHYtPnNlZ21lbnRz
KSk7CisJCWdydWJfbWVtY3B5IChpZ25vcmVkX2ZlYXR1cmUtPmx2LT5zZWdtZW50cywgbHYtPnNl
Z21lbnRzLCBsdi0+c2VnbWVudF9jb3VudCAqIHNpemVvZiAoKmx2LT5zZWdtZW50cykpOwogCiAJ
CWZvciAoaSA9IDA7IGkgPCBsdi0+c2VnbWVudF9jb3VudDsgKytpKQogCQkgIHsKIAkJICAgIHN0
cnVjdCBncnViX2Rpc2tmaWx0ZXJfbm9kZSAqbm9kZXMgPSBsdi0+c2VnbWVudHNbaV0ubm9kZXM7
CiAJCSAgICBncnViX3NpemVfdCBub2RlX2NvdW50ID0gbHYtPnNlZ21lbnRzW2ldLm5vZGVfY291
bnQ7CiAKLQkJICAgIGNhY2hlLT5sdi0+c2VnbWVudHNbaV0ubm9kZXMgPSBncnViX2NhbGxvYyAo
bm9kZV9jb3VudCwgc2l6ZW9mICgqbm9kZXMpKTsKLQkJICAgIGlmICghY2FjaGUtPmx2LT5zZWdt
ZW50c1tpXS5ub2RlcykKKwkJICAgIGlnbm9yZWRfZmVhdHVyZS0+bHYtPnNlZ21lbnRzW2ldLm5v
ZGVzID0gZ3J1Yl9jYWxsb2MgKG5vZGVfY291bnQsIHNpemVvZiAoKm5vZGVzKSk7CisJCSAgICBp
ZiAoIWlnbm9yZWRfZmVhdHVyZS0+bHYtPnNlZ21lbnRzW2ldLm5vZGVzKQogCQkgICAgICB7CiAJ
CQlmb3IgKGogPSAwOyBqIDwgaTsgKytqKQotCQkJICBncnViX2ZyZWUgKGNhY2hlLT5sdi0+c2Vn
bWVudHNbal0ubm9kZXMpOwotCQkJZ3J1Yl9mcmVlIChjYWNoZS0+bHYtPnNlZ21lbnRzKTsKLQkJ
CWNhY2hlLT5sdi0+c2VnbWVudHMgPSBOVUxMOwotCQkJZ3J1Yl9sdm1fZnJlZV9jYWNoZV9sdnMg
KGNhY2hlX2x2cyk7CisJCQkgIGdydWJfZnJlZSAoaWdub3JlZF9mZWF0dXJlLT5sdi0+c2VnbWVu
dHNbal0ubm9kZXMpOworCQkJZ3J1Yl9mcmVlIChpZ25vcmVkX2ZlYXR1cmUtPmx2LT5zZWdtZW50
cyk7CisJCQlpZ25vcmVkX2ZlYXR1cmUtPmx2LT5zZWdtZW50cyA9IE5VTEw7CisJCQlncnViX2x2
bV9mcmVlX2lnbm9yZWRfZmVhdHVyZV9sdnMgKGlnbm9yZWRfZmVhdHVyZV9sdnMpOwogCQkJZ290
byBmYWlsNDsKIAkJICAgICAgfQotCQkgICAgZ3J1Yl9tZW1jcHkgKGNhY2hlLT5sdi0+c2VnbWVu
dHNbaV0ubm9kZXMsIG5vZGVzLCBub2RlX2NvdW50ICogc2l6ZW9mICgqbm9kZXMpKTsKKwkJICAg
IGdydWJfbWVtY3B5IChpZ25vcmVkX2ZlYXR1cmUtPmx2LT5zZWdtZW50c1tpXS5ub2Rlcywgbm9k
ZXMsIG5vZGVfY291bnQgKiBzaXplb2YgKCpub2RlcykpOwogCQkgIH0KIAotCQlpZiAoY2FjaGUt
Pmx2LT5zZWdtZW50cykKKwkJaWYgKGlnbm9yZWRfZmVhdHVyZS0+bHYtPnNlZ21lbnRzKQogCQkg
IHsKLQkJICAgIGNhY2hlLT5sdi0+c2VnbWVudF9jb3VudCA9IGx2LT5zZWdtZW50X2NvdW50Owot
CQkgICAgY2FjaGUtPmx2LT52ZyA9IHZnOwotCQkgICAgY2FjaGUtPmx2LT5uZXh0ID0gdmctPmx2
czsKLQkJICAgIHZnLT5sdnMgPSBjYWNoZS0+bHY7Ci0JCSAgICBjYWNoZS0+bHYgPSBOVUxMOwor
CQkgICAgaWdub3JlZF9mZWF0dXJlLT5sdi0+c2VnbWVudF9jb3VudCA9IGx2LT5zZWdtZW50X2Nv
dW50OworCQkgICAgaWdub3JlZF9mZWF0dXJlLT5sdi0+dmcgPSB2ZzsKKwkJICAgIGlnbm9yZWRf
ZmVhdHVyZS0+bHYtPm5leHQgPSB2Zy0+bHZzOworCQkgICAgdmctPmx2cyA9IGlnbm9yZWRfZmVh
dHVyZS0+bHY7CisJCSAgICBpZ25vcmVkX2ZlYXR1cmUtPmx2ID0gTlVMTDsKIAkJICB9CiAJICAg
ICAgfQorCQkgIGVsc2UKKwkJICB7CisKKyNpZmRlZiBHUlVCX1VUSUwKKwkJICAgICAgZ3J1Yl91
dGlsX2luZm8gKCJDb3VsZG4ndCBmaW5kIExWTSBwYXJ0IG9mIGlnbm9yZWQgZmVhdHVyZSBvbiAl
cyIsIGlnbm9yZWRfZmVhdHVyZS0+b3JpZ2luKTsKKyNlbmRpZgorCQkgIH0KIAkgIH0KICAgICAg
IH0KIAotICAgICAgZ3J1Yl9sdm1fZnJlZV9jYWNoZV9sdnMgKGNhY2hlX2x2cyk7CisgICAgICAv
KiBNYXRjaCBsdnMuIE11c3QgYmUgZG9uZSBhZnRlciBjYWNoZSBhbmQgaW50ZWdyaXR5IGFyZSBm
b3VuZCAgKi8KKyAgICAgIHsKKwlzdHJ1Y3QgZ3J1Yl9kaXNrZmlsdGVyX2x2ICpsdjE7CisJc3Ry
dWN0IGdydWJfZGlza2ZpbHRlcl9sdiAqbHYyOworCWZvciAobHYxID0gdmctPmx2czsgbHYxOyBs
djEgPSBsdjEtPm5leHQpCisJICBmb3IgKGkgPSAwOyBpIDwgbHYxLT5zZWdtZW50X2NvdW50OyBp
KyspCisJICAgIGZvciAoaiA9IDA7IGogPCBsdjEtPnNlZ21lbnRzW2ldLm5vZGVfY291bnQ7IGor
KykKKwkgICAgICB7CisJCWlmICh2Zy0+cHZzKQorCQkgIGZvciAocHYgPSB2Zy0+cHZzOyBwdjsg
cHYgPSBwdi0+bmV4dCkKKwkJICAgIHsKKwkJICAgICAgaWYgKCEgZ3J1Yl9zdHJjbXAgKHB2LT5u
YW1lLAorCQkJCQkgbHYxLT5zZWdtZW50c1tpXS5ub2Rlc1tqXS5uYW1lKSkKKwkJCXsKKwkJCSAg
bHYxLT5zZWdtZW50c1tpXS5ub2Rlc1tqXS5wdiA9IHB2OworCQkJICBicmVhazsKKwkJCX0KKwkJ
ICAgIH0KKwkJaWYgKGx2MS0+c2VnbWVudHNbaV0ubm9kZXNbal0ucHYgPT0gTlVMTCkKKwkJICBm
b3IgKGx2MiA9IHZnLT5sdnM7IGx2MjsgbHYyID0gbHYyLT5uZXh0KQorCQkgICAgeworCQkgICAg
ICBpZiAobHYxID09IGx2MikKKwkJICAgICAgICBjb250aW51ZTsKKwkJICAgICAgaWYgKGdydWJf
c3RyY21wIChsdjItPm5hbWUsCisJCQkJICAgICAgIGx2MS0+c2VnbWVudHNbaV0ubm9kZXNbal0u
bmFtZSkgPT0gMCkKKwkJCWx2MS0+c2VnbWVudHNbaV0ubm9kZXNbal0ubHYgPSBsdjI7CisJCSAg
ICB9CisJICAgICAgfQorICAgICAgfQorCisJICBncnViX2x2bV9mcmVlX2lnbm9yZWRfZmVhdHVy
ZV9sdnMgKGlnbm9yZWRfZmVhdHVyZV9sdnMpOwogICAgICAgaWYgKGdydWJfZGlza2ZpbHRlcl92
Z19yZWdpc3RlciAodmcpKQogCWdvdG8gZmFpbDQ7CiAgICAgfQotLSAKMi4zOS4yCgo=
--000000000000eafa9f061f99d365
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--000000000000eafa9f061f99d365--

