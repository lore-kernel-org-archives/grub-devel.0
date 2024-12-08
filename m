Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 49178E7717D
	for <grub-devel@archiver.kernel.org>; Sun,  8 Dec 2024 02:36:33 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tK79c-00037m-Ua; Sat, 07 Dec 2024 21:36:16 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <simonpatp@gmail.com>)
 id 1tK79b-00037Y-6s
 for grub-devel@gnu.org; Sat, 07 Dec 2024 21:36:15 -0500
Received: from mail-wm1-x336.google.com ([2a00:1450:4864:20::336])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <simonpatp@gmail.com>)
 id 1tK79X-00063C-S2
 for grub-devel@gnu.org; Sat, 07 Dec 2024 21:36:14 -0500
Received: by mail-wm1-x336.google.com with SMTP id
 5b1f17b1804b1-434f3d934fcso485435e9.3
 for <grub-devel@gnu.org>; Sat, 07 Dec 2024 18:36:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1733625370; x=1734230170; darn=gnu.org;
 h=to:subject:message-id:date:from:mime-version:from:to:cc:subject
 :date:message-id:reply-to;
 bh=bKnaDKA8bu5nNoXM2NyLX4PrjBahrxNDnIDm+hnolts=;
 b=ijEiOyxsQxyUHF2StJvkucyIKnBbMjIc2MjEGyf3zoigwF74a8kL4HAvqo46S/6OUE
 2xEC5ZODDjyMRke6OPOtYUl2l3BB9YYqY3s9KNCoXQzGgF99sfMNsQkhFHy0PHDs5cTX
 nl26LVragLiKJANleOPVgMk6TXmTZ8CMnbfIsgOGBEjdYOH6J0ojqvIODPbVpD1J0jPB
 hpr/kEE0aNTNhNjpMdNlGjeCRa4fMRd2w4hwaoiLQzsQnFPC9c9S80lESJAsRxATes68
 wnvKNGVvkb0s7PyU2/cuU6Ca8LQ/Mxhw9a+1PcdtN/YOA2nnAXYSXbIhSg12xhHu0g/A
 KZbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1733625370; x=1734230170;
 h=to:subject:message-id:date:from:mime-version:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to;
 bh=bKnaDKA8bu5nNoXM2NyLX4PrjBahrxNDnIDm+hnolts=;
 b=e1zvUu7wmrXB395oftVlJDdja8MOW0wo/8dD80mNoqWnLMNpfQftWzqFqhfyGte1Tl
 pw/xwQHCZSKC+1EYKjM9sPXKalmPKCs2Lp9w6x//06YaDTiVlBim40t3A3KD/t/bSgUq
 WitiN6YEL+D8+EYPl9dsO/lQOOC2XVxWbBPRVuWreml4Mfki9LC+M9Ot+cPwe50op0gM
 WH7RCx6cFjX0zrTBB8IDihd2oMJ38Dt/r/eZtJ6r5xCzo9WfaGoktMG/+7R9mzq0d7M9
 yIHOKxLnDroZAeg4ga+3/0YUmi6HFO0hT1w24WOx6zNFGNGb0eoXexEH2swdpOUix0M1
 CRtA==
X-Forwarded-Encrypted: i=1;
 AJvYcCXt9z2A5+7vYj7iWyoBLk9SufL1irOKSioTWmlY12BHQwhBsZnW2pFtPAXU11Z//F021cwxhJNIAE6G@gnu.org
X-Gm-Message-State: AOJu0Yx2lmG/r1mGHCG6235QKJ8toguPrkTDVQXnpB1AbJ4s4jUYbGiR
 TZqgaAkNzjN3hS6HEHjIBryni505pqiGYjJPC3XnbyOEedWPv4K9q7ywpCcWhFGbjjtrQjjQ7au
 EKR55bOcL+ceJCYjQejmonahHYnDYxgBB
X-Gm-Gg: ASbGncsTYrAAT/3/ytpSekMZm7B5fL6hmhyH77YeDb5jRiB3np2EULZj0qwyUQilxKL
 CEQEjHhxNMiwbaGpxqxR+S75Tcs3OQA9r3l1S9+oHiwz1/f9neLCMZTSSPPCI5A==
X-Google-Smtp-Source: AGHT+IHt2GbYbO7Bfzk2C32VmfuU+Qr4U6T3q3WlOKRe1JYSgJyry6GuZoHpZGXrc1SIhpd1Ixl6c3aD1uyD8c3pyNg=
X-Received: by 2002:a05:6000:1f8a:b0:385:ed16:c91 with SMTP id
 ffacd0b85a97d-3862b3631ffmr7046515f8f.24.1733625369650; Sat, 07 Dec 2024
 18:36:09 -0800 (PST)
MIME-Version: 1.0
From: Patrick Plenefisch <simonpatp@gmail.com>
Date: Sat, 7 Dec 2024 21:35:58 -0500
Message-ID: <CAOCpoWf2dtNp-WH4W4MkTq+Wk03eYb1O_O8E0Uy_kM70cS2dZw@mail.gmail.com>
Subject: [PATCH 1/6 v12] disk/lvm: Make cache_lv more generic as
 ignored_feature_lv
To: Scottie Shore <scottie.shore@gmail.com>, Daniel Kiper <dkiper@net-space.pl>,
 The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary="000000000000551ab90628b91c39"
Received-SPF: pass client-ip=2a00:1450:4864:20::336;
 envelope-from=simonpatp@gmail.com; helo=mail-wm1-x336.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 HTML_MESSAGE=0.001, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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

