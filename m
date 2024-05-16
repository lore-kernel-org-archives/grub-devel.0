Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 2B0A2C25B78
	for <grub-devel@archiver.kernel.org>; Thu, 16 May 2024 19:38:55 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1s7gw0-0004hx-5Q; Thu, 16 May 2024 15:38:36 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <simonpatp@gmail.com>)
 id 1s7gvy-0004hZ-Vd
 for grub-devel@gnu.org; Thu, 16 May 2024 15:38:34 -0400
Received: from mail-lj1-x22f.google.com ([2a00:1450:4864:20::22f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <simonpatp@gmail.com>)
 id 1s7gvv-0008HR-II
 for grub-devel@gnu.org; Thu, 16 May 2024 15:38:33 -0400
Received: by mail-lj1-x22f.google.com with SMTP id
 38308e7fff4ca-2e0a34b2899so16641411fa.3
 for <grub-devel@gnu.org>; Thu, 16 May 2024 12:38:30 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1715888309; x=1716493109; darn=gnu.org;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :from:to:cc:subject:date:message-id:reply-to;
 bh=mdWraqnfB9UGO2fPI6pYemu7jqMq4C/oD+1Pw5VDLjU=;
 b=Ik1qwH1U6Ax5VU2etUHHL+qOR3kAarZMgf/zxJQ6AUk7mibA+AgTzZgdT0pc/cs+yz
 KFWGyrveAHpukLK11YC8JsUngfdIFbLyFrWq2639GQ7qqOTf2bB9T8XUd9lwYXJceqq+
 ovuhq/0uX4aKVK9R+yWdKRgL1S+ZCxkwHRPcSYukMImI2xKeOzvhjEh5AXyj7LOU3e9m
 MZ1JK1fpL8eEbP9pMSYJCVzuEge56gcXEKrVkKY4fGAvBLkTGuhKvC5K271gnuXMttSF
 H+JmIe+rz6HoyCwATu13UxqIsU9xzCLZGu/+iJLwXiJD/3p7cE9f15PXGrAzCmNCkuk1
 NlOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1715888309; x=1716493109;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=mdWraqnfB9UGO2fPI6pYemu7jqMq4C/oD+1Pw5VDLjU=;
 b=XQD2V6GzO5E+az+aP0iwUOKG9drCLHB+9QGSUSUjMNPFTqHX4YJEV/mVMDlcMl4e4I
 B+Mc6O1cK73e2rWlQ0Ybip02b8UzcMkRTyT0WW1pS37eJBKqpjx50IWjgeikbN3Um4un
 bEUfrZ4CCvhQ7oX282OFo/rk+QxdYpcIir4/93NGEdmbhfa3GFRMiPw3+43q0yvjlZbW
 DieS4fOZY83a+YUhO6wwbZGPrd2tcqIrvk7A4I4mFY9qWzv94RPbrywOsNZT/Ju4s5iA
 fom29lfJ5ShOXKRgHqawwi62uem2kc6tnTfpXhlp9h3lQ1kHY3ss9U3rL9q6iCEIshMO
 6pMA==
X-Gm-Message-State: AOJu0YzVm33MigSXKJGOapT+0LyKnPRnJranY7RgakHp6uk7qfVCr+HJ
 jIbjHuGnHEL6whTmNbVAh3YiWOIG7ZLgB0Usth4twCXsiMQw5f+W1ahATiadCMc1Sq5m1YxZCbI
 xDmkHP7n1OTfGLCbgli+AsqqF+5VMbg==
X-Google-Smtp-Source: AGHT+IEDRDehev/MAARpFUnQAL3JPeiR17MF7glirz5voCC12sCom/uljGLE1gHJMy3GP9U0+5yqLbpzzzQ3FB7HgQk=
X-Received: by 2002:a2e:7d09:0:b0:2e2:1647:f671 with SMTP id
 38308e7fff4ca-2e5205c817emr166803771fa.47.1715888308573; Thu, 16 May 2024
 12:38:28 -0700 (PDT)
MIME-Version: 1.0
References: <CAOCpoWcobwPuYQJyRAAunncTOXb0b-VW2zaxtBnCn4aWKXLSRg@mail.gmail.com>
In-Reply-To: <CAOCpoWcobwPuYQJyRAAunncTOXb0b-VW2zaxtBnCn4aWKXLSRg@mail.gmail.com>
From: Patrick Plenefisch <simonpatp@gmail.com>
Date: Thu, 16 May 2024 15:38:17 -0400
Message-ID: <CAOCpoWe0OzaoUp2wAfKSsttxi4xo9YnXWg8RUc4bACUHF-Bwqw@mail.gmail.com>
Subject: Re: [PATCH 2/2 v2] LVM Cachevol and Integrity volumes break entire
 LVM VG
To: The development of GNU GRUB <grub-devel@gnu.org>,
 Daniel Kiper <dkiper@net-space.pl>
Received-SPF: pass client-ip=2a00:1450:4864:20::22f;
 envelope-from=simonpatp@gmail.com; helo=mail-lj1-x22f.google.com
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
Content-Type: multipart/mixed; boundary="===============8160034471459865497=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============8160034471459865497==
Content-Type: multipart/alternative; boundary="0000000000001b5f9f061897613e"

--0000000000001b5f9f061897613e
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Daniel,

I haven't heard any update about my patch from you since early February. Is
there anything I need to do or is this good to go? I'm not too familiar
with actually submitting patches to mailing-list based development, so let
me know if everything is all set or I need to do something else.

Thanks,
Patrick


On Fri, Apr 26, 2024 at 9:00=E2=80=AFPM Patrick Plenefisch <simonpatp@gmail=
.com>
wrote:

> From 8cfb6dbb011d3773b90a3cbb8561616a2fb5955f Mon Sep 17 00:00:00 2001
> From: Patrick Plenefisch <simonpatp@gmail.com>
> Date: Sun, 18 Feb 2024 18:36:05 -0500
> Subject: [PATCH 2/2] lvm: Add support for cachevol and integrity lv
>
> lv matching must be done after processing, as integrity
> volumes may have several levels that the segments must be
> shifted through
>
> pv matching must be completely finished before validating a
> volume, otherwise referenced raid stripes may not have pv
> data applied yet
>
> Signed-off-by: Patrick Plenefisch <simonpatp@gmail.com>
> ---
>  grub-core/disk/diskfilter.c |  6 ++-
>  grub-core/disk/lvm.c        | 83 +++++++++++++++++++++++--------------
>  2 files changed, 56 insertions(+), 33 deletions(-)
>
> diff --git a/grub-core/disk/diskfilter.c b/grub-core/disk/diskfilter.c
> index 21e239511..dc3bd943b 100644
> --- a/grub-core/disk/diskfilter.c
> +++ b/grub-core/disk/diskfilter.c
> @@ -966,8 +966,6 @@ grub_diskfilter_vg_register (struct grub_diskfilter_v=
g
> *vg)
>
>    for (lv =3D vg->lvs; lv; lv =3D lv->next)
>      {
> -      grub_err_t err;
> -
>        /* RAID 1 and single-disk RAID 0 don't use a chunksize but code
>           assumes one so set one. */
>        for (i =3D 0; i < lv->segment_count; i++)
> @@ -979,6 +977,10 @@ grub_diskfilter_vg_register (struct
> grub_diskfilter_vg *vg)
>        && lv->segments[i].stripe_size =3D=3D 0)
>      lv->segments[i].stripe_size =3D 64;
>   }
> +    }
> +  for (lv =3D vg->lvs; lv; lv =3D lv->next)
> +    {
> +      grub_err_t err;
>
>        err =3D validate_lv(lv);
>        if (err)
> diff --git a/grub-core/disk/lvm.c b/grub-core/disk/lvm.c
> index 10bc965a4..7615a507a 100644
> --- a/grub-core/disk/lvm.c
> +++ b/grub-core/disk/lvm.c
> @@ -805,13 +805,27 @@ grub_lvm_detect (grub_disk_t disk,
>    seg->nodes[seg->node_count - 1].name =3D tmp;
>   }
>      }
> +  /* Cache and integrity LVs have extra parts that
> +     we can ignore for our read-only access */
>    else if (grub_memcmp (p, "cache\"",
> -   sizeof ("cache\"") - 1) =3D=3D 0)
> +   sizeof ("cache\"") - 1) =3D=3D 0
> +   || grub_memcmp (p, "cache+CACHE_USES_CACHEVOL\"",
> +   sizeof ("cache+CACHE_USES_CACHEVOL\"") - 1) =3D=3D 0
> +   || grub_memcmp (p, "integrity\"",
> +   sizeof ("integrity\"") - 1) =3D=3D 0)
>      {
>        struct ignored_feature_lv *ignored_feature =3D NULL;
>
>        char *p2, *p3;
>        grub_size_t sz;
> +#ifdef GRUB_UTIL
> +      p2 =3D grub_strchr (p, '"');
> +      if (p2)
> + *p2 =3D 0;
> +      grub_util_info ("Ignoring extra metadata type '%s' for %s", p,
> lv->name);
> +      if (p2)
> + *p2 =3D'"';
> +#endif
>
>        ignored_feature =3D grub_zalloc (sizeof (*ignored_feature));
>        if (!ignored_feature)
> @@ -936,36 +950,6 @@ grub_lvm_detect (grub_disk_t disk,
>      }
>   }
>
> -      /* Match lvs.  */
> -      {
> - struct grub_diskfilter_lv *lv1;
> - struct grub_diskfilter_lv *lv2;
> - for (lv1 =3D vg->lvs; lv1; lv1 =3D lv1->next)
> -  for (i =3D 0; i < lv1->segment_count; i++)
> -    for (j =3D 0; j < lv1->segments[i].node_count; j++)
> -      {
> - if (vg->pvs)
> -  for (pv =3D vg->pvs; pv; pv =3D pv->next)
> -    {
> -      if (! grub_strcmp (pv->name,
> - lv1->segments[i].nodes[j].name))
> - {
> -  lv1->segments[i].nodes[j].pv =3D pv;
> -  break;
> - }
> -    }
> - if (lv1->segments[i].nodes[j].pv =3D=3D NULL)
> -  for (lv2 =3D vg->lvs; lv2; lv2 =3D lv2->next)
> -    {
> -      if (lv1 =3D=3D lv2)
> -        continue;
> -      if (grub_strcmp (lv2->name,
> -       lv1->segments[i].nodes[j].name) =3D=3D 0)
> - lv1->segments[i].nodes[j].lv =3D lv2;
> -    }
> -      }
> -
> -      }
>
>        {
>   struct ignored_feature_lv *ignored_feature;
> @@ -1014,9 +998,46 @@ grub_lvm_detect (grub_disk_t disk,
>      ignored_feature->lv =3D NULL;
>    }
>        }
> +  else
> +  {
> +
> +#ifdef GRUB_UTIL
> +      grub_util_info ("Couldn't find LVM part of ignored feature on
> %s", ignored_feature->origin);
> +#endif
> +  }
>    }
>        }
>
> +      /* Match lvs. Must be done after cache and integrity are found  */
> +      {
> + struct grub_diskfilter_lv *lv1;
> + struct grub_diskfilter_lv *lv2;
> + for (lv1 =3D vg->lvs; lv1; lv1 =3D lv1->next)
> +  for (i =3D 0; i < lv1->segment_count; i++)
> +    for (j =3D 0; j < lv1->segments[i].node_count; j++)
> +      {
> + if (vg->pvs)
> +  for (pv =3D vg->pvs; pv; pv =3D pv->next)
> +    {
> +      if (! grub_strcmp (pv->name,
> + lv1->segments[i].nodes[j].name))
> + {
> +  lv1->segments[i].nodes[j].pv =3D pv;
> +  break;
> + }
> +    }
> + if (lv1->segments[i].nodes[j].pv =3D=3D NULL)
> +  for (lv2 =3D vg->lvs; lv2; lv2 =3D lv2->next)
> +    {
> +      if (lv1 =3D=3D lv2)
> +        continue;
> +      if (grub_strcmp (lv2->name,
> +       lv1->segments[i].nodes[j].name) =3D=3D 0)
> + lv1->segments[i].nodes[j].lv =3D lv2;
> +    }
> +      }
> +      }
> +
>    grub_lvm_free_ignored_feature_lvs (ignored_feature_lvs);
>        if (grub_diskfilter_vg_register (vg))
>   goto fail4;
> --
> 2.39.2
>

