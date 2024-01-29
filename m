Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 0692FC47DB3
	for <grub-devel@archiver.kernel.org>; Mon, 29 Jan 2024 21:38:07 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rUZKA-0006Ww-G4; Mon, 29 Jan 2024 16:37:50 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <simonpatp@gmail.com>)
 id 1rUZK9-0006WZ-5g
 for grub-devel@gnu.org; Mon, 29 Jan 2024 16:37:49 -0500
Received: from mail-lj1-x234.google.com ([2a00:1450:4864:20::234])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <simonpatp@gmail.com>)
 id 1rUZK5-0008Gh-OO
 for grub-devel@gnu.org; Mon, 29 Jan 2024 16:37:48 -0500
Received: by mail-lj1-x234.google.com with SMTP id
 38308e7fff4ca-2cf4a22e10dso37262761fa.3
 for <grub-devel@gnu.org>; Mon, 29 Jan 2024 13:37:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1706564262; x=1707169062; darn=gnu.org;
 h=to:subject:message-id:date:from:mime-version:from:to:cc:subject
 :date:message-id:reply-to;
 bh=Hvv0hLUruhrZRsTW3geXRlvzEMYCtFiXMuZ7Dy/MNak=;
 b=Tp/c3NqwWWXhUJbOXCGf5qNx4EKtMx1h7PpuMb1vQY8Sr/+KHKOJ94o6+6GTJTlMV4
 J0QBsPieqIsIND8d8I7qXnEdRQ9+ng4LSYWStQqNJL9tQT/ONTq+lhd1MG3zvJUNEZKb
 SsI5rEWPEhVl5w2DtAykdrjm975oTvFe/WYdTwg0rEZC/1tsPn6amr3rx/6o3CdT2LPB
 JmiSXUPVEgdmlLOHwm4NO2qK1zKPuJJzaoLBrm/NBRZTxZFsO0xjPM0lsnXsAzF92pEN
 wMDbC409hGKto86a+XLLypyOqgT6sNj5JeOQ0rEvMkPcCzF/z1LlqBTJQbRxbiXP5Pr2
 gdug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1706564262; x=1707169062;
 h=to:subject:message-id:date:from:mime-version:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to;
 bh=Hvv0hLUruhrZRsTW3geXRlvzEMYCtFiXMuZ7Dy/MNak=;
 b=PFBZ44lfdidIZ0Uo0RJEoZLN4gOUWI87yb+8kJRGLVxQVOHHx4sybosn70CFpMxRt3
 tjO/Xge0AEytkZAF3MAJRSNTa3J4SpjRtSEDn1ZBpBAHVyuwfs3dvZE/SVhWkRoCl7Nl
 4mxcsyNPtJItQ1ycQYK4weMQE2drbnba7Giv+ngr7eKShGqv1nKCz4UAEp4JCWJ/z1DP
 1YmRarwRKWErLk9PBifmL0NqcR9CShd/Z0Dz3GY3yvhAP4RVc2glCllTILG7EQfHckVN
 fWZghif6IJjH8xx0etxn33t6AM39bIJADoIO9PXC6ZmnmQTtFq769+pQjVmTWnsIOcF4
 yKhw==
X-Gm-Message-State: AOJu0YxZqMToe8GRq9b46I5sc71lysUGIWO6tRIuxi86Hw7v3Aqo1ydG
 H1T3s7M30J2xVDQDBhqcOQKFpYcRhedCus2Xz4HLbGknkS+qPosEyAW7N7jNCHHZuXUHtX6GrR2
 Zn3ibGT+HEFyRQov3LEBh5Q+xipoUX842T5Q=
X-Google-Smtp-Source: AGHT+IGxzFCFN0zItRO+gIX4pzr9fmvXroKrtJ/0hzwtH1r/BmBc+P1AKolhwHfT0TZ+7Dg5Bs1aoHawupm5sRgr8GE=
X-Received: by 2002:a2e:8047:0:b0:2cf:3455:2340 with SMTP id
 p7-20020a2e8047000000b002cf34552340mr5132462ljg.20.1706564261484; Mon, 29 Jan
 2024 13:37:41 -0800 (PST)
MIME-Version: 1.0
From: Patrick Plenefisch <simonpatp@gmail.com>
Date: Mon, 29 Jan 2024 16:37:30 -0500
Message-ID: <CAOCpoWfu3biJrC4uk_geGmskepuO4vP4VFGjnu=nvaEFmRqWrA@mail.gmail.com>
Subject: [PATCH] LVM Cachevol and Integrity volumes break entire LVM VG
To: grub-devel@gnu.org
Received-SPF: pass client-ip=2a00:1450:4864:20::234;
 envelope-from=simonpatp@gmail.com; helo=mail-lj1-x234.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 HTML_MESSAGE=0.001, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary="===============6701228576037997648=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============6701228576037997648==
Content-Type: multipart/alternative; boundary="000000000000979c9e06101c7412"

--000000000000979c9e06101c7412
Content-Type: text/plain; charset="UTF-8"

In an effort to solve
https://bugs.debian.org/cgi-bin/bugreport.cgi?bug=1061168 for myself, I
implemented basic support for cachevol and integrity volumes in LVM.

This is just an extension of the cachepool support that already existed,
and just like that support, I ignore all of the metadata and just go for
the data. This obviously means that writing to "writeback" cachepools, and
any raidintegrity volumes will cause corruption as before, but as grub only
reads files, I think that should be fine.



diff --git a/grub-core/disk/diskfilter.c b/grub-core/disk/diskfilter.c
index 21e239511..dc3bd943b 100644
--- a/grub-core/disk/diskfilter.c
+++ b/grub-core/disk/diskfilter.c
@@ -966,8 +966,6 @@ grub_diskfilter_vg_register (struct grub_diskfilter_vg
*vg)

   for (lv = vg->lvs; lv; lv = lv->next)
     {
-      grub_err_t err;
-
       /* RAID 1 and single-disk RAID 0 don't use a chunksize but code
          assumes one so set one. */
       for (i = 0; i < lv->segment_count; i++)
@@ -979,6 +977,10 @@ grub_diskfilter_vg_register (struct grub_diskfilter_vg
*vg)
           && lv->segments[i].stripe_size == 0)
         lv->segments[i].stripe_size = 64;
     }
+    }
+  for (lv = vg->lvs; lv; lv = lv->next)
+    {
+      grub_err_t err;

       err = validate_lv(lv);
       if (err)
diff --git a/grub-core/disk/lvm.c b/grub-core/disk/lvm.c
index 794248540..b500a41e8 100644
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


@@ -105,30 +104,29 @@ grub_lvm_check_flag (const char *p, const char *str,
const char *flag)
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
@@ -807,108 +805,99 @@ grub_lvm_detect (grub_disk_t disk,
               seg->nodes[seg->node_count - 1].name = tmp;
             }
             }
+          /* Cache and integrity LVs have extra parts that
+             we can ignore for our read-only access */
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

-              cache = grub_zalloc (sizeof (*cache));
-              if (!cache)
-            goto cache_lv_fail;
-              cache->lv = grub_zalloc (sizeof (*cache->lv));
-              if (!cache->lv)
-            goto cache_lv_fail;
-              grub_memcpy (cache->lv, lv, sizeof (*cache->lv));
+#ifdef GRUB_UTIL
+              p2 = grub_strchr (p, '"');
+              if (p2)
+            *p2 = 0;
+              grub_util_info ("Ignoring extra metadata type '%s' for %s",
p, lv->name);
+              if (p2)
+            *p2 ='"';
+#endif
+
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
-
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
@@ -961,88 +950,95 @@ grub_lvm_detect (grub_disk_t disk,
         }
     }