--000000000000551ab90628b91c39
Content-Type: multipart/alternative; boundary="000000000000551ab70628b91c37"

--000000000000551ab70628b91c37
Content-Type: text/plain; charset="UTF-8"

This patch isn't necessary by itself, but when combined with the next two
patchs it enhances readability as ignored_features_lv is then used for
multiple types of extra LV's, not just cache LV's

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


@@ -105,30 +105,30 @@ grub_lvm_check_flag (const char *p, const char *str,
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

-  for (i = 0; i < cache->lv->segment_count; ++i)
-    if (cache->lv->segments)
-      grub_free (cache->lv->segments[i].nodes);
-  grub_free (cache->lv->segments);
-  grub_free (cache->lv->fullname);
-  grub_free (cache->lv->idname);
-  grub_free (cache->lv->name);
+  for (i = 0; i < ignored_feature->lv->segment_count; ++i)
+    if (ignored_feature->lv->segments)
+      grub_free (ignored_feature->lv->segments[i].nodes);
+  grub_free (ignored_feature->lv->segments);
+  grub_free (ignored_feature->lv->fullname);
+  grub_free (ignored_feature->lv->idname);
+  grub_free (ignored_feature->lv->name);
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
-      struct cache_lv *cache = NULL;
+      struct ignored_feature_lv *ignored_feature = NULL;

       char *p2, *p3;
       grub_size_t sz;

-      cache = grub_zalloc (sizeof (*cache));
-      if (!cache)
- goto cache_lv_fail;
-      cache->lv = grub_zalloc (sizeof (*cache->lv));
-      if (!cache->lv)
- goto cache_lv_fail;
-      grub_memcpy (cache->lv, lv, sizeof (*cache->lv));
+      ignored_feature = grub_zalloc (sizeof (*ignored_feature));
+      if (!ignored_feature)
+ goto ignored_feature_lv_fail;
+      ignored_feature->lv = grub_zalloc (sizeof (*ignored_feature->lv));
+      if (!ignored_feature->lv)
+ goto ignored_feature_lv_fail;
+      grub_memcpy (ignored_feature->lv, lv, sizeof (*ignored_feature->lv));

       if (lv->fullname)
  {
-  cache->lv->fullname = grub_strdup (lv->fullname);
-  if (!cache->lv->fullname)
-    goto cache_lv_fail;
+  ignored_feature->lv->fullname = grub_strdup (lv->fullname);
+  if (!ignored_feature->lv->fullname)
+    goto ignored_feature_lv_fail;
  }
       if (lv->idname)
  {
-  cache->lv->idname = grub_strdup (lv->idname);
-  if (!cache->lv->idname)
-    goto cache_lv_fail;
+  ignored_feature->lv->idname = grub_strdup (lv->idname);
+  if (!ignored_feature->lv->idname)
+    goto ignored_feature_lv_fail;
  }
       if (lv->name)
  {
-  cache->lv->name = grub_strdup (lv->name);
-  if (!cache->lv->name)
-    goto cache_lv_fail;
+  ignored_feature->lv->name = grub_strdup (lv->name);
+  if (!ignored_feature->lv->name)
+    goto ignored_feature_lv_fail;
  }

       skip_lv = 1;

       p2 = grub_strstr (p, "cache_pool = \"");
       if (!p2)
- goto cache_lv_fail;
+ goto ignored_feature_lv_fail;

       p2 = grub_strchr (p2, '"');
       if (!p2)
- goto cache_lv_fail;
+ goto ignored_feature_lv_fail;

       p3 = ++p2;
       if (p3 == mda_end)
- goto cache_lv_fail;
+ goto ignored_feature_lv_fail;
       p3 = grub_strchr (p3, '"');
       if (!p3)
- goto cache_lv_fail;
+ goto ignored_feature_lv_fail;

       sz = p3 - p2;

-      cache->cache_pool = grub_malloc (sz + 1);
-      if (!cache->cache_pool)
- goto cache_lv_fail;
-      grub_memcpy (cache->cache_pool, p2, sz);
-      cache->cache_pool[sz] = '\0';
+      ignored_feature->cache_pool = grub_malloc (sz + 1);
+      if (!ignored_feature->cache_pool)
+ goto ignored_feature_lv_fail;
+      grub_memcpy (ignored_feature->cache_pool, p2, sz);
+      ignored_feature->cache_pool[sz] = '\0';

       p2 = grub_strstr (p, "origin = \"");
       if (!p2)
- goto cache_lv_fail;
+ goto ignored_feature_lv_fail;

       p2 = grub_strchr (p2, '"');
       if (!p2)
- goto cache_lv_fail;
+ goto ignored_feature_lv_fail;

       p3 = ++p2;
       if (p3 == mda_end)
- goto cache_lv_fail;
+ goto ignored_feature_lv_fail;
       p3 = grub_strchr (p3, '"');
       if (!p3)
- goto cache_lv_fail;
+ goto ignored_feature_lv_fail;

       sz = p3 - p2;

-      cache->origin = grub_malloc (sz + 1);
-      if (!cache->origin)
- goto cache_lv_fail;
-      grub_memcpy (cache->origin, p2, sz);
-      cache->origin[sz] = '\0';
+      ignored_feature->origin = grub_malloc (sz + 1);
+      if (!ignored_feature->origin)
+ goto ignored_feature_lv_fail;
+      grub_memcpy (ignored_feature->origin, p2, sz);
+      ignored_feature->origin[sz] = '\0';

-      cache->next = cache_lvs;
-      cache_lvs = cache;
+      ignored_feature->next = ignored_feature_lvs;
+      ignored_feature_lvs = ignored_feature;
       break;

-    cache_lv_fail:
-      if (cache)
+    ignored_feature_lv_fail:
+      if (ignored_feature)
  {
-  grub_free (cache->origin);
-  grub_free (cache->cache_pool);
-  if (cache->lv)
+  grub_free (ignored_feature->origin);
+  grub_free (ignored_feature->cache_pool);
+  if (ignored_feature->lv)
     {
-      grub_free (cache->lv->fullname);
-      grub_free (cache->lv->idname);
-      grub_free (cache->lv->name);
+      grub_free (ignored_feature->lv->fullname);
+      grub_free (ignored_feature->lv->idname);
+      grub_free (ignored_feature->lv->name);
     }
-  grub_free (cache->lv);
-  grub_free (cache);
+  grub_free (ignored_feature->lv);
+  grub_free (ignored_feature);
  }
-      grub_lvm_free_cache_lvs (cache_lvs);
+      grub_lvm_free_ignored_feature_lvs (ignored_feature_lvs);
       goto fail4;
     }
   else