--0000000000001b5f9f061897613e
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div>Daniel,</div><div><br></div><div>I haven&#39;t heard =
any update about my patch from you since early February. Is there anything =
I need to do or is this good to go? I&#39;m not too familiar with actually =
submitting patches to mailing-list based development, so let me know if eve=
rything is all set or I need to do something else.</div><div><br></div><div=
>Thanks,</div><div>Patrick<br></div></div><div dir=3D"ltr"><br></div><br><d=
iv class=3D"gmail_quote"><div dir=3D"ltr" class=3D"gmail_attr">On Fri, Apr =
26, 2024 at 9:00=E2=80=AFPM Patrick Plenefisch &lt;<a href=3D"mailto:simonp=
atp@gmail.com" target=3D"_blank">simonpatp@gmail.com</a>&gt; wrote:<br></di=
v><blockquote class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;borde=
r-left:1px solid rgb(204,204,204);padding-left:1ex">From 8cfb6dbb011d3773b9=
0a3cbb8561616a2fb5955f Mon Sep 17 00:00:00 2001<br>
From: Patrick Plenefisch &lt;<a href=3D"mailto:simonpatp@gmail.com" target=
=3D"_blank">simonpatp@gmail.com</a>&gt;<br>
Date: Sun, 18 Feb 2024 18:36:05 -0500<br>
Subject: [PATCH 2/2] lvm: Add support for cachevol and integrity lv<br>
<br>
lv matching must be done after processing, as integrity<br>
volumes may have several levels that the segments must be<br>
shifted through<br>
<br>
pv matching must be completely finished before validating a<br>
volume, otherwise referenced raid stripes may not have pv<br>
data applied yet<br>
<br>
Signed-off-by: Patrick Plenefisch &lt;<a href=3D"mailto:simonpatp@gmail.com=
" target=3D"_blank">simonpatp@gmail.com</a>&gt;<br>
---<br>
=C2=A0grub-core/disk/diskfilter.c |=C2=A0 6 ++-<br>
=C2=A0grub-core/disk/lvm.c=C2=A0 =C2=A0 =C2=A0 =C2=A0 | 83 ++++++++++++++++=
+++++++--------------<br>
=C2=A02 files changed, 56 insertions(+), 33 deletions(-)<br>
<br>
diff --git a/grub-core/disk/diskfilter.c b/grub-core/disk/diskfilter.c<br>
index 21e239511..dc3bd943b 100644<br>
--- a/grub-core/disk/diskfilter.c<br>
+++ b/grub-core/disk/diskfilter.c<br>
@@ -966,8 +966,6 @@ grub_diskfilter_vg_register (struct grub_diskfilter_vg =
*vg)<br>
<br>
=C2=A0 =C2=A0for (lv =3D vg-&gt;lvs; lv; lv =3D lv-&gt;next)<br>
=C2=A0 =C2=A0 =C2=A0{<br>
-=C2=A0 =C2=A0 =C2=A0 grub_err_t err;<br>
-<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0/* RAID 1 and single-disk RAID 0 don&#39;t use a=
 chunksize but code<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 assumes one so set one. */<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0for (i =3D 0; i &lt; lv-&gt;segment_count; i++)<=
br>
@@ -979,6 +977,10 @@ grub_diskfilter_vg_register (struct grub_diskfilter_vg=
 *vg)<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0&amp;&amp; lv-&gt;segments[i].stripe_size =3D=3D=
 0)<br>