-      /* Match lvs.  */
       {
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
+    struct ignored_feature_lv *ignored_feature;

-      }
-
-      {
-    struct cache_lv *cache;
-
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
+        ignored_feature->lv->segments = grub_calloc (lv->segment_count,
sizeof (*lv->segments));
+        if (!ignored_feature->lv->segments)
           {
-            grub_lvm_free_cache_lvs (cache_lvs);
+            grub_lvm_free_ignored_feature_lvs (ignored_feature_lvs);
             goto fail4;
           }
-        grub_memcpy (cache->lv->segments, lv->segments, lv->segment_count
* sizeof (*lv->segments));
+        grub_memcpy (ignored_feature->lv->segments, lv->segments,
lv->segment_count * sizeof (*lv->segments));

         for (i = 0; i < lv->segment_count; ++i)
           {
             struct grub_diskfilter_node *nodes = lv->segments[i].nodes;
             grub_size_t node_count = lv->segments[i].node_count;

-            cache->lv->segments[i].nodes = grub_calloc (node_count, sizeof
(*nodes));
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
-            grub_memcpy (cache->lv->segments[i].nodes, nodes, node_count *
sizeof (*nodes));
+            grub_memcpy (ignored_feature->lv->segments[i].nodes, nodes,
node_count * sizeof (*nodes));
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
+              grub_util_info ("Couldn't find LVM part of ignored feature
on %s", ignored_feature->origin);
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
+
+      }
+
+      grub_lvm_free_ignored_feature_lvs (ignored_feature_lvs);
       if (grub_diskfilter_vg_register (vg))
     goto fail4;
     }

--000000000000979c9e06101c7412
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: base64

PGRpdiBkaXI9Imx0ciI+SW4gYW4gZWZmb3J0IHRvIHNvbHZlIDxhIGhyZWY9Imh0dHBzOi8vYnVn
cy5kZWJpYW4ub3JnL2NnaS1iaW4vYnVncmVwb3J0LmNnaT9idWc9MTA2MTE2OCI+aHR0cHM6Ly9i
dWdzLmRlYmlhbi5vcmcvY2dpLWJpbi9idWdyZXBvcnQuY2dpP2J1Zz0xMDYxMTY4PC9hPiBmb3Ig
bXlzZWxmLCBJIGltcGxlbWVudGVkIGJhc2ljIHN1cHBvcnQgZm9yIGNhY2hldm9sIGFuZCBpbnRl
Z3JpdHkgdm9sdW1lcyBpbiBMVk0uPGJyPjxicj5UaGlzIGlzIGp1c3QgYW4gZXh0ZW5zaW9uIG9m
IHRoZSBjYWNoZXBvb2wgc3VwcG9ydCB0aGF0IGFscmVhZHkgZXhpc3RlZCwgYW5kIGp1c3QgbGlr
ZSB0aGF0IHN1cHBvcnQsIEkgaWdub3JlIGFsbCBvZiB0aGUgbWV0YWRhdGEgYW5kIGp1c3QgZ28g
Zm9yIHRoZSBkYXRhLiBUaGlzIG9idmlvdXNseSBtZWFucyB0aGF0IHdyaXRpbmcgdG8gJnF1b3Q7
d3JpdGViYWNrJnF1b3Q7IGNhY2hlcG9vbHMsIGFuZCBhbnkgcmFpZGludGVncml0eSB2b2x1bWVz
IHdpbGwgY2F1c2UgY29ycnVwdGlvbiBhcyBiZWZvcmUsIGJ1dCBhcyBncnViIG9ubHkgcmVhZHMg
ZmlsZXMsIEkgdGhpbmsgdGhhdCBzaG91bGQgYmUgZmluZS48YnI+PGJyPjxicj48YnI+PHNwYW4g
c3R5bGU9ImZvbnQtZmFtaWx5Om1vbm9zcGFjZSI+ZGlmZiAtLWdpdCBhL2dydWItY29yZS9kaXNr
L2Rpc2tmaWx0ZXIuYyBiL2dydWItY29yZS9kaXNrL2Rpc2tmaWx0ZXIuYzxicj5pbmRleCAyMWUy
Mzk1MTEuLmRjM2JkOTQzYiAxMDA2NDQ8YnI+LS0tIGEvZ3J1Yi1jb3JlL2Rpc2svZGlza2ZpbHRl
ci5jPGJyPisrKyBiL2dydWItY29yZS9kaXNrL2Rpc2tmaWx0ZXIuYzxicj5AQCAtOTY2LDggKzk2
Niw2IEBAIGdydWJfZGlza2ZpbHRlcl92Z19yZWdpc3RlciAoc3RydWN0IGdydWJfZGlza2ZpbHRl
cl92ZyAqdmcpPGJyPsKgPGJyPsKgIMKgZm9yIChsdiA9IHZnLSZndDtsdnM7IGx2OyBsdiA9IGx2
LSZndDtuZXh0KTxicj7CoCDCoCDCoHs8YnI+LSDCoCDCoCDCoGdydWJfZXJyX3QgZXJyOzxicj4t
PGJyPsKgIMKgIMKgIMKgLyogUkFJRCAxIGFuZCBzaW5nbGUtZGlzayBSQUlEIDAgZG9uJiMzOTt0
IHVzZSBhIGNodW5rc2l6ZSBidXQgY29kZTxicj7CoCDCoCDCoCDCoCDCoCBhc3N1bWVzIG9uZSBz
byBzZXQgb25lLiAqLzxicj7CoCDCoCDCoCDCoGZvciAoaSA9IDA7IGkgJmx0OyBsdi0mZ3Q7c2Vn
bWVudF9jb3VudDsgaSsrKTxicj5AQCAtOTc5LDYgKzk3NywxMCBAQCBncnViX2Rpc2tmaWx0ZXJf
dmdfcmVnaXN0ZXIgKHN0cnVjdCBncnViX2Rpc2tmaWx0ZXJfdmcgKnZnKTxicj7CoCDCoCDCoCDC
oCDCoCDCoCZhbXA7JmFtcDsgbHYtJmd0O3NlZ21lbnRzW2ldLnN0cmlwZV9zaXplID09IDApPGJy
PsKgIMKgIMKgIMKgIMKgbHYtJmd0O3NlZ21lbnRzW2ldLnN0cmlwZV9zaXplID0gNjQ7PGJyPsKg
IMKgIMKgfTxicj4rIMKgIMKgfTxicj4rIMKgZm9yIChsdiA9IHZnLSZndDtsdnM7IGx2OyBsdiA9
IGx2LSZndDtuZXh0KTxicj4rIMKgIMKgezxicj4rIMKgIMKgIMKgZ3J1Yl9lcnJfdCBlcnI7PGJy
PsKgPGJyPsKgIMKgIMKgIMKgZXJyID0gdmFsaWRhdGVfbHYobHYpOzxicj7CoCDCoCDCoCDCoGlm
IChlcnIpPGJyPmRpZmYgLS1naXQgYS9ncnViLWNvcmUvZGlzay9sdm0uYyBiL2dydWItY29yZS9k
aXNrL2x2bS5jPGJyPmluZGV4IDc5NDI0ODU0MC4uYjUwMGE0MWU4IDEwMDY0NDxicj4tLS0gYS9n
cnViLWNvcmUvZGlzay9sdm0uYzxicj4rKysgYi9ncnViLWNvcmUvZGlzay9sdm0uYzxicj5AQCAt
MzQsMTIgKzM0LDExIEBAPGJyPsKgPGJyPsKgR1JVQl9NT0RfTElDRU5TRSAoJnF1b3Q7R1BMdjMr
JnF1b3Q7KTs8YnI+wqA8YnI+LXN0cnVjdCBjYWNoZV9sdjxicj4rc3RydWN0IGlnbm9yZWRfZmVh
dHVyZV9sdjxicj7CoHs8YnI+wqAgwqBzdHJ1Y3QgZ3J1Yl9kaXNrZmlsdGVyX2x2ICpsdjs8YnI+
LSDCoGNoYXIgKmNhY2hlX3Bvb2w7PGJyPsKgIMKgY2hhciAqb3JpZ2luOzxicj4tIMKgc3RydWN0
IGNhY2hlX2x2ICpuZXh0Ozxicj4rIMKgc3RydWN0IGlnbm9yZWRfZmVhdHVyZV9sdiAqbmV4dDs8
YnI+wqB9Ozxicj7CoDxicj7CoDxicj5AQCAtMTA1LDMwICsxMDQsMjkgQEAgZ3J1Yl9sdm1fY2hl
Y2tfZmxhZyAoY29uc3QgY2hhciAqcCwgY29uc3QgY2hhciAqc3RyLCBjb25zdCBjaGFyICpmbGFn
KTxicj7CoH08YnI+wqA8YnI+wqBzdGF0aWMgdm9pZDxicj4tZ3J1Yl9sdm1fZnJlZV9jYWNoZV9s
dnMgKHN0cnVjdCBjYWNoZV9sdiAqY2FjaGVfbHZzKTxicj4rZ3J1Yl9sdm1fZnJlZV9pZ25vcmVk
X2ZlYXR1cmVfbHZzIChzdHJ1Y3QgaWdub3JlZF9mZWF0dXJlX2x2ICppZ25vcmVkX2ZlYXR1cmVf
bHZzKTxicj7CoHs8YnI+LSDCoHN0cnVjdCBjYWNoZV9sdiAqY2FjaGU7PGJyPisgwqBzdHJ1Y3Qg
aWdub3JlZF9mZWF0dXJlX2x2ICppZ25vcmVkX2ZlYXR1cmU7PGJyPsKgPGJyPi0gwqB3aGlsZSAo
KGNhY2hlID0gY2FjaGVfbHZzKSk8YnI+KyDCoHdoaWxlICgoaWdub3JlZF9mZWF0dXJlID0gaWdu
b3JlZF9mZWF0dXJlX2x2cykpPGJyPsKgIMKgIMKgezxicj4tIMKgIMKgIMKgY2FjaGVfbHZzID0g
Y2FjaGVfbHZzLSZndDtuZXh0Ozxicj4rIMKgIMKgIMKgaWdub3JlZF9mZWF0dXJlX2x2cyA9IGln
bm9yZWRfZmVhdHVyZV9sdnMtJmd0O25leHQ7PGJyPsKgPGJyPi0gwqAgwqAgwqBpZiAoY2FjaGUt
Jmd0O2x2KTxicj4rIMKgIMKgIMKgaWYgKGlnbm9yZWRfZmVhdHVyZS0mZ3Q7bHYpPGJyPsKgIMKg
IMKgezxicj7CoCDCoCDCoCDCoHVuc2lnbmVkIGludCBpOzxicj7CoDxicj4tIMKgIMKgIMKgZm9y
IChpID0gMDsgaSAmbHQ7IGNhY2hlLSZndDtsdi0mZ3Q7c2VnbWVudF9jb3VudDsgKytpKTxicj4t
IMKgIMKgIMKgIMKgaWYgKGNhY2hlLSZndDtsdi0mZ3Q7c2VnbWVudHMpPGJyPi0gwqAgwqAgwqAg
wqAgwqBncnViX2ZyZWUgKGNhY2hlLSZndDtsdi0mZ3Q7c2VnbWVudHNbaV0ubm9kZXMpOzxicj4t
IMKgIMKgIMKgZ3J1Yl9mcmVlIChjYWNoZS0mZ3Q7bHYtJmd0O3NlZ21lbnRzKTs8YnI+LSDCoCDC
oCDCoGdydWJfZnJlZSAoY2FjaGUtJmd0O2x2LSZndDtmdWxsbmFtZSk7PGJyPi0gwqAgwqAgwqBn
cnViX2ZyZWUgKGNhY2hlLSZndDtsdi0mZ3Q7aWRuYW1lKTs8YnI+LSDCoCDCoCDCoGdydWJfZnJl
ZSAoY2FjaGUtJmd0O2x2LSZndDtuYW1lKTs8YnI+KyDCoCDCoCDCoGZvciAoaSA9IDA7IGkgJmx0
OyBpZ25vcmVkX2ZlYXR1cmUtJmd0O2x2LSZndDtzZWdtZW50X2NvdW50OyArK2kpPGJyPisgwqAg
wqAgwqAgwqBpZiAoaWdub3JlZF9mZWF0dXJlLSZndDtsdi0mZ3Q7c2VnbWVudHMpPGJyPisgwqAg
wqAgwqAgwqAgwqBncnViX2ZyZWUgKGlnbm9yZWRfZmVhdHVyZS0mZ3Q7bHYtJmd0O3NlZ21lbnRz
W2ldLm5vZGVzKTs8YnI+KyDCoCDCoCDCoGdydWJfZnJlZSAoaWdub3JlZF9mZWF0dXJlLSZndDts
di0mZ3Q7c2VnbWVudHMpOzxicj4rIMKgIMKgIMKgZ3J1Yl9mcmVlIChpZ25vcmVkX2ZlYXR1cmUt
Jmd0O2x2LSZndDtmdWxsbmFtZSk7PGJyPisgwqAgwqAgwqBncnViX2ZyZWUgKGlnbm9yZWRfZmVh
dHVyZS0mZ3Q7bHYtJmd0O2lkbmFtZSk7PGJyPisgwqAgwqAgwqBncnViX2ZyZWUgKGlnbm9yZWRf
ZmVhdHVyZS0mZ3Q7bHYtJmd0O25hbWUpOzxicj7CoCDCoCDCoH08YnI+LSDCoCDCoCDCoGdydWJf
ZnJlZSAoY2FjaGUtJmd0O2x2KTs8YnI+LSDCoCDCoCDCoGdydWJfZnJlZSAoY2FjaGUtJmd0O29y
aWdpbik7PGJyPi0gwqAgwqAgwqBncnViX2ZyZWUgKGNhY2hlLSZndDtjYWNoZV9wb29sKTs8YnI+
LSDCoCDCoCDCoGdydWJfZnJlZSAoY2FjaGUpOzxicj4rIMKgIMKgIMKgZ3J1Yl9mcmVlIChpZ25v
cmVkX2ZlYXR1cmUtJmd0O2x2KTs8YnI+KyDCoCDCoCDCoGdydWJfZnJlZSAoaWdub3JlZF9mZWF0
dXJlLSZndDtvcmlnaW4pOzxicj4rIMKgIMKgIMKgZ3J1Yl9mcmVlIChpZ25vcmVkX2ZlYXR1cmUp
Ozxicj7CoCDCoCDCoH08YnI+wqB9PGJyPsKgPGJyPkBAIC0zMjUsNyArMzIzLDcgQEAgZ3J1Yl9s
dm1fZGV0ZWN0IChncnViX2Rpc2tfdCBkaXNrLDxicj7CoDxicj7CoCDCoGlmICghIHZnKTxicj7C
oCDCoCDCoHs8YnI+LSDCoCDCoCDCoHN0cnVjdCBjYWNoZV9sdiAqY2FjaGVfbHZzID0gTlVMTDs8
YnI+KyDCoCDCoCDCoHN0cnVjdCBpZ25vcmVkX2ZlYXR1cmVfbHYgKmlnbm9yZWRfZmVhdHVyZV9s
dnMgPSBOVUxMOzxicj7CoDxicj7CoCDCoCDCoCDCoC8qIEZpcnN0IHRpbWUgd2Ugc2VlIHRoaXMg
dm9sdW1lIGdyb3VwLiBXZSYjMzk7dmUgdG8gY3JlYXRlIHRoZTxicj7CoCDCoCDCoCB3aG9sZSB2
b2x1bWUgZ3JvdXAgc3RydWN0dXJlLiAqLzxicj5AQCAtODA3LDEwOCArODA1LDk5IEBAIGdydWJf
bHZtX2RldGVjdCAoZ3J1Yl9kaXNrX3QgZGlzayw8YnI+wqAgwqAgwqAgwqAgwqAgwqAgwqAgwqBz
ZWctJmd0O25vZGVzW3NlZy0mZ3Q7bm9kZV9jb3VudCAtIDFdLm5hbWUgPSB0bXA7PGJyPsKgIMKg
IMKgIMKgIMKgIMKgIMKgfTxicj7CoCDCoCDCoCDCoCDCoCDCoCDCoH08YnI+KyDCoCDCoCDCoCDC
oCDCoC8qIENhY2hlIGFuZCBpbnRlZ3JpdHkgTFZzIGhhdmUgZXh0cmEgcGFydHMgdGhhdDxicj4r
IMKgIMKgIMKgIMKgIMKgIMKgIHdlIGNhbiBpZ25vcmUgZm9yIG91ciByZWFkLW9ubHkgYWNjZXNz
ICovPGJyPsKgIMKgIMKgIMKgIMKgIMKgZWxzZSBpZiAoZ3J1Yl9tZW1jbXAgKHAsICZxdW90O2Nh
Y2hlXCZxdW90OyZxdW90Oyw8YnI+LSDCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoCBzaXplb2Yg
KCZxdW90O2NhY2hlXCZxdW90OyZxdW90OykgLSAxKSA9PSAwKTxicj4rIMKgIMKgIMKgIMKgIMKg
IMKgIMKgIMKgIMKgIHNpemVvZiAoJnF1b3Q7Y2FjaGVcJnF1b3Q7JnF1b3Q7KSAtIDEpID09IDA8
YnI+KyDCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoCB8fCBncnViX21lbWNtcCAocCwgJnF1b3Q7
Y2FjaGUrQ0FDSEVfVVNFU19DQUNIRVZPTFwmcXVvdDsmcXVvdDssPGJyPisgwqAgwqAgwqAgwqAg
wqAgwqAgwqAgwqAgwqAgc2l6ZW9mICgmcXVvdDtjYWNoZStDQUNIRV9VU0VTX0NBQ0hFVk9MXCZx
dW90OyZxdW90OykgLSAxKSA9PSAwPGJyPisgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgfHwg
Z3J1Yl9tZW1jbXAgKHAsICZxdW90O2ludGVncml0eVwmcXVvdDsmcXVvdDssPGJyPisgwqAgwqAg
wqAgwqAgwqAgwqAgwqAgwqAgwqAgc2l6ZW9mICgmcXVvdDtpbnRlZ3JpdHlcJnF1b3Q7JnF1b3Q7
KSAtIDEpID09IDApPGJyPsKgIMKgIMKgIMKgIMKgIMKgIMKgezxicj4tIMKgIMKgIMKgIMKgIMKg
IMKgIMKgc3RydWN0IGNhY2hlX2x2ICpjYWNoZSA9IE5VTEw7PGJyPisgwqAgwqAgwqAgwqAgwqAg
wqAgwqBzdHJ1Y3QgaWdub3JlZF9mZWF0dXJlX2x2ICppZ25vcmVkX2ZlYXR1cmUgPSBOVUxMOzxi
cj7CoDxicj7CoCDCoCDCoCDCoCDCoCDCoCDCoCDCoGNoYXIgKnAyLCAqcDM7PGJyPsKgIMKgIMKg
IMKgIMKgIMKgIMKgIMKgZ3J1Yl9zaXplX3Qgc3o7PGJyPsKgPGJyPi0gwqAgwqAgwqAgwqAgwqAg
wqAgwqBjYWNoZSA9IGdydWJfemFsbG9jIChzaXplb2YgKCpjYWNoZSkpOzxicj4tIMKgIMKgIMKg
IMKgIMKgIMKgIMKgaWYgKCFjYWNoZSk8YnI+LSDCoCDCoCDCoCDCoCDCoCDCoGdvdG8gY2FjaGVf
bHZfZmFpbDs8YnI+LSDCoCDCoCDCoCDCoCDCoCDCoCDCoGNhY2hlLSZndDtsdiA9IGdydWJfemFs
bG9jIChzaXplb2YgKCpjYWNoZS0mZ3Q7bHYpKTs8YnI+LSDCoCDCoCDCoCDCoCDCoCDCoCDCoGlm
ICghY2FjaGUtJmd0O2x2KTxicj4tIMKgIMKgIMKgIMKgIMKgIMKgZ290byBjYWNoZV9sdl9mYWls
Ozxicj4tIMKgIMKgIMKgIMKgIMKgIMKgIMKgZ3J1Yl9tZW1jcHkgKGNhY2hlLSZndDtsdiwgbHYs
IHNpemVvZiAoKmNhY2hlLSZndDtsdikpOzxicj4rI2lmZGVmIEdSVUJfVVRJTDxicj4rIMKgIMKg
IMKgIMKgIMKgIMKgIMKgcDIgPSBncnViX3N0cmNociAocCwgJiMzOTsmcXVvdDsmIzM5Oyk7PGJy
PisgwqAgwqAgwqAgwqAgwqAgwqAgwqBpZiAocDIpPGJyPisgwqAgwqAgwqAgwqAgwqAgwqAqcDIg
PSAwOzxicj4rIMKgIMKgIMKgIMKgIMKgIMKgIMKgZ3J1Yl91dGlsX2luZm8gKCZxdW90O0lnbm9y
aW5nIGV4dHJhIG1ldGFkYXRhIHR5cGUgJiMzOTslcyYjMzk7IGZvciAlcyZxdW90OywgcCwgbHYt
Jmd0O25hbWUpOzxicj4rIMKgIMKgIMKgIMKgIMKgIMKgIMKgaWYgKHAyKTxicj4rIMKgIMKgIMKg
IMKgIMKgIMKgKnAyID0mIzM5OyZxdW90OyYjMzk7Ozxicj4rI2VuZGlmPGJyPis8YnI+KyDCoCDC
oCDCoCDCoCDCoCDCoCDCoGlnbm9yZWRfZmVhdHVyZSA9IGdydWJfemFsbG9jIChzaXplb2YgKCpp
Z25vcmVkX2ZlYXR1cmUpKTs8YnI+KyDCoCDCoCDCoCDCoCDCoCDCoCDCoGlmICghaWdub3JlZF9m
ZWF0dXJlKTxicj4rIMKgIMKgIMKgIMKgIMKgIMKgZ290byBpZ25vcmVkX2ZlYXR1cmVfbHZfZmFp
bDs8YnI+KyDCoCDCoCDCoCDCoCDCoCDCoCDCoGlnbm9yZWRfZmVhdHVyZS0mZ3Q7bHYgPSBncnVi
X3phbGxvYyAoc2l6ZW9mICgqaWdub3JlZF9mZWF0dXJlLSZndDtsdikpOzxicj4rIMKgIMKgIMKg
IMKgIMKgIMKgIMKgaWYgKCFpZ25vcmVkX2ZlYXR1cmUtJmd0O2x2KTxicj4rIMKgIMKgIMKgIMKg
IMKgIMKgZ290byBpZ25vcmVkX2ZlYXR1cmVfbHZfZmFpbDs8YnI+KyDCoCDCoCDCoCDCoCDCoCDC
oCDCoGdydWJfbWVtY3B5IChpZ25vcmVkX2ZlYXR1cmUtJmd0O2x2LCBsdiwgc2l6ZW9mICgqaWdu
b3JlZF9mZWF0dXJlLSZndDtsdikpOzxicj7CoDxicj7CoCDCoCDCoCDCoCDCoCDCoCDCoCDCoGlm
IChsdi0mZ3Q7ZnVsbG5hbWUpPGJyPsKgIMKgIMKgIMKgIMKgIMKgIMKgezxicj4tIMKgIMKgIMKg
IMKgIMKgIMKgIMKgY2FjaGUtJmd0O2x2LSZndDtmdWxsbmFtZSA9IGdydWJfc3RyZHVwIChsdi0m
Z3Q7ZnVsbG5hbWUpOzxicj4tIMKgIMKgIMKgIMKgIMKgIMKgIMKgaWYgKCFjYWNoZS0mZ3Q7bHYt
Jmd0O2Z1bGxuYW1lKTxicj4tIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgZ290byBjYWNoZV9sdl9m
YWlsOzxicj4rIMKgIMKgIMKgIMKgIMKgIMKgIMKgaWdub3JlZF9mZWF0dXJlLSZndDtsdi0mZ3Q7
ZnVsbG5hbWUgPSBncnViX3N0cmR1cCAobHYtJmd0O2Z1bGxuYW1lKTs8YnI+KyDCoCDCoCDCoCDC
oCDCoCDCoCDCoGlmICghaWdub3JlZF9mZWF0dXJlLSZndDtsdi0mZ3Q7ZnVsbG5hbWUpPGJyPisg
wqAgwqAgwqAgwqAgwqAgwqAgwqAgwqBnb3RvIGlnbm9yZWRfZmVhdHVyZV9sdl9mYWlsOzxicj7C
oCDCoCDCoCDCoCDCoCDCoCDCoH08YnI+wqAgwqAgwqAgwqAgwqAgwqAgwqAgwqBpZiAobHYtJmd0
O2lkbmFtZSk8YnI+wqAgwqAgwqAgwqAgwqAgwqAgwqB7PGJyPi0gwqAgwqAgwqAgwqAgwqAgwqAg
wqBjYWNoZS0mZ3Q7bHYtJmd0O2lkbmFtZSA9IGdydWJfc3RyZHVwIChsdi0mZ3Q7aWRuYW1lKTs8
YnI+LSDCoCDCoCDCoCDCoCDCoCDCoCDCoGlmICghY2FjaGUtJmd0O2x2LSZndDtpZG5hbWUpPGJy
Pi0gwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqBnb3RvIGNhY2hlX2x2X2ZhaWw7PGJyPisgwqAgwqAg
wqAgwqAgwqAgwqAgwqBpZ25vcmVkX2ZlYXR1cmUtJmd0O2x2LSZndDtpZG5hbWUgPSBncnViX3N0
cmR1cCAobHYtJmd0O2lkbmFtZSk7PGJyPisgwqAgwqAgwqAgwqAgwqAgwqAgwqBpZiAoIWlnbm9y
ZWRfZmVhdHVyZS0mZ3Q7bHYtJmd0O2lkbmFtZSk8YnI+KyDCoCDCoCDCoCDCoCDCoCDCoCDCoCDC
oGdvdG8gaWdub3JlZF9mZWF0dXJlX2x2X2ZhaWw7PGJyPsKgIMKgIMKgIMKgIMKgIMKgIMKgfTxi
cj7CoCDCoCDCoCDCoCDCoCDCoCDCoCDCoGlmIChsdi0mZ3Q7bmFtZSk8YnI+wqAgwqAgwqAgwqAg
wqAgwqAgwqB7PGJyPi0gwqAgwqAgwqAgwqAgwqAgwqAgwqBjYWNoZS0mZ3Q7bHYtJmd0O25hbWUg
PSBncnViX3N0cmR1cCAobHYtJmd0O25hbWUpOzxicj4tIMKgIMKgIMKgIMKgIMKgIMKgIMKgaWYg
KCFjYWNoZS0mZ3Q7bHYtJmd0O25hbWUpPGJyPi0gwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqBnb3Rv
IGNhY2hlX2x2X2ZhaWw7PGJyPisgwqAgwqAgwqAgwqAgwqAgwqAgwqBpZ25vcmVkX2ZlYXR1cmUt
Jmd0O2x2LSZndDtuYW1lID0gZ3J1Yl9zdHJkdXAgKGx2LSZndDtuYW1lKTs8YnI+KyDCoCDCoCDC
oCDCoCDCoCDCoCDCoGlmICghaWdub3JlZF9mZWF0dXJlLSZndDtsdi0mZ3Q7bmFtZSk8YnI+KyDC
oCDCoCDCoCDCoCDCoCDCoCDCoCDCoGdvdG8gaWdub3JlZF9mZWF0dXJlX2x2X2ZhaWw7PGJyPsKg
IMKgIMKgIMKgIMKgIMKgIMKgfTxicj7CoDxicj7CoCDCoCDCoCDCoCDCoCDCoCDCoCDCoHNraXBf
bHYgPSAxOzxicj7CoDxicj4tIMKgIMKgIMKgIMKgIMKgIMKgIMKgcDIgPSBncnViX3N0cnN0ciAo
cCwgJnF1b3Q7Y2FjaGVfcG9vbCA9IFwmcXVvdDsmcXVvdDspOzxicj4tIMKgIMKgIMKgIMKgIMKg
IMKgIMKgaWYgKCFwMik8YnI+LSDCoCDCoCDCoCDCoCDCoCDCoGdvdG8gY2FjaGVfbHZfZmFpbDs8
YnI+LTxicj4tIMKgIMKgIMKgIMKgIMKgIMKgIMKgcDIgPSBncnViX3N0cmNociAocDIsICYjMzk7
JnF1b3Q7JiMzOTspOzxicj4tIMKgIMKgIMKgIMKgIMKgIMKgIMKgaWYgKCFwMik8YnI+LSDCoCDC
oCDCoCDCoCDCoCDCoGdvdG8gY2FjaGVfbHZfZmFpbDs8YnI+LTxicj4tIMKgIMKgIMKgIMKgIMKg
IMKgIMKgcDMgPSArK3AyOzxicj4tIMKgIMKgIMKgIMKgIMKgIMKgIMKgaWYgKHAzID09IG1kYV9l
bmQpPGJyPi0gwqAgwqAgwqAgwqAgwqAgwqBnb3RvIGNhY2hlX2x2X2ZhaWw7PGJyPi0gwqAgwqAg
wqAgwqAgwqAgwqAgwqBwMyA9IGdydWJfc3RyY2hyIChwMywgJiMzOTsmcXVvdDsmIzM5Oyk7PGJy
Pi0gwqAgwqAgwqAgwqAgwqAgwqAgwqBpZiAoIXAzKTxicj4tIMKgIMKgIMKgIMKgIMKgIMKgZ290
byBjYWNoZV9sdl9mYWlsOzxicj4tPGJyPi0gwqAgwqAgwqAgwqAgwqAgwqAgwqBzeiA9IHAzIC0g
cDI7PGJyPi08YnI+LSDCoCDCoCDCoCDCoCDCoCDCoCDCoGNhY2hlLSZndDtjYWNoZV9wb29sID0g
Z3J1Yl9tYWxsb2MgKHN6ICsgMSk7PGJyPi0gwqAgwqAgwqAgwqAgwqAgwqAgwqBpZiAoIWNhY2hl
LSZndDtjYWNoZV9wb29sKTxicj4tIMKgIMKgIMKgIMKgIMKgIMKgZ290byBjYWNoZV9sdl9mYWls
Ozxicj4tIMKgIMKgIMKgIMKgIMKgIMKgIMKgZ3J1Yl9tZW1jcHkgKGNhY2hlLSZndDtjYWNoZV9w
b29sLCBwMiwgc3opOzxicj4tIMKgIMKgIMKgIMKgIMKgIMKgIMKgY2FjaGUtJmd0O2NhY2hlX3Bv
b2xbc3pdID0gJiMzOTtcMCYjMzk7Ozxicj4tPGJyPsKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgcDIg
PSBncnViX3N0cnN0ciAocCwgJnF1b3Q7b3JpZ2luID0gXCZxdW90OyZxdW90Oyk7PGJyPsKgIMKg
IMKgIMKgIMKgIMKgIMKgIMKgaWYgKCFwMik8YnI+LSDCoCDCoCDCoCDCoCDCoCDCoGdvdG8gY2Fj
aGVfbHZfZmFpbDs8YnI+KyDCoCDCoCDCoCDCoCDCoCDCoGdvdG8gaWdub3JlZF9mZWF0dXJlX2x2
X2ZhaWw7PGJyPsKgPGJyPsKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgcDIgPSBncnViX3N0cmNociAo
cDIsICYjMzk7JnF1b3Q7JiMzOTspOzxicj7CoCDCoCDCoCDCoCDCoCDCoCDCoCDCoGlmICghcDIp
PGJyPi0gwqAgwqAgwqAgwqAgwqAgwqBnb3RvIGNhY2hlX2x2X2ZhaWw7PGJyPisgwqAgwqAgwqAg
wqAgwqAgwqBnb3RvIGlnbm9yZWRfZmVhdHVyZV9sdl9mYWlsOzxicj7CoDxicj7CoCDCoCDCoCDC
oCDCoCDCoCDCoCDCoHAzID0gKytwMjs8YnI+wqAgwqAgwqAgwqAgwqAgwqAgwqAgwqBpZiAocDMg
PT0gbWRhX2VuZCk8YnI+LSDCoCDCoCDCoCDCoCDCoCDCoGdvdG8gY2FjaGVfbHZfZmFpbDs8YnI+
KyDCoCDCoCDCoCDCoCDCoCDCoGdvdG8gaWdub3JlZF9mZWF0dXJlX2x2X2ZhaWw7PGJyPsKgIMKg
IMKgIMKgIMKgIMKgIMKgIMKgcDMgPSBncnViX3N0cmNociAocDMsICYjMzk7JnF1b3Q7JiMzOTsp
Ozxicj7CoCDCoCDCoCDCoCDCoCDCoCDCoCDCoGlmICghcDMpPGJyPi0gwqAgwqAgwqAgwqAgwqAg
wqBnb3RvIGNhY2hlX2x2X2ZhaWw7PGJyPisgwqAgwqAgwqAgwqAgwqAgwqBnb3RvIGlnbm9yZWRf
ZmVhdHVyZV9sdl9mYWlsOzxicj7CoDxicj7CoCDCoCDCoCDCoCDCoCDCoCDCoCDCoHN6ID0gcDMg
LSBwMjs8YnI+wqA8YnI+LSDCoCDCoCDCoCDCoCDCoCDCoCDCoGNhY2hlLSZndDtvcmlnaW4gPSBn
cnViX21hbGxvYyAoc3ogKyAxKTs8YnI+LSDCoCDCoCDCoCDCoCDCoCDCoCDCoGlmICghY2FjaGUt
Jmd0O29yaWdpbik8YnI+LSDCoCDCoCDCoCDCoCDCoCDCoGdvdG8gY2FjaGVfbHZfZmFpbDs8YnI+
LSDCoCDCoCDCoCDCoCDCoCDCoCDCoGdydWJfbWVtY3B5IChjYWNoZS0mZ3Q7b3JpZ2luLCBwMiwg
c3opOzxicj4tIMKgIMKgIMKgIMKgIMKgIMKgIMKgY2FjaGUtJmd0O29yaWdpbltzel0gPSAmIzM5
O1wwJiMzOTs7PGJyPisgwqAgwqAgwqAgwqAgwqAgwqAgwqBpZ25vcmVkX2ZlYXR1cmUtJmd0O29y
aWdpbiA9IGdydWJfbWFsbG9jIChzeiArIDEpOzxicj4rIMKgIMKgIMKgIMKgIMKgIMKgIMKgaWYg
KCFpZ25vcmVkX2ZlYXR1cmUtJmd0O29yaWdpbik8YnI+KyDCoCDCoCDCoCDCoCDCoCDCoGdvdG8g
aWdub3JlZF9mZWF0dXJlX2x2X2ZhaWw7PGJyPisgwqAgwqAgwqAgwqAgwqAgwqAgwqBncnViX21l
bWNweSAoaWdub3JlZF9mZWF0dXJlLSZndDtvcmlnaW4sIHAyLCBzeik7PGJyPisgwqAgwqAgwqAg
wqAgwqAgwqAgwqBpZ25vcmVkX2ZlYXR1cmUtJmd0O29yaWdpbltzel0gPSAmIzM5O1wwJiMzOTs7
PGJyPsKgPGJyPi0gwqAgwqAgwqAgwqAgwqAgwqAgwqBjYWNoZS0mZ3Q7bmV4dCA9IGNhY2hlX2x2
czs8YnI+LSDCoCDCoCDCoCDCoCDCoCDCoCDCoGNhY2hlX2x2cyA9IGNhY2hlOzxicj4rIMKgIMKg
IMKgIMKgIMKgIMKgIMKgaWdub3JlZF9mZWF0dXJlLSZndDtuZXh0ID0gaWdub3JlZF9mZWF0dXJl
X2x2czs8YnI+KyDCoCDCoCDCoCDCoCDCoCDCoCDCoGlnbm9yZWRfZmVhdHVyZV9sdnMgPSBpZ25v
cmVkX2ZlYXR1cmU7PGJyPsKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgYnJlYWs7PGJyPsKgPGJyPi0g
wqAgwqAgwqAgwqAgwqAgwqBjYWNoZV9sdl9mYWlsOjxicj4tIMKgIMKgIMKgIMKgIMKgIMKgIMKg
aWYgKGNhY2hlKTxicj4rIMKgIMKgIMKgIMKgIMKgIMKgaWdub3JlZF9mZWF0dXJlX2x2X2ZhaWw6
PGJyPisgwqAgwqAgwqAgwqAgwqAgwqAgwqBpZiAoaWdub3JlZF9mZWF0dXJlKTxicj7CoCDCoCDC
oCDCoCDCoCDCoCDCoHs8YnI+LSDCoCDCoCDCoCDCoCDCoCDCoCDCoGdydWJfZnJlZSAoY2FjaGUt
Jmd0O29yaWdpbik7PGJyPi0gwqAgwqAgwqAgwqAgwqAgwqAgwqBncnViX2ZyZWUgKGNhY2hlLSZn
dDtjYWNoZV9wb29sKTs8YnI+LSDCoCDCoCDCoCDCoCDCoCDCoCDCoGlmIChjYWNoZS0mZ3Q7bHYp
PGJyPisgwqAgwqAgwqAgwqAgwqAgwqAgwqBncnViX2ZyZWUgKGlnbm9yZWRfZmVhdHVyZS0mZ3Q7
b3JpZ2luKTs8YnI+KyDCoCDCoCDCoCDCoCDCoCDCoCDCoGlmIChpZ25vcmVkX2ZlYXR1cmUtJmd0
O2x2KTxicj7CoCDCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoHs8YnI+LSDCoCDCoCDCoCDCoCDCoCDC
oCDCoCDCoCDCoGdydWJfZnJlZSAoY2FjaGUtJmd0O2x2LSZndDtmdWxsbmFtZSk7PGJyPi0gwqAg
wqAgwqAgwqAgwqAgwqAgwqAgwqAgwqBncnViX2ZyZWUgKGNhY2hlLSZndDtsdi0mZ3Q7aWRuYW1l
KTs8YnI+LSDCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoGdydWJfZnJlZSAoY2FjaGUtJmd0O2x2
LSZndDtuYW1lKTs8YnI+KyDCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoGdydWJfZnJlZSAoaWdu
b3JlZF9mZWF0dXJlLSZndDtsdi0mZ3Q7ZnVsbG5hbWUpOzxicj4rIMKgIMKgIMKgIMKgIMKgIMKg
IMKgIMKgIMKgZ3J1Yl9mcmVlIChpZ25vcmVkX2ZlYXR1cmUtJmd0O2x2LSZndDtpZG5hbWUpOzxi
cj4rIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgZ3J1Yl9mcmVlIChpZ25vcmVkX2ZlYXR1cmUt
Jmd0O2x2LSZndDtuYW1lKTs8YnI+wqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqB9PGJyPi0gwqAg
wqAgwqAgwqAgwqAgwqAgwqBncnViX2ZyZWUgKGNhY2hlLSZndDtsdik7PGJyPi0gwqAgwqAgwqAg
wqAgwqAgwqAgwqBncnViX2ZyZWUgKGNhY2hlKTs8YnI+KyDCoCDCoCDCoCDCoCDCoCDCoCDCoGdy
dWJfZnJlZSAoaWdub3JlZF9mZWF0dXJlLSZndDtsdik7PGJyPisgwqAgwqAgwqAgwqAgwqAgwqAg
wqBncnViX2ZyZWUgKGlnbm9yZWRfZmVhdHVyZSk7PGJyPsKgIMKgIMKgIMKgIMKgIMKgIMKgfTxi
cj4tIMKgIMKgIMKgIMKgIMKgIMKgIMKgZ3J1Yl9sdm1fZnJlZV9jYWNoZV9sdnMgKGNhY2hlX2x2
cyk7PGJyPisgwqAgwqAgwqAgwqAgwqAgwqAgwqBncnViX2x2bV9mcmVlX2lnbm9yZWRfZmVhdHVy
ZV9sdnMgKGlnbm9yZWRfZmVhdHVyZV9sdnMpOzxicj7CoCDCoCDCoCDCoCDCoCDCoCDCoCDCoGdv
dG8gZmFpbDQ7PGJyPsKgIMKgIMKgIMKgIMKgIMKgIMKgfTxicj7CoCDCoCDCoCDCoCDCoCDCoGVs
c2U8YnI+QEAgLTk2MSw4OCArOTUwLDk1IEBAIGdydWJfbHZtX2RldGVjdCAoZ3J1Yl9kaXNrX3Qg
ZGlzayw8YnI+wqAgwqAgwqAgwqAgwqB9PGJyPsKgIMKgIMKgfTxicj7CoDxicj4tIMKgIMKgIMKg
LyogTWF0Y2ggbHZzLiDCoCovPGJyPsKgIMKgIMKgIMKgezxicj4tIMKgIMKgc3RydWN0IGdydWJf
ZGlza2ZpbHRlcl9sdiAqbHYxOzxicj4tIMKgIMKgc3RydWN0IGdydWJfZGlza2ZpbHRlcl9sdiAq
bHYyOzxicj4tIMKgIMKgZm9yIChsdjEgPSB2Zy0mZ3Q7bHZzOyBsdjE7IGx2MSA9IGx2MS0mZ3Q7
bmV4dCk8YnI+LSDCoCDCoCDCoGZvciAoaSA9IDA7IGkgJmx0OyBsdjEtJmd0O3NlZ21lbnRfY291
bnQ7IGkrKyk8YnI+LSDCoCDCoCDCoCDCoGZvciAoaiA9IDA7IGogJmx0OyBsdjEtJmd0O3NlZ21l
bnRzW2ldLm5vZGVfY291bnQ7IGorKyk8YnI+LSDCoCDCoCDCoCDCoCDCoHs8YnI+LSDCoCDCoCDC
oCDCoGlmICh2Zy0mZ3Q7cHZzKTxicj4tIMKgIMKgIMKgIMKgIMKgZm9yIChwdiA9IHZnLSZndDtw
dnM7IHB2OyBwdiA9IHB2LSZndDtuZXh0KTxicj4tIMKgIMKgIMKgIMKgIMKgIMKgezxicj4tIMKg
IMKgIMKgIMKgIMKgIMKgIMKgaWYgKCEgZ3J1Yl9zdHJjbXAgKHB2LSZndDtuYW1lLDxicj4tIMKg
IMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIGx2MS0mZ3Q7c2VnbWVudHNbaV0ubm9kZXNbal0u
bmFtZSkpPGJyPi0gwqAgwqAgwqAgwqAgwqAgwqB7PGJyPi0gwqAgwqAgwqAgwqAgwqAgwqAgwqBs
djEtJmd0O3NlZ21lbnRzW2ldLm5vZGVzW2pdLnB2ID0gcHY7PGJyPi0gwqAgwqAgwqAgwqAgwqAg
wqAgwqBicmVhazs8YnI+LSDCoCDCoCDCoCDCoCDCoCDCoH08YnI+LSDCoCDCoCDCoCDCoCDCoCDC
oH08YnI+LSDCoCDCoCDCoCDCoGlmIChsdjEtJmd0O3NlZ21lbnRzW2ldLm5vZGVzW2pdLnB2ID09
IE5VTEwpPGJyPi0gwqAgwqAgwqAgwqAgwqBmb3IgKGx2MiA9IHZnLSZndDtsdnM7IGx2MjsgbHYy
ID0gbHYyLSZndDtuZXh0KTxicj4tIMKgIMKgIMKgIMKgIMKgIMKgezxicj4tIMKgIMKgIMKgIMKg
IMKgIMKgIMKgaWYgKGx2MSA9PSBsdjIpPGJyPi0gwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqBjb250
aW51ZTs8YnI+LSDCoCDCoCDCoCDCoCDCoCDCoCDCoGlmIChncnViX3N0cmNtcCAobHYyLSZndDtu
YW1lLDxicj4tIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIGx2MS0mZ3Q7c2VnbWVu
dHNbaV0ubm9kZXNbal0ubmFtZSkgPT0gMCk8YnI+LSDCoCDCoCDCoCDCoCDCoCDCoGx2MS0mZ3Q7
c2VnbWVudHNbaV0ubm9kZXNbal0ubHYgPSBsdjI7PGJyPi0gwqAgwqAgwqAgwqAgwqAgwqB9PGJy
Pi0gwqAgwqAgwqAgwqAgwqB9PGJyPisgwqAgwqBzdHJ1Y3QgaWdub3JlZF9mZWF0dXJlX2x2ICpp
Z25vcmVkX2ZlYXR1cmU7PGJyPsKgPGJyPi0gwqAgwqAgwqB9PGJyPi08YnI+LSDCoCDCoCDCoHs8
YnI+LSDCoCDCoHN0cnVjdCBjYWNoZV9sdiAqY2FjaGU7PGJyPi08YnI+LSDCoCDCoGZvciAoY2Fj
aGUgPSBjYWNoZV9sdnM7IGNhY2hlOyBjYWNoZSA9IGNhY2hlLSZndDtuZXh0KTxicj4rIMKgIMKg
Zm9yIChpZ25vcmVkX2ZlYXR1cmUgPSBpZ25vcmVkX2ZlYXR1cmVfbHZzOyBpZ25vcmVkX2ZlYXR1
cmU7IGlnbm9yZWRfZmVhdHVyZSA9IGlnbm9yZWRfZmVhdHVyZS0mZ3Q7bmV4dCk8YnI+wqAgwqAg
wqAgwqB7PGJyPsKgIMKgIMKgIMKgIMKgc3RydWN0IGdydWJfZGlza2ZpbHRlcl9sdiAqbHY7PGJy
PsKgPGJyPsKgIMKgIMKgIMKgIMKgZm9yIChsdiA9IHZnLSZndDtsdnM7IGx2OyBsdiA9IGx2LSZn
dDtuZXh0KTxicj4tIMKgIMKgIMKgIMKgIMKgaWYgKGdydWJfc3RyY21wIChsdi0mZ3Q7bmFtZSwg
Y2FjaGUtJmd0O29yaWdpbikgPT0gMCk8YnI+KyDCoCDCoCDCoCDCoCDCoGlmIChncnViX3N0cmNt
cCAobHYtJmd0O25hbWUsIGlnbm9yZWRfZmVhdHVyZS0mZ3Q7b3JpZ2luKSA9PSAwKTxicj7CoCDC
oCDCoCDCoCDCoGJyZWFrOzxicj7CoCDCoCDCoCDCoCDCoGlmIChsdik8YnI+wqAgwqAgwqAgwqAg
wqAgwqB7PGJyPi0gwqAgwqAgwqAgwqBjYWNoZS0mZ3Q7bHYtJmd0O3NlZ21lbnRzID0gZ3J1Yl9j
YWxsb2MgKGx2LSZndDtzZWdtZW50X2NvdW50LCBzaXplb2YgKCpsdi0mZ3Q7c2VnbWVudHMpKTs8
YnI+LSDCoCDCoCDCoCDCoGlmICghY2FjaGUtJmd0O2x2LSZndDtzZWdtZW50cyk8YnI+KyDCoCDC
oCDCoCDCoGlnbm9yZWRfZmVhdHVyZS0mZ3Q7bHYtJmd0O3NlZ21lbnRzID0gZ3J1Yl9jYWxsb2Mg
KGx2LSZndDtzZWdtZW50X2NvdW50LCBzaXplb2YgKCpsdi0mZ3Q7c2VnbWVudHMpKTs8YnI+KyDC
oCDCoCDCoCDCoGlmICghaWdub3JlZF9mZWF0dXJlLSZndDtsdi0mZ3Q7c2VnbWVudHMpPGJyPsKg
IMKgIMKgIMKgIMKgIMKgezxicj4tIMKgIMKgIMKgIMKgIMKgIMKgZ3J1Yl9sdm1fZnJlZV9jYWNo
ZV9sdnMgKGNhY2hlX2x2cyk7PGJyPisgwqAgwqAgwqAgwqAgwqAgwqBncnViX2x2bV9mcmVlX2ln
bm9yZWRfZmVhdHVyZV9sdnMgKGlnbm9yZWRfZmVhdHVyZV9sdnMpOzxicj7CoCDCoCDCoCDCoCDC
oCDCoCDCoGdvdG8gZmFpbDQ7PGJyPsKgIMKgIMKgIMKgIMKgIMKgfTxicj4tIMKgIMKgIMKgIMKg
Z3J1Yl9tZW1jcHkgKGNhY2hlLSZndDtsdi0mZ3Q7c2VnbWVudHMsIGx2LSZndDtzZWdtZW50cywg
bHYtJmd0O3NlZ21lbnRfY291bnQgKiBzaXplb2YgKCpsdi0mZ3Q7c2VnbWVudHMpKTs8YnI+KyDC
oCDCoCDCoCDCoGdydWJfbWVtY3B5IChpZ25vcmVkX2ZlYXR1cmUtJmd0O2x2LSZndDtzZWdtZW50
cywgbHYtJmd0O3NlZ21lbnRzLCBsdi0mZ3Q7c2VnbWVudF9jb3VudCAqIHNpemVvZiAoKmx2LSZn
dDtzZWdtZW50cykpOzxicj7CoDxicj7CoCDCoCDCoCDCoCDCoGZvciAoaSA9IDA7IGkgJmx0OyBs
di0mZ3Q7c2VnbWVudF9jb3VudDsgKytpKTxicj7CoCDCoCDCoCDCoCDCoCDCoHs8YnI+wqAgwqAg
wqAgwqAgwqAgwqAgwqBzdHJ1Y3QgZ3J1Yl9kaXNrZmlsdGVyX25vZGUgKm5vZGVzID0gbHYtJmd0
O3NlZ21lbnRzW2ldLm5vZGVzOzxicj7CoCDCoCDCoCDCoCDCoCDCoCDCoGdydWJfc2l6ZV90IG5v
ZGVfY291bnQgPSBsdi0mZ3Q7c2VnbWVudHNbaV0ubm9kZV9jb3VudDs8YnI+wqA8YnI+LSDCoCDC
oCDCoCDCoCDCoCDCoGNhY2hlLSZndDtsdi0mZ3Q7c2VnbWVudHNbaV0ubm9kZXMgPSBncnViX2Nh
bGxvYyAobm9kZV9jb3VudCwgc2l6ZW9mICgqbm9kZXMpKTs8YnI+LSDCoCDCoCDCoCDCoCDCoCDC
oGlmICghY2FjaGUtJmd0O2x2LSZndDtzZWdtZW50c1tpXS5ub2Rlcyk8YnI+KyDCoCDCoCDCoCDC
oCDCoCDCoGlnbm9yZWRfZmVhdHVyZS0mZ3Q7bHYtJmd0O3NlZ21lbnRzW2ldLm5vZGVzID0gZ3J1
Yl9jYWxsb2MgKG5vZGVfY291bnQsIHNpemVvZiAoKm5vZGVzKSk7PGJyPisgwqAgwqAgwqAgwqAg
wqAgwqBpZiAoIWlnbm9yZWRfZmVhdHVyZS0mZ3Q7bHYtJmd0O3NlZ21lbnRzW2ldLm5vZGVzKTxi
cj7CoCDCoCDCoCDCoCDCoCDCoCDCoCDCoHs8YnI+wqAgwqAgwqAgwqAgwqAgwqAgwqBmb3IgKGog
PSAwOyBqICZsdDsgaTsgKytqKTxicj4tIMKgIMKgIMKgIMKgIMKgIMKgIMKgZ3J1Yl9mcmVlIChj
YWNoZS0mZ3Q7bHYtJmd0O3NlZ21lbnRzW2pdLm5vZGVzKTs8YnI+LSDCoCDCoCDCoCDCoCDCoCDC
oGdydWJfZnJlZSAoY2FjaGUtJmd0O2x2LSZndDtzZWdtZW50cyk7PGJyPi0gwqAgwqAgwqAgwqAg
wqAgwqBjYWNoZS0mZ3Q7bHYtJmd0O3NlZ21lbnRzID0gTlVMTDs8YnI+LSDCoCDCoCDCoCDCoCDC
oCDCoGdydWJfbHZtX2ZyZWVfY2FjaGVfbHZzIChjYWNoZV9sdnMpOzxicj4rIMKgIMKgIMKgIMKg
IMKgIMKgIMKgZ3J1Yl9mcmVlIChpZ25vcmVkX2ZlYXR1cmUtJmd0O2x2LSZndDtzZWdtZW50c1tq
XS5ub2Rlcyk7PGJyPisgwqAgwqAgwqAgwqAgwqAgwqBncnViX2ZyZWUgKGlnbm9yZWRfZmVhdHVy
ZS0mZ3Q7bHYtJmd0O3NlZ21lbnRzKTs8YnI+KyDCoCDCoCDCoCDCoCDCoCDCoGlnbm9yZWRfZmVh
dHVyZS0mZ3Q7bHYtJmd0O3NlZ21lbnRzID0gTlVMTDs8YnI+KyDCoCDCoCDCoCDCoCDCoCDCoGdy
dWJfbHZtX2ZyZWVfaWdub3JlZF9mZWF0dXJlX2x2cyAoaWdub3JlZF9mZWF0dXJlX2x2cyk7PGJy
PsKgIMKgIMKgIMKgIMKgIMKgIMKgZ290byBmYWlsNDs8YnI+wqAgwqAgwqAgwqAgwqAgwqAgwqAg
wqB9PGJyPi0gwqAgwqAgwqAgwqAgwqAgwqBncnViX21lbWNweSAoY2FjaGUtJmd0O2x2LSZndDtz
ZWdtZW50c1tpXS5ub2Rlcywgbm9kZXMsIG5vZGVfY291bnQgKiBzaXplb2YgKCpub2RlcykpOzxi
cj4rIMKgIMKgIMKgIMKgIMKgIMKgZ3J1Yl9tZW1jcHkgKGlnbm9yZWRfZmVhdHVyZS0mZ3Q7bHYt
Jmd0O3NlZ21lbnRzW2ldLm5vZGVzLCBub2Rlcywgbm9kZV9jb3VudCAqIHNpemVvZiAoKm5vZGVz
KSk7PGJyPsKgIMKgIMKgIMKgIMKgIMKgfTxicj7CoDxicj4tIMKgIMKgIMKgIMKgaWYgKGNhY2hl
LSZndDtsdi0mZ3Q7c2VnbWVudHMpPGJyPisgwqAgwqAgwqAgwqBpZiAoaWdub3JlZF9mZWF0dXJl
LSZndDtsdi0mZ3Q7c2VnbWVudHMpPGJyPsKgIMKgIMKgIMKgIMKgIMKgezxicj4tIMKgIMKgIMKg
IMKgIMKgIMKgY2FjaGUtJmd0O2x2LSZndDtzZWdtZW50X2NvdW50ID0gbHYtJmd0O3NlZ21lbnRf
Y291bnQ7PGJyPi0gwqAgwqAgwqAgwqAgwqAgwqBjYWNoZS0mZ3Q7bHYtJmd0O3ZnID0gdmc7PGJy
Pi0gwqAgwqAgwqAgwqAgwqAgwqBjYWNoZS0mZ3Q7bHYtJmd0O25leHQgPSB2Zy0mZ3Q7bHZzOzxi
cj4tIMKgIMKgIMKgIMKgIMKgIMKgdmctJmd0O2x2cyA9IGNhY2hlLSZndDtsdjs8YnI+LSDCoCDC
oCDCoCDCoCDCoCDCoGNhY2hlLSZndDtsdiA9IE5VTEw7PGJyPisgwqAgwqAgwqAgwqAgwqAgwqBp
Z25vcmVkX2ZlYXR1cmUtJmd0O2x2LSZndDtzZWdtZW50X2NvdW50ID0gbHYtJmd0O3NlZ21lbnRf
Y291bnQ7PGJyPisgwqAgwqAgwqAgwqAgwqAgwqBpZ25vcmVkX2ZlYXR1cmUtJmd0O2x2LSZndDt2
ZyA9IHZnOzxicj4rIMKgIMKgIMKgIMKgIMKgIMKgaWdub3JlZF9mZWF0dXJlLSZndDtsdi0mZ3Q7
bmV4dCA9IHZnLSZndDtsdnM7PGJyPisgwqAgwqAgwqAgwqAgwqAgwqB2Zy0mZ3Q7bHZzID0gaWdu
b3JlZF9mZWF0dXJlLSZndDtsdjs8YnI+KyDCoCDCoCDCoCDCoCDCoCDCoGlnbm9yZWRfZmVhdHVy
ZS0mZ3Q7bHYgPSBOVUxMOzxicj7CoCDCoCDCoCDCoCDCoCDCoH08YnI+wqAgwqAgwqAgwqAgwqAg
wqB9PGJyPisgwqAgwqAgwqAgwqAgwqBlbHNlPGJyPisgwqAgwqAgwqAgwqAgwqB7PGJyPis8YnI+
KyNpZmRlZiBHUlVCX1VUSUw8YnI+KyDCoCDCoCDCoCDCoCDCoCDCoCDCoGdydWJfdXRpbF9pbmZv
ICgmcXVvdDtDb3VsZG4mIzM5O3QgZmluZCBMVk0gcGFydCBvZiBpZ25vcmVkIGZlYXR1cmUgb24g
JXMmcXVvdDssIGlnbm9yZWRfZmVhdHVyZS0mZ3Q7b3JpZ2luKTs8YnI+KyNlbmRpZjxicj4rIMKg
IMKgIMKgIMKgIMKgfTxicj7CoCDCoCDCoCDCoH08YnI+wqAgwqAgwqAgwqB9PGJyPsKgPGJyPi0g
wqAgwqAgwqBncnViX2x2bV9mcmVlX2NhY2hlX2x2cyAoY2FjaGVfbHZzKTs8YnI+KyDCoCDCoCDC
oC8qIE1hdGNoIGx2cy4gTXVzdCBiZSBkb25lIGFmdGVyIGNhY2hlIGFuZCBpbnRlZ3JpdHkgYXJl
IGZvdW5kIMKgKi88YnI+KyDCoCDCoCDCoHs8YnI+KyDCoCDCoHN0cnVjdCBncnViX2Rpc2tmaWx0
ZXJfbHYgKmx2MTs8YnI+KyDCoCDCoHN0cnVjdCBncnViX2Rpc2tmaWx0ZXJfbHYgKmx2Mjs8YnI+
KyDCoCDCoGZvciAobHYxID0gdmctJmd0O2x2czsgbHYxOyBsdjEgPSBsdjEtJmd0O25leHQpPGJy
PisgwqAgwqAgwqBmb3IgKGkgPSAwOyBpICZsdDsgbHYxLSZndDtzZWdtZW50X2NvdW50OyBpKysp
PGJyPisgwqAgwqAgwqAgwqBmb3IgKGogPSAwOyBqICZsdDsgbHYxLSZndDtzZWdtZW50c1tpXS5u
b2RlX2NvdW50OyBqKyspPGJyPisgwqAgwqAgwqAgwqAgwqB7PGJyPisgwqAgwqAgwqAgwqBpZiAo
dmctJmd0O3B2cyk8YnI+KyDCoCDCoCDCoCDCoCDCoGZvciAocHYgPSB2Zy0mZ3Q7cHZzOyBwdjsg
cHYgPSBwdi0mZ3Q7bmV4dCk8YnI+KyDCoCDCoCDCoCDCoCDCoCDCoHs8YnI+KyDCoCDCoCDCoCDC
oCDCoCDCoCDCoGlmICghIGdydWJfc3RyY21wIChwdi0mZ3Q7bmFtZSw8YnI+KyDCoCDCoCDCoCDC
oCDCoCDCoCDCoCDCoCDCoCDCoCBsdjEtJmd0O3NlZ21lbnRzW2ldLm5vZGVzW2pdLm5hbWUpKTxi
cj4rIMKgIMKgIMKgIMKgIMKgIMKgezxicj4rIMKgIMKgIMKgIMKgIMKgIMKgIMKgbHYxLSZndDtz
ZWdtZW50c1tpXS5ub2Rlc1tqXS5wdiA9IHB2Ozxicj4rIMKgIMKgIMKgIMKgIMKgIMKgIMKgYnJl
YWs7PGJyPisgwqAgwqAgwqAgwqAgwqAgwqB9PGJyPisgwqAgwqAgwqAgwqAgwqAgwqB9PGJyPisg
wqAgwqAgwqAgwqBpZiAobHYxLSZndDtzZWdtZW50c1tpXS5ub2Rlc1tqXS5wdiA9PSBOVUxMKTxi
cj4rIMKgIMKgIMKgIMKgIMKgZm9yIChsdjIgPSB2Zy0mZ3Q7bHZzOyBsdjI7IGx2MiA9IGx2Mi0m
Z3Q7bmV4dCk8YnI+KyDCoCDCoCDCoCDCoCDCoCDCoHs8YnI+KyDCoCDCoCDCoCDCoCDCoCDCoCDC
oGlmIChsdjEgPT0gbHYyKTxicj4rIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgY29udGludWU7PGJy
PisgwqAgwqAgwqAgwqAgwqAgwqAgwqBpZiAoZ3J1Yl9zdHJjbXAgKGx2Mi0mZ3Q7bmFtZSw8YnI+
KyDCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoCBsdjEtJmd0O3NlZ21lbnRzW2ldLm5v
ZGVzW2pdLm5hbWUpID09IDApPGJyPisgwqAgwqAgwqAgwqAgwqAgwqBsdjEtJmd0O3NlZ21lbnRz
W2ldLm5vZGVzW2pdLmx2ID0gbHYyOzxicj4rIMKgIMKgIMKgIMKgIMKgIMKgfTxicj4rIMKgIMKg
IMKgIMKgIMKgfTxicj4rPGJyPisgwqAgwqAgwqB9PGJyPis8YnI+KyDCoCDCoCDCoGdydWJfbHZt
X2ZyZWVfaWdub3JlZF9mZWF0dXJlX2x2cyAoaWdub3JlZF9mZWF0dXJlX2x2cyk7PGJyPsKgIMKg
IMKgIMKgaWYgKGdydWJfZGlza2ZpbHRlcl92Z19yZWdpc3RlciAodmcpKTxicj7CoCDCoCDCoGdv
dG8gZmFpbDQ7PGJyPsKgIMKgIMKgfTwvc3Bhbj48L2Rpdj4NCg==
--000000000000979c9e06101c7412--


--===============6701228576037997648==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============6701228576037997648==--