@@ -993,56 +993,56 @@ grub_lvm_detect (grub_disk_t disk,
       }

       {
- struct cache_lv *cache;
+ struct ignored_feature_lv *ignored_feature;

- for (cache = cache_lvs; cache; cache = cache->next)
+ for (ignored_feature = ignored_feature_lvs; ignored_feature;
ignored_feature = ignored_feature->next)
   {
     struct grub_diskfilter_lv *lv;

     for (lv = vg->lvs; lv; lv = lv->next)
-      if (grub_strcmp (lv->name, cache->origin) == 0)
+      if (grub_strcmp (lv->name, ignored_feature->origin) == 0)
  break;
     if (lv)
       {
- cache->lv->segments = grub_calloc (lv->segment_count, sizeof
(*lv->segments));
- if (!cache->lv->segments)
+ ignored_feature->lv->segments = grub_calloc (lv->segment_count, sizeof
(*lv->segments));
+ if (!ignored_feature->lv->segments)
   {
-    grub_lvm_free_cache_lvs (cache_lvs);
+    grub_lvm_free_ignored_feature_lvs (ignored_feature_lvs);
     goto fail4;
   }
- grub_memcpy (cache->lv->segments, lv->segments, lv->segment_count *
sizeof (*lv->segments));
+ grub_memcpy (ignored_feature->lv->segments, lv->segments,
lv->segment_count * sizeof (*lv->segments));

  for (i = 0; i < lv->segment_count; ++i)
   {
     struct grub_diskfilter_node *nodes = lv->segments[i].nodes;
     grub_size_t node_count = lv->segments[i].node_count;

-    cache->lv->segments[i].nodes = grub_calloc (node_count, sizeof
(*nodes));
-    if (!cache->lv->segments[i].nodes)
+    ignored_feature->lv->segments[i].nodes = grub_calloc (node_count,
sizeof (*nodes));
+    if (!ignored_feature->lv->segments[i].nodes)
       {
  for (j = 0; j < i; ++j)
-  grub_free (cache->lv->segments[j].nodes);
- grub_free (cache->lv->segments);
- cache->lv->segments = NULL;
- grub_lvm_free_cache_lvs (cache_lvs);
+  grub_free (ignored_feature->lv->segments[j].nodes);
+ grub_free (ignored_feature->lv->segments);
+ ignored_feature->lv->segments = NULL;
+ grub_lvm_free_ignored_feature_lvs (ignored_feature_lvs);
  goto fail4;
       }
-    grub_memcpy (cache->lv->segments[i].nodes, nodes, node_count * sizeof
(*nodes));
+    grub_memcpy (ignored_feature->lv->segments[i].nodes, nodes, node_count
* sizeof (*nodes));
   }

- if (cache->lv->segments)
+ if (ignored_feature->lv->segments)
   {
-    cache->lv->segment_count = lv->segment_count;
-    cache->lv->vg = vg;
-    cache->lv->next = vg->lvs;
-    vg->lvs = cache->lv;
-    cache->lv = NULL;
+    ignored_feature->lv->segment_count = lv->segment_count;
+    ignored_feature->lv->vg = vg;
+    ignored_feature->lv->next = vg->lvs;
+    vg->lvs = ignored_feature->lv;
+    ignored_feature->lv = NULL;
   }
       }
   }
       }

-      grub_lvm_free_cache_lvs (cache_lvs);
+  grub_lvm_free_ignored_feature_lvs (ignored_feature_lvs);
       if (grub_diskfilter_vg_register (vg))
  goto fail4;
     }
-- 
2.39.5