=C2=A0 =C2=A0 =C2=A0lv-&gt;segments[i].stripe_size =3D 64;<br>
=C2=A0 }<br>
+=C2=A0 =C2=A0 }<br>
+=C2=A0 for (lv =3D vg-&gt;lvs; lv; lv =3D lv-&gt;next)<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 grub_err_t err;<br>
<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0err =3D validate_lv(lv);<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0if (err)<br>
diff --git a/grub-core/disk/lvm.c b/grub-core/disk/lvm.c<br>
index 10bc965a4..7615a507a 100644<br>
--- a/grub-core/disk/lvm.c<br>
+++ b/grub-core/disk/lvm.c<br>
@@ -805,13 +805,27 @@ grub_lvm_detect (grub_disk_t disk,<br>
=C2=A0 =C2=A0seg-&gt;nodes[seg-&gt;node_count - 1].name =3D tmp;<br>
=C2=A0 }<br>
=C2=A0 =C2=A0 =C2=A0}<br>
+=C2=A0 /* Cache and integrity LVs have extra parts that<br>
+=C2=A0 =C2=A0 =C2=A0we can ignore for our read-only access */<br>
=C2=A0 =C2=A0else if (grub_memcmp (p, &quot;cache\&quot;&quot;,<br>
-=C2=A0 =C2=A0sizeof (&quot;cache\&quot;&quot;) - 1) =3D=3D 0)<br>
+=C2=A0 =C2=A0sizeof (&quot;cache\&quot;&quot;) - 1) =3D=3D 0<br>
+=C2=A0 =C2=A0|| grub_memcmp (p, &quot;cache+CACHE_USES_CACHEVOL\&quot;&quo=
t;,<br>
+=C2=A0 =C2=A0sizeof (&quot;cache+CACHE_USES_CACHEVOL\&quot;&quot;) - 1) =
=3D=3D 0<br>
+=C2=A0 =C2=A0|| grub_memcmp (p, &quot;integrity\&quot;&quot;,<br>
+=C2=A0 =C2=A0sizeof (&quot;integrity\&quot;&quot;) - 1) =3D=3D 0)<br>
=C2=A0 =C2=A0 =C2=A0{<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0struct ignored_feature_lv *ignored_feature =3D N=
ULL;<br>
<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0char *p2, *p3;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0grub_size_t sz;<br>
+#ifdef GRUB_UTIL<br>
+=C2=A0 =C2=A0 =C2=A0 p2 =3D grub_strchr (p, &#39;&quot;&#39;);<br>
+=C2=A0 =C2=A0 =C2=A0 if (p2)<br>
+ *p2 =3D 0;<br>
+=C2=A0 =C2=A0 =C2=A0 grub_util_info (&quot;Ignoring extra metadata type &#=
39;%s&#39; for %s&quot;, p, lv-&gt;name);<br>
+=C2=A0 =C2=A0 =C2=A0 if (p2)<br>
+ *p2 =3D&#39;&quot;&#39;;<br>
+#endif<br>
<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0ignored_feature =3D grub_zalloc (sizeof (*ignore=
d_feature));<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0if (!ignored_feature)<br>
@@ -936,36 +950,6 @@ grub_lvm_detect (grub_disk_t disk,<br>
=C2=A0 =C2=A0 =C2=A0}<br>
=C2=A0 }<br>
<br>
-=C2=A0 =C2=A0 =C2=A0 /* Match lvs.=C2=A0 */<br>
-=C2=A0 =C2=A0 =C2=A0 {<br>
- struct grub_diskfilter_lv *lv1;<br>
- struct grub_diskfilter_lv *lv2;<br>
- for (lv1 =3D vg-&gt;lvs; lv1; lv1 =3D lv1-&gt;next)<br>
-=C2=A0 for (i =3D 0; i &lt; lv1-&gt;segment_count; i++)<br>
-=C2=A0 =C2=A0 for (j =3D 0; j &lt; lv1-&gt;segments[i].node_count; j++)<br=
>
-=C2=A0 =C2=A0 =C2=A0 {<br>
- if (vg-&gt;pvs)<br>
-=C2=A0 for (pv =3D vg-&gt;pvs; pv; pv =3D pv-&gt;next)<br>
-=C2=A0 =C2=A0 {<br>
-=C2=A0 =C2=A0 =C2=A0 if (! grub_strcmp (pv-&gt;name,<br>
- lv1-&gt;segments[i].nodes[j].name))<br>
- {<br>
-=C2=A0 lv1-&gt;segments[i].nodes[j].pv =3D pv;<br>
-=C2=A0 break;<br>
- }<br>
-=C2=A0 =C2=A0 }<br>
- if (lv1-&gt;segments[i].nodes[j].pv =3D=3D NULL)<br>
-=C2=A0 for (lv2 =3D vg-&gt;lvs; lv2; lv2 =3D lv2-&gt;next)<br>
-=C2=A0 =C2=A0 {<br>
-=C2=A0 =C2=A0 =C2=A0 if (lv1 =3D=3D lv2)<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 continue;<br>
-=C2=A0 =C2=A0 =C2=A0 if (grub_strcmp (lv2-&gt;name,<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0lv1-&gt;segments[i].nodes[j].name) =3D=3D 0)<br=
>
- lv1-&gt;segments[i].nodes[j].lv =3D lv2;<br>
-=C2=A0 =C2=A0 }<br>
-=C2=A0 =C2=A0 =C2=A0 }<br>
-<br>
-=C2=A0 =C2=A0 =C2=A0 }<br>
<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
=C2=A0 struct ignored_feature_lv *ignored_feature;<br>
@@ -1014,9 +998,46 @@ grub_lvm_detect (grub_disk_t disk,<br>
=C2=A0 =C2=A0 =C2=A0ignored_feature-&gt;lv =3D NULL;<br>
=C2=A0 =C2=A0}<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
+=C2=A0 else<br>
+=C2=A0 {<br>
+<br>
+#ifdef GRUB_UTIL<br>
+=C2=A0 =C2=A0 =C2=A0 grub_util_info (&quot;Couldn&#39;t find LVM part of i=
gnored feature on<br>
%s&quot;, ignored_feature-&gt;origin);<br>
+#endif<br>
+=C2=A0 }<br>
=C2=A0 =C2=A0}<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
<br>
+=C2=A0 =C2=A0 =C2=A0 /* Match lvs. Must be done after cache and integrity =
are found=C2=A0 */<br>
+=C2=A0 =C2=A0 =C2=A0 {<br>
+ struct grub_diskfilter_lv *lv1;<br>
+ struct grub_diskfilter_lv *lv2;<br>
+ for (lv1 =3D vg-&gt;lvs; lv1; lv1 =3D lv1-&gt;next)<br>
+=C2=A0 for (i =3D 0; i &lt; lv1-&gt;segment_count; i++)<br>
+=C2=A0 =C2=A0 for (j =3D 0; j &lt; lv1-&gt;segments[i].node_count; j++)<br=
>
+=C2=A0 =C2=A0 =C2=A0 {<br>
+ if (vg-&gt;pvs)<br>
+=C2=A0 for (pv =3D vg-&gt;pvs; pv; pv =3D pv-&gt;next)<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 if (! grub_strcmp (pv-&gt;name,<br>
+ lv1-&gt;segments[i].nodes[j].name))<br>
+ {<br>
+=C2=A0 lv1-&gt;segments[i].nodes[j].pv =3D pv;<br>
+=C2=A0 break;<br>
+ }<br>
+=C2=A0 =C2=A0 }<br>
+ if (lv1-&gt;segments[i].nodes[j].pv =3D=3D NULL)<br>
+=C2=A0 for (lv2 =3D vg-&gt;lvs; lv2; lv2 =3D lv2-&gt;next)<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 if (lv1 =3D=3D lv2)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 continue;<br>
+=C2=A0 =C2=A0 =C2=A0 if (grub_strcmp (lv2-&gt;name,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0lv1-&gt;segments[i].nodes[j].name) =3D=3D 0)<br=
>
+ lv1-&gt;segments[i].nodes[j].lv =3D lv2;<br>
+=C2=A0 =C2=A0 }<br>
+=C2=A0 =C2=A0 =C2=A0 }<br>
+=C2=A0 =C2=A0 =C2=A0 }<br>
+<br>
=C2=A0 =C2=A0grub_lvm_free_ignored_feature_lvs (ignored_feature_lvs);<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0if (grub_diskfilter_vg_register (vg))<br>
=C2=A0 goto fail4;<br>
-- <br>
2.39.2<br>
</blockquote></div>

--0000000000001b5f9f061897613e--


--===============8160034471459865497==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============8160034471459865497==--