--000000000000551ab70628b91c37
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">This patch isn&#39;t necessary by itself, but when combine=
d with the next two patchs it enhances readability as ignored_features_lv i=
s then used for multiple types of extra LV&#39;s, not just cache LV&#39;s<b=
r><br>Signed-off-by: Patrick Plenefisch &lt;<a href=3D"mailto:simonpatp@gma=
il.com">simonpatp@gmail.com</a>&gt;<br>Reviewed-by: Daniel Kiper &lt;<a hre=
f=3D"mailto:daniel.kiper@oracle.com">daniel.kiper@oracle.com</a>&gt;<br>---=
<br>=C2=A0grub-core/disk/lvm.c | 176 +++++++++++++++++++++-----------------=
-----<br>=C2=A01 file changed, 88 insertions(+), 88 deletions(-)<br><br>dif=
f --git a/grub-core/disk/lvm.c b/grub-core/disk/lvm.c<br>index 0c32c95f9..3=
6023279f 100644<br>--- a/grub-core/disk/lvm.c<br>+++ b/grub-core/disk/lvm.c=
<br>@@ -34,12 +34,12 @@<br>=C2=A0<br>=C2=A0GRUB_MOD_LICENSE (&quot;GPLv3+&q=
uot;);<br>=C2=A0<br>-struct cache_lv<br>+struct ignored_feature_lv<br>=C2=
=A0{<br>=C2=A0 =C2=A0struct grub_diskfilter_lv *lv;<br>=C2=A0 =C2=A0char *c=
ache_pool;<br>=C2=A0 =C2=A0char *origin;<br>- =C2=A0struct cache_lv *next;<=
br>+ =C2=A0struct ignored_feature_lv *next;<br>=C2=A0};<br>=C2=A0<br>=C2=A0=
=0C<br>@@ -105,30 +105,30 @@ grub_lvm_check_flag (const char *p, const char=
 *str, const char *flag)<br>=C2=A0}<br>=C2=A0<br>=C2=A0static void<br>-grub=
_lvm_free_cache_lvs (struct cache_lv *cache_lvs)<br>+grub_lvm_free_ignored_=
feature_lvs (struct ignored_feature_lv *ignored_feature_lvs)<br>=C2=A0{<br>=
- =C2=A0struct cache_lv *cache;<br>+ =C2=A0struct ignored_feature_lv *ignor=
ed_feature;<br>=C2=A0<br>- =C2=A0while ((cache =3D cache_lvs))<br>+ =C2=A0w=
hile ((ignored_feature =3D ignored_feature_lvs))<br>=C2=A0 =C2=A0 =C2=A0{<b=
r>- =C2=A0 =C2=A0 =C2=A0cache_lvs =3D cache_lvs-&gt;next;<br>+ =C2=A0 =C2=
=A0 =C2=A0ignored_feature_lvs =3D ignored_feature_lvs-&gt;next;<br>=C2=A0<b=
r>- =C2=A0 =C2=A0 =C2=A0if (cache-&gt;lv)<br>+ =C2=A0 =C2=A0 =C2=A0if (igno=
red_feature-&gt;lv)<br>=C2=A0	{<br>=C2=A0	 =C2=A0unsigned int i;<br>=C2=A0<=
br>-	 =C2=A0for (i =3D 0; i &lt; cache-&gt;lv-&gt;segment_count; ++i)<br>-	=
 =C2=A0 =C2=A0if (cache-&gt;lv-&gt;segments)<br>-	 =C2=A0 =C2=A0 =C2=A0grub=
_free (cache-&gt;lv-&gt;segments[i].nodes);<br>-	 =C2=A0grub_free (cache-&g=
t;lv-&gt;segments);<br>-	 =C2=A0grub_free (cache-&gt;lv-&gt;fullname);<br>-=
	 =C2=A0grub_free (cache-&gt;lv-&gt;idname);<br>-	 =C2=A0grub_free (cache-&=
gt;lv-&gt;name);<br>+	 =C2=A0for (i =3D 0; i &lt; ignored_feature-&gt;lv-&g=
t;segment_count; ++i)<br>+	 =C2=A0 =C2=A0if (ignored_feature-&gt;lv-&gt;seg=
ments)<br>+	 =C2=A0 =C2=A0 =C2=A0grub_free (ignored_feature-&gt;lv-&gt;segm=
ents[i].nodes);<br>+	 =C2=A0grub_free (ignored_feature-&gt;lv-&gt;segments)=
;<br>+	 =C2=A0grub_free (ignored_feature-&gt;lv-&gt;fullname);<br>+	 =C2=A0=
grub_free (ignored_feature-&gt;lv-&gt;idname);<br>+	 =C2=A0grub_free (ignor=
ed_feature-&gt;lv-&gt;name);<br>=C2=A0	}<br>- =C2=A0 =C2=A0 =C2=A0grub_free=
 (cache-&gt;lv);<br>- =C2=A0 =C2=A0 =C2=A0grub_free (cache-&gt;origin);<br>=
- =C2=A0 =C2=A0 =C2=A0grub_free (cache-&gt;cache_pool);<br>- =C2=A0 =C2=A0 =
=C2=A0grub_free (cache);<br>+ =C2=A0 =C2=A0 =C2=A0grub_free (ignored_featur=
e-&gt;lv);<br>+ =C2=A0 =C2=A0 =C2=A0grub_free (ignored_feature-&gt;origin);=
<br>+ =C2=A0 =C2=A0 =C2=A0grub_free (ignored_feature-&gt;cache_pool);<br>+ =
=C2=A0 =C2=A0 =C2=A0grub_free (ignored_feature);<br>=C2=A0 =C2=A0 =C2=A0}<b=
r>=C2=A0}<br>=C2=A0<br>@@ -325,7 +325,7 @@ grub_lvm_detect (grub_disk_t dis=
k,<br>=C2=A0<br>=C2=A0 =C2=A0if (! vg)<br>=C2=A0 =C2=A0 =C2=A0{<br>- =C2=A0=
 =C2=A0 =C2=A0struct cache_lv *cache_lvs =3D NULL;<br>+ =C2=A0 =C2=A0 =C2=
=A0struct ignored_feature_lv *ignored_feature_lvs =3D NULL;<br>=C2=A0<br>=
=C2=A0 =C2=A0 =C2=A0 =C2=A0/* First time we see this volume group. We&#39;v=
e to create the<br>=C2=A0	 whole volume group structure. */<br>@@ -810,105 =
+810,105 @@ grub_lvm_detect (grub_disk_t disk,<br>=C2=A0		 =C2=A0else if (g=
rub_memcmp (p, &quot;cache\&quot;&quot;,<br>=C2=A0				 =C2=A0 sizeof (&quot=
;cache\&quot;&quot;) - 1) =3D=3D 0)<br>=C2=A0		 =C2=A0 =C2=A0{<br>-		 =C2=
=A0 =C2=A0 =C2=A0struct cache_lv *cache =3D NULL;<br>+		 =C2=A0 =C2=A0 =C2=
=A0struct ignored_feature_lv *ignored_feature =3D NULL;<br>=C2=A0<br>=C2=A0=
		 =C2=A0 =C2=A0 =C2=A0char *p2, *p3;<br>=C2=A0		 =C2=A0 =C2=A0 =C2=A0grub_=
size_t sz;<br>=C2=A0<br>-		 =C2=A0 =C2=A0 =C2=A0cache =3D grub_zalloc (size=
of (*cache));<br>-		 =C2=A0 =C2=A0 =C2=A0if (!cache)<br>-			goto cache_lv_f=
ail;<br>-		 =C2=A0 =C2=A0 =C2=A0cache-&gt;lv =3D grub_zalloc (sizeof (*cach=
e-&gt;lv));<br>-		 =C2=A0 =C2=A0 =C2=A0if (!cache-&gt;lv)<br>-			goto cache=
_lv_fail;<br>-		 =C2=A0 =C2=A0 =C2=A0grub_memcpy (cache-&gt;lv, lv, sizeof =
(*cache-&gt;lv));<br>+		 =C2=A0 =C2=A0 =C2=A0ignored_feature =3D grub_zallo=
c (sizeof (*ignored_feature));<br>+		 =C2=A0 =C2=A0 =C2=A0if (!ignored_feat=
ure)<br>+			goto ignored_feature_lv_fail;<br>+		 =C2=A0 =C2=A0 =C2=A0ignore=
d_feature-&gt;lv =3D grub_zalloc (sizeof (*ignored_feature-&gt;lv));<br>+		=
 =C2=A0 =C2=A0 =C2=A0if (!ignored_feature-&gt;lv)<br>+			goto ignored_featu=
re_lv_fail;<br>+		 =C2=A0 =C2=A0 =C2=A0grub_memcpy (ignored_feature-&gt;lv,=
 lv, sizeof (*ignored_feature-&gt;lv));<br>=C2=A0<br>=C2=A0		 =C2=A0 =C2=A0=
 =C2=A0if (lv-&gt;fullname)<br>=C2=A0			{<br>-			 =C2=A0cache-&gt;lv-&gt;fu=
llname =3D grub_strdup (lv-&gt;fullname);<br>-			 =C2=A0if (!cache-&gt;lv-&=
gt;fullname)<br>-			 =C2=A0 =C2=A0goto cache_lv_fail;<br>+			 =C2=A0ignored=
_feature-&gt;lv-&gt;fullname =3D grub_strdup (lv-&gt;fullname);<br>+			 =C2=
=A0if (!ignored_feature-&gt;lv-&gt;fullname)<br>+			 =C2=A0 =C2=A0goto igno=
red_feature_lv_fail;<br>=C2=A0			}<br>=C2=A0		 =C2=A0 =C2=A0 =C2=A0if (lv-&=
gt;idname)<br>=C2=A0			{<br>-			 =C2=A0cache-&gt;lv-&gt;idname =3D grub_str=
dup (lv-&gt;idname);<br>-			 =C2=A0if (!cache-&gt;lv-&gt;idname)<br>-			 =
=C2=A0 =C2=A0goto cache_lv_fail;<br>+			 =C2=A0ignored_feature-&gt;lv-&gt;i=
dname =3D grub_strdup (lv-&gt;idname);<br>+			 =C2=A0if (!ignored_feature-&=
gt;lv-&gt;idname)<br>+			 =C2=A0 =C2=A0goto ignored_feature_lv_fail;<br>=C2=
=A0			}<br>=C2=A0		 =C2=A0 =C2=A0 =C2=A0if (lv-&gt;name)<br>=C2=A0			{<br>-=
			 =C2=A0cache-&gt;lv-&gt;name =3D grub_strdup (lv-&gt;name);<br>-			 =C2=
=A0if (!cache-&gt;lv-&gt;name)<br>-			 =C2=A0 =C2=A0goto cache_lv_fail;<br>=
+			 =C2=A0ignored_feature-&gt;lv-&gt;name =3D grub_strdup (lv-&gt;name);<b=
r>+			 =C2=A0if (!ignored_feature-&gt;lv-&gt;name)<br>+			 =C2=A0 =C2=A0got=
o ignored_feature_lv_fail;<br>=C2=A0			}<br>=C2=A0<br>=C2=A0		 =C2=A0 =C2=
=A0 =C2=A0skip_lv =3D 1;<br>=C2=A0<br>=C2=A0		 =C2=A0 =C2=A0 =C2=A0p2 =3D g=
rub_strstr (p, &quot;cache_pool =3D \&quot;&quot;);<br>=C2=A0		 =C2=A0 =C2=
=A0 =C2=A0if (!p2)<br>-			goto cache_lv_fail;<br>+			goto ignored_feature_l=
v_fail;<br>=C2=A0<br>=C2=A0		 =C2=A0 =C2=A0 =C2=A0p2 =3D grub_strchr (p2, &=
#39;&quot;&#39;);<br>=C2=A0		 =C2=A0 =C2=A0 =C2=A0if (!p2)<br>-			goto cach=
e_lv_fail;<br>+			goto ignored_feature_lv_fail;<br>=C2=A0<br>=C2=A0		 =C2=
=A0 =C2=A0 =C2=A0p3 =3D ++p2;<br>=C2=A0		 =C2=A0 =C2=A0 =C2=A0if (p3 =3D=3D=
 mda_end)<br>-			goto cache_lv_fail;<br>+			goto ignored_feature_lv_fail;<b=
r>=C2=A0		 =C2=A0 =C2=A0 =C2=A0p3 =3D grub_strchr (p3, &#39;&quot;&#39;);<b=
r>=C2=A0		 =C2=A0 =C2=A0 =C2=A0if (!p3)<br>-			goto cache_lv_fail;<br>+			g=
oto ignored_feature_lv_fail;<br>=C2=A0<br>=C2=A0		 =C2=A0 =C2=A0 =C2=A0sz =
=3D p3 - p2;<br>=C2=A0<br>-		 =C2=A0 =C2=A0 =C2=A0cache-&gt;cache_pool =3D =
grub_malloc (sz + 1);<br>-		 =C2=A0 =C2=A0 =C2=A0if (!cache-&gt;cache_pool)=
<br>-			goto cache_lv_fail;<br>-		 =C2=A0 =C2=A0 =C2=A0grub_memcpy (cache-&=
gt;cache_pool, p2, sz);<br>-		 =C2=A0 =C2=A0 =C2=A0cache-&gt;cache_pool[sz]=
 =3D &#39;\0&#39;;<br>+		 =C2=A0 =C2=A0 =C2=A0ignored_feature-&gt;cache_poo=
l =3D grub_malloc (sz + 1);<br>+		 =C2=A0 =C2=A0 =C2=A0if (!ignored_feature=
-&gt;cache_pool)<br>+			goto ignored_feature_lv_fail;<br>+		 =C2=A0 =C2=A0 =
=C2=A0grub_memcpy (ignored_feature-&gt;cache_pool, p2, sz);<br>+		 =C2=A0 =
=C2=A0 =C2=A0ignored_feature-&gt;cache_pool[sz] =3D &#39;\0&#39;;<br>=C2=A0=
<br>=C2=A0		 =C2=A0 =C2=A0 =C2=A0p2 =3D grub_strstr (p, &quot;origin =3D \&=
quot;&quot;);<br>=C2=A0		 =C2=A0 =C2=A0 =C2=A0if (!p2)<br>-			goto cache_lv=
_fail;<br>+			goto ignored_feature_lv_fail;<br>=C2=A0<br>=C2=A0		 =C2=A0 =
=C2=A0 =C2=A0p2 =3D grub_strchr (p2, &#39;&quot;&#39;);<br>=C2=A0		 =C2=A0 =
=C2=A0 =C2=A0if (!p2)<br>-			goto cache_lv_fail;<br>+			goto ignored_featur=
e_lv_fail;<br>=C2=A0<br>=C2=A0		 =C2=A0 =C2=A0 =C2=A0p3 =3D ++p2;<br>=C2=A0=
		 =C2=A0 =C2=A0 =C2=A0if (p3 =3D=3D mda_end)<br>-			goto cache_lv_fail;<br=
>+			goto ignored_feature_lv_fail;<br>=C2=A0		 =C2=A0 =C2=A0 =C2=A0p3 =3D g=
rub_strchr (p3, &#39;&quot;&#39;);<br>=C2=A0		 =C2=A0 =C2=A0 =C2=A0if (!p3)=
<br>-			goto cache_lv_fail;<br>+			goto ignored_feature_lv_fail;<br>=C2=A0<=
br>=C2=A0		 =C2=A0 =C2=A0 =C2=A0sz =3D p3 - p2;<br>=C2=A0<br>-		 =C2=A0 =C2=
=A0 =C2=A0cache-&gt;origin =3D grub_malloc (sz + 1);<br>-		 =C2=A0 =C2=A0 =
=C2=A0if (!cache-&gt;origin)<br>-			goto cache_lv_fail;<br>-		 =C2=A0 =C2=
=A0 =C2=A0grub_memcpy (cache-&gt;origin, p2, sz);<br>-		 =C2=A0 =C2=A0 =C2=
=A0cache-&gt;origin[sz] =3D &#39;\0&#39;;<br>+		 =C2=A0 =C2=A0 =C2=A0ignore=
d_feature-&gt;origin =3D grub_malloc (sz + 1);<br>+		 =C2=A0 =C2=A0 =C2=A0i=
f (!ignored_feature-&gt;origin)<br>+			goto ignored_feature_lv_fail;<br>+		=
 =C2=A0 =C2=A0 =C2=A0grub_memcpy (ignored_feature-&gt;origin, p2, sz);<br>+=
		 =C2=A0 =C2=A0 =C2=A0ignored_feature-&gt;origin[sz] =3D &#39;\0&#39;;<br>=
=C2=A0<br>-		 =C2=A0 =C2=A0 =C2=A0cache-&gt;next =3D cache_lvs;<br>-		 =C2=
=A0 =C2=A0 =C2=A0cache_lvs =3D cache;<br>+		 =C2=A0 =C2=A0 =C2=A0ignored_fe=
ature-&gt;next =3D ignored_feature_lvs;<br>+		 =C2=A0 =C2=A0 =C2=A0ignored_=
feature_lvs =3D ignored_feature;<br>=C2=A0		 =C2=A0 =C2=A0 =C2=A0break;<br>=
=C2=A0<br>-		 =C2=A0 =C2=A0cache_lv_fail:<br>-		 =C2=A0 =C2=A0 =C2=A0if (ca=
che)<br>+		 =C2=A0 =C2=A0ignored_feature_lv_fail:<br>+		 =C2=A0 =C2=A0 =C2=
=A0if (ignored_feature)<br>=C2=A0			{<br>-			 =C2=A0grub_free (cache-&gt;or=
igin);<br>-			 =C2=A0grub_free (cache-&gt;cache_pool);<br>-			 =C2=A0if (ca=
che-&gt;lv)<br>+			 =C2=A0grub_free (ignored_feature-&gt;origin);<br>+			 =
=C2=A0grub_free (ignored_feature-&gt;cache_pool);<br>+			 =C2=A0if (ignored=
_feature-&gt;lv)<br>=C2=A0			 =C2=A0 =C2=A0{<br>-			 =C2=A0 =C2=A0 =C2=A0gr=
ub_free (cache-&gt;lv-&gt;fullname);<br>-			 =C2=A0 =C2=A0 =C2=A0grub_free =
(cache-&gt;lv-&gt;idname);<br>-			 =C2=A0 =C2=A0 =C2=A0grub_free (cache-&gt=
;lv-&gt;name);<br>+			 =C2=A0 =C2=A0 =C2=A0grub_free (ignored_feature-&gt;l=
v-&gt;fullname);<br>+			 =C2=A0 =C2=A0 =C2=A0grub_free (ignored_feature-&gt=
;lv-&gt;idname);<br>+			 =C2=A0 =C2=A0 =C2=A0grub_free (ignored_feature-&gt=
;lv-&gt;name);<br>=C2=A0			 =C2=A0 =C2=A0}<br>-			 =C2=A0grub_free (cache-&=
gt;lv);<br>-			 =C2=A0grub_free (cache);<br>+			 =C2=A0grub_free (ignored_f=
eature-&gt;lv);<br>+			 =C2=A0grub_free (ignored_feature);<br>=C2=A0			}<br=
>-		 =C2=A0 =C2=A0 =C2=A0grub_lvm_free_cache_lvs (cache_lvs);<br>+		 =C2=A0=
 =C2=A0 =C2=A0grub_lvm_free_ignored_feature_lvs (ignored_feature_lvs);<br>=
=C2=A0		 =C2=A0 =C2=A0 =C2=A0goto fail4;<br>=C2=A0		 =C2=A0 =C2=A0}<br>=C2=
=A0		 =C2=A0else<br>@@ -993,56 +993,56 @@ grub_lvm_detect (grub_disk_t disk=
,<br>=C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>=C2=A0<br>=C2=A0 =C2=A0 =C2=A0 =C2=A0{=
<br>-	struct cache_lv *cache;<br>+	struct ignored_feature_lv *ignored_featu=
re;<br>=C2=A0<br>-	for (cache =3D cache_lvs; cache; cache =3D cache-&gt;nex=
t)<br>+	for (ignored_feature =3D ignored_feature_lvs; ignored_feature; igno=
red_feature =3D ignored_feature-&gt;next)<br>=C2=A0	 =C2=A0{<br>=C2=A0	 =C2=
=A0 =C2=A0struct grub_diskfilter_lv *lv;<br>=C2=A0<br>=C2=A0	 =C2=A0 =C2=A0=
for (lv =3D vg-&gt;lvs; lv; lv =3D lv-&gt;next)<br>-	 =C2=A0 =C2=A0 =C2=A0i=
f (grub_strcmp (lv-&gt;name, cache-&gt;origin) =3D=3D 0)<br>+	 =C2=A0 =C2=
=A0 =C2=A0if (grub_strcmp (lv-&gt;name, ignored_feature-&gt;origin) =3D=3D =
0)<br>=C2=A0		break;<br>=C2=A0	 =C2=A0 =C2=A0if (lv)<br>=C2=A0	 =C2=A0 =C2=
=A0 =C2=A0{<br>-		cache-&gt;lv-&gt;segments =3D grub_calloc (lv-&gt;segment=
_count, sizeof (*lv-&gt;segments));<br>-		if (!cache-&gt;lv-&gt;segments)<b=
r>+		ignored_feature-&gt;lv-&gt;segments =3D grub_calloc (lv-&gt;segment_co=
unt, sizeof (*lv-&gt;segments));<br>+		if (!ignored_feature-&gt;lv-&gt;segm=
ents)<br>=C2=A0		 =C2=A0{<br>-		 =C2=A0 =C2=A0grub_lvm_free_cache_lvs (cach=
e_lvs);<br>+		 =C2=A0 =C2=A0grub_lvm_free_ignored_feature_lvs (ignored_feat=
ure_lvs);<br>=C2=A0		 =C2=A0 =C2=A0goto fail4;<br>=C2=A0		 =C2=A0}<br>-		gr=
ub_memcpy (cache-&gt;lv-&gt;segments, lv-&gt;segments, lv-&gt;segment_count=
 * sizeof (*lv-&gt;segments));<br>+		grub_memcpy (ignored_feature-&gt;lv-&g=
t;segments, lv-&gt;segments, lv-&gt;segment_count * sizeof (*lv-&gt;segment=
s));<br>=C2=A0<br>=C2=A0		for (i =3D 0; i &lt; lv-&gt;segment_count; ++i)<b=
r>=C2=A0		 =C2=A0{<br>=C2=A0		 =C2=A0 =C2=A0struct grub_diskfilter_node *no=
des =3D lv-&gt;segments[i].nodes;<br>=C2=A0		 =C2=A0 =C2=A0grub_size_t node=
_count =3D lv-&gt;segments[i].node_count;<br>=C2=A0<br>-		 =C2=A0 =C2=A0cac=
he-&gt;lv-&gt;segments[i].nodes =3D grub_calloc (node_count, sizeof (*nodes=
));<br>-		 =C2=A0 =C2=A0if (!cache-&gt;lv-&gt;segments[i].nodes)<br>+		 =C2=
=A0 =C2=A0ignored_feature-&gt;lv-&gt;segments[i].nodes =3D grub_calloc (nod=
e_count, sizeof (*nodes));<br>+		 =C2=A0 =C2=A0if (!ignored_feature-&gt;lv-=
&gt;segments[i].nodes)<br>=C2=A0		 =C2=A0 =C2=A0 =C2=A0{<br>=C2=A0			for (j=
 =3D 0; j &lt; i; ++j)<br>-			 =C2=A0grub_free (cache-&gt;lv-&gt;segments[j=
].nodes);<br>-			grub_free (cache-&gt;lv-&gt;segments);<br>-			cache-&gt;lv=
-&gt;segments =3D NULL;<br>-			grub_lvm_free_cache_lvs (cache_lvs);<br>+			=
 =C2=A0grub_free (ignored_feature-&gt;lv-&gt;segments[j].nodes);<br>+			gru=
b_free (ignored_feature-&gt;lv-&gt;segments);<br>+			ignored_feature-&gt;lv=
-&gt;segments =3D NULL;<br>+			grub_lvm_free_ignored_feature_lvs (ignored_f=
eature_lvs);<br>=C2=A0			goto fail4;<br>=C2=A0		 =C2=A0 =C2=A0 =C2=A0}<br>-=
		 =C2=A0 =C2=A0grub_memcpy (cache-&gt;lv-&gt;segments[i].nodes, nodes, nod=
e_count * sizeof (*nodes));<br>+		 =C2=A0 =C2=A0grub_memcpy (ignored_featur=
e-&gt;lv-&gt;segments[i].nodes, nodes, node_count * sizeof (*nodes));<br>=
=C2=A0		 =C2=A0}<br>=C2=A0<br>-		if (cache-&gt;lv-&gt;segments)<br>+		if (i=
gnored_feature-&gt;lv-&gt;segments)<br>=C2=A0		 =C2=A0{<br>-		 =C2=A0 =C2=
=A0cache-&gt;lv-&gt;segment_count =3D lv-&gt;segment_count;<br>-		 =C2=A0 =
=C2=A0cache-&gt;lv-&gt;vg =3D vg;<br>-		 =C2=A0 =C2=A0cache-&gt;lv-&gt;next=
 =3D vg-&gt;lvs;<br>-		 =C2=A0 =C2=A0vg-&gt;lvs =3D cache-&gt;lv;<br>-		 =
=C2=A0 =C2=A0cache-&gt;lv =3D NULL;<br>+		 =C2=A0 =C2=A0ignored_feature-&gt=
;lv-&gt;segment_count =3D lv-&gt;segment_count;<br>+		 =C2=A0 =C2=A0ignored=
_feature-&gt;lv-&gt;vg =3D vg;<br>+		 =C2=A0 =C2=A0ignored_feature-&gt;lv-&=
gt;next =3D vg-&gt;lvs;<br>+		 =C2=A0 =C2=A0vg-&gt;lvs =3D ignored_feature-=
&gt;lv;<br>+		 =C2=A0 =C2=A0ignored_feature-&gt;lv =3D NULL;<br>=C2=A0		 =
=C2=A0}<br>=C2=A0	 =C2=A0 =C2=A0 =C2=A0}<br>=C2=A0	 =C2=A0}<br>=C2=A0 =C2=
=A0 =C2=A0 =C2=A0}<br>=C2=A0<br>- =C2=A0 =C2=A0 =C2=A0grub_lvm_free_cache_l=
vs (cache_lvs);<br>+	 =C2=A0grub_lvm_free_ignored_feature_lvs (ignored_feat=
ure_lvs);<br>=C2=A0 =C2=A0 =C2=A0 =C2=A0if (grub_diskfilter_vg_register (vg=
))<br>=C2=A0	goto fail4;<br>=C2=A0 =C2=A0 =C2=A0}<br>-- <br>2.39.5<br><br><=
br></div>

--000000000000551ab70628b91c37--

--000000000000551ab90628b91c39
Content-Type: text/x-patch; charset="US-ASCII"; 
	name="0001-disk-lvm-Make-cache_lv-more-generic-as-ignored_featu.patch"
Content-Disposition: attachment; 
	filename="0001-disk-lvm-Make-cache_lv-more-generic-as-ignored_featu.patch"
Content-Transfer-Encoding: base64
Content-ID: <f_m4ezqn4h0>
X-Attachment-Id: f_m4ezqn4h0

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
--000000000000551ab90628b91c39
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--000000000000551ab90628b91c39--

