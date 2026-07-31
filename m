Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 9F6C2C55167
	for <grub-devel@archiver.kernel.org>; Fri, 31 Jul 2026 17:39:22 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1wprCL-0003Dg-8l; Fri, 31 Jul 2026 13:39:08 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lsandova@redhat.com>)
 id 1wprBr-0003CW-9i
 for grub-devel@gnu.org; Fri, 31 Jul 2026 13:38:38 -0400
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lsandova@redhat.com>)
 id 1wprBp-0006hD-AI
 for grub-devel@gnu.org; Fri, 31 Jul 2026 13:38:35 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1785519511;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=JRhT3PH4bSm06mXa2mZRm1GxikGRA6/ewgzI7gnx1vY=;
 b=PcC2iXDORxb+aizG/hPZRmWN1kDbe4aMn536UcIQp85oot6KYfwawF55MEVHugNTSDMFtN
 42MQmRfLEzUCl7BpCWefuPR8LnI6rjvEKaibUZ2upU3HIzte5xhRY5paU2Z+WN0oqnBD8o
 Fqwtn56ArBmf4cgkv3ubKHzVkFc20lE=
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com
 [209.85.160.200]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-2-5kveNE3WMoCz44b038Y7EA-1; Fri, 31 Jul 2026 13:38:29 -0400
X-MC-Unique: 5kveNE3WMoCz44b038Y7EA-1
X-Mimecast-MFC-AGG-ID: 5kveNE3WMoCz44b038Y7EA_1785519509
Received: by mail-qt1-f200.google.com with SMTP id
 d75a77b69052e-51ebdfceddcso12673831cf.3
 for <grub-devel@gnu.org>; Fri, 31 Jul 2026 10:38:29 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20251104; t=1785519509; x=1786124309;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=JRhT3PH4bSm06mXa2mZRm1GxikGRA6/ewgzI7gnx1vY=;
 b=dzDWa0N9KcSd5Q6md2XfQQc5t4+WD5Faonx6LUWaEb2uj++oPOyvUmz5K//g4Kh/s8
 B0T6pbYeIoR5mJ+B715FxZJd27ETApuRe8UsV5pntmOCCuYEmrwk0a4zv9i+5g6D1kYV
 9dT1PRQXOsdmWnZWl/sV+kQaGl/Hfww29+vRCTiAFkAgFfOqX7o1sD8ZpquNlHQXoKWw
 c+jsyQuhBa8RFaXztoX7lEcZus8WmzqSSknA/2XWy1Fln50NppUrypukWx6W92+1JFcX
 iSFPjZQIh4RsvF4lj0ZMHtg4ISRfZfNdlE8GYf28vMX7WYtvE8TBbW/ArVayV0DwC0MA
 8pyA==
X-Gm-Message-State: AOJu0YypKjhSpKRTs23kF4rh7B9K5Gki8DzNllUWItUicW4AKbwMl8Oi
 BGbRIyItuJMmPYBJaY8pvcpAZP9Ltc9nHQ6xYXQ9b/sRsi/RpPtjRexqBS46yqvw2O8IWqwsa3y
 ZksehXay0RqISG8XV+YOBZ2wPuFYFIQB3hEFypsutrWk6KZE/3yIvRQvKeM1GuLCF1n63P5JzvZ
 BjY/F+gqFs2JScxPYSOgexJVALBxf5NRuQXBLnMA==
X-Gm-Gg: AR+sD11CToDncTCfgzOBdjivcJVuBQeL0QPiNQmOgTSzceHcjr0a3/6SzcuRGZoNsTj
 XYC4SdRwidbc5IWzyDkUvM9R1lg1Oo9jnzXyKUCgita5eOc9p+sFR/In0fvGMRByrtKyk9KcTo5
 M5mQrCgdfO8OZBuiXNGMv/YpUZ73Vlwqlwf7gMbL5GlOkRgx8x4DO3925vxyeoZgho95ilJS8nV
 DLhMLwITJlbFqxqozYcjNTkePpmyzz6QIdeCIneskOfgnpmyghMOQuRAjI=
X-Received: by 2002:a05:622a:1f95:b0:516:ea30:8756 with SMTP id
 d75a77b69052e-52b567d0309mr20790571cf.36.1785519508790; 
 Fri, 31 Jul 2026 10:38:28 -0700 (PDT)
X-Received: by 2002:a05:622a:1f95:b0:516:ea30:8756 with SMTP id
 d75a77b69052e-52b567d0309mr20789951cf.36.1785519508142; Fri, 31 Jul 2026
 10:38:28 -0700 (PDT)
MIME-Version: 1.0
References: <0100019fb6a08161-55dcd196-4c43-48b3-965c-03a701782893-000000@email.amazonses.com>
In-Reply-To: <0100019fb6a08161-55dcd196-4c43-48b3-965c-03a701782893-000000@email.amazonses.com>
Date: Fri, 31 Jul 2026 11:38:16 -0600
X-Gm-Features: AUfX_mz6Pc0SoT7qHBX9hwy_WBzre16GE8zW3U3dtSDKl0nvBmzv4SnEM7_f-kA
Message-ID: <CACF7NTgJM0ANskbF5noeFx5vx2qVdF-w77BtcDWqsPE7iaZmeg@mail.gmail.com>
Subject: Re: [PATCH] fs/zfs/zfs: Mark bookmark_v2 and bookmark_written as
 supported
To: The development of GNU GRUB <grub-devel@gnu.org>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: 5YHSLgwaHY78ukorVlkj-wa0F0hK__OZUJ961FZI0JU_1785519509
X-Mimecast-Originator: redhat.com
Received-SPF: pass client-ip=170.10.133.124; envelope-from=lsandova@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -36
X-Spam_score: -3.7
X-Spam_bar: ---
X-Spam_report: (-3.7 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.58,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 HTML_MESSAGE=0.001, RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H3=0.001,
 RCVD_IN_MSPIKE_WL=0.001, SPF_HELO_PASS=-0.001,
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
From: Leo Sandoval via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Leo Sandoval <lsandova@redhat.com>, Maximo Guk <maximo@guk.ca>
Content-Type: multipart/mixed; boundary="===============6801211161485389637=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============6801211161485389637==
Content-Type: multipart/alternative; boundary="00000000000005d2e40657eba8fe"

--00000000000005d2e40657eba8fe
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Maximo

We have moved to a GitLab MR based development workflow so please create an
MR instead.

Instructions are at:
https://gitlab.freedesktop.org/gnu-grub/grub/-/raw/master/CONTRIBUTING

Leo

On Fri, Jul 31, 2026 at 1:11=E2=80=AFAM Maximo Guk via Grub-devel <
grub-devel@gnu.org> wrote:

> We don't need any actual adjustments as we don't use the affected
> structures.
>
> Both features are read-incompatible - they are registered without
> ZFEATURE_FLAG_READONLY_COMPAT and are therefore recorded in the pool's
> features_for_read - so check_mos_features() refuses to mount any pool whe=
re
> either is active. Neither affects a structure GRUB reads:
> com.datto:bookmark_v2 only enlarges bookmark objects and
> com.delphix:bookmark_written only adds bookmark accounting fields, while
> GRUB
> never enumerates bookmarks. Note that com.delphix:bookmarks itself is
> READONLY_COMPAT and so never appears in features_for_read.
>
> This follows commit c464f1ec3 (fs/zfs/zfs: Mark vdev_zaps_v2 and
> head_errlog
> as supported), which added com.delphix:head_errlog - likewise recorded in
> features_for_read and likewise unused by GRUB.
>
> Signed-off-by: Maximo Guk <maximo@guk.ca>
> ---
> Found this when a nightly ZFS send/recv backup created a bookmark on the
> pool
> holding /boot. The machine ran fine that day and simply failed to boot on
> the
> next restart, with nothing to indicate what had changed.
>
> Reproduced on Ubuntu 26.04 (GRUB 2.14, OpenZFS 2.4.1), single-pool ZFS
> root:
> creating a bookmark makes "grub-probe --target=3Dfs /" fail (the same
> check_mos_features() path used at boot), and destroying it restores both
> the
> feature state and booting.
>
> This is not specific to one backup tool - zrepl, sanoid/syncoid and
> zfs-autobackup all create bookmarks to anchor incremental sends without
> retaining snapshots. zrepl carries an open issue for the same interaction=
:
> https://github.com/zrepl/zrepl/issues/501
>
> Earlier discussion of GRUB's feature allowlist, including a proposal to
> relax
> check_mos_features() wholesale (this patch is the narrower alternative):
> https://github.com/openzfs/zfs/discussions/15169
>
> Happy to test any alternative approach.
>
>  grub-core/fs/zfs/zfs.c | 2 ++
>  1 file changed, 2 insertions(+)
>
> diff --git a/grub-core/fs/zfs/zfs.c b/grub-core/fs/zfs/zfs.c
> index 83dfa6d52..5d0c50b69 100644
> --- a/grub-core/fs/zfs/zfs.c
> +++ b/grub-core/fs/zfs/zfs.c
> @@ -296,6 +296,8 @@ static const char *spa_feature_names[] =3D {
>    "com.klarasystems:vdev_zaps_v2",
>    "com.delphix:head_errlog",
>    "org.freebsd:zstd_compress",
> +  "com.datto:bookmark_v2",
> +  "com.delphix:bookmark_written",
>    NULL
>  };
>
> --
> 2.53.0
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>
>

--00000000000005d2e40657eba8fe
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">Hi Maximo<div><br></div><div>We have moved to a GitLab MR =
based development workflow so please create an MR instead.=C2=A0</div><div>=
<br></div><div>Instructions=C2=A0are at:=C2=A0<a href=3D"https://gitlab.fre=
edesktop.org/gnu-grub/grub/-/raw/master/CONTRIBUTING">https://gitlab.freede=
sktop.org/gnu-grub/grub/-/raw/master/CONTRIBUTING</a></div><div><br></div><=
div>Leo</div></div><br><div class=3D"gmail_quote gmail_quote_container"><di=
v dir=3D"ltr" class=3D"gmail_attr">On Fri, Jul 31, 2026 at 1:11=E2=80=AFAM =
Maximo Guk via Grub-devel &lt;<a href=3D"mailto:grub-devel@gnu.org">grub-de=
vel@gnu.org</a>&gt; wrote:<br></div><blockquote class=3D"gmail_quote" style=
=3D"margin:0px 0px 0px 0.8ex;border-left:1px solid rgb(204,204,204);padding=
-left:1ex">We don&#39;t need any actual adjustments as we don&#39;t use the=
 affected structures.<br>
<br>
Both features are read-incompatible - they are registered without<br>
ZFEATURE_FLAG_READONLY_COMPAT and are therefore recorded in the pool&#39;s<=
br>
features_for_read - so check_mos_features() refuses to mount any pool where=
<br>
either is active. Neither affects a structure GRUB reads:<br>
com.datto:bookmark_v2 only enlarges bookmark objects and<br>
com.delphix:bookmark_written only adds bookmark accounting fields, while GR=
UB<br>
never enumerates bookmarks. Note that com.delphix:bookmarks itself is<br>
READONLY_COMPAT and so never appears in features_for_read.<br>
<br>
This follows commit c464f1ec3 (fs/zfs/zfs: Mark vdev_zaps_v2 and head_errlo=
g<br>
as supported), which added com.delphix:head_errlog - likewise recorded in<b=
r>
features_for_read and likewise unused by GRUB.<br>
<br>
Signed-off-by: Maximo Guk &lt;<a href=3D"mailto:maximo@guk.ca" target=3D"_b=
lank">maximo@guk.ca</a>&gt;<br>
---<br>
Found this when a nightly ZFS send/recv backup created a bookmark on the po=
ol<br>
holding /boot. The machine ran fine that day and simply failed to boot on t=
he<br>
next restart, with nothing to indicate what had changed.<br>
<br>
Reproduced on Ubuntu 26.04 (GRUB 2.14, OpenZFS 2.4.1), single-pool ZFS root=
:<br>
creating a bookmark makes &quot;grub-probe --target=3Dfs /&quot; fail (the =
same<br>
check_mos_features() path used at boot), and destroying it restores both th=
e<br>
feature state and booting.<br>
<br>
This is not specific to one backup tool - zrepl, sanoid/syncoid and<br>
zfs-autobackup all create bookmarks to anchor incremental sends without<br>
retaining snapshots. zrepl carries an open issue for the same interaction:<=
br>
<a href=3D"https://github.com/zrepl/zrepl/issues/501" rel=3D"noreferrer" ta=
rget=3D"_blank">https://github.com/zrepl/zrepl/issues/501</a><br>
<br>
Earlier discussion of GRUB&#39;s feature allowlist, including a proposal to=
 relax<br>
check_mos_features() wholesale (this patch is the narrower alternative):<br=
>
<a href=3D"https://github.com/openzfs/zfs/discussions/15169" rel=3D"norefer=
rer" target=3D"_blank">https://github.com/openzfs/zfs/discussions/15169</a>=
<br>
<br>
Happy to test any alternative approach.<br>
<br>
=C2=A0grub-core/fs/zfs/zfs.c | 2 ++<br>
=C2=A01 file changed, 2 insertions(+)<br>
<br>
diff --git a/grub-core/fs/zfs/zfs.c b/grub-core/fs/zfs/zfs.c<br>
index 83dfa6d52..5d0c50b69 100644<br>
--- a/grub-core/fs/zfs/zfs.c<br>
+++ b/grub-core/fs/zfs/zfs.c<br>
@@ -296,6 +296,8 @@ static const char *spa_feature_names[] =3D {<br>
=C2=A0 =C2=A0&quot;com.klarasystems:vdev_zaps_v2&quot;,<br>
=C2=A0 =C2=A0&quot;com.delphix:head_errlog&quot;,<br>
=C2=A0 =C2=A0&quot;org.freebsd:zstd_compress&quot;,<br>
+=C2=A0 &quot;com.datto:bookmark_v2&quot;,<br>
+=C2=A0 &quot;com.delphix:bookmark_written&quot;,<br>
=C2=A0 =C2=A0NULL<br>
=C2=A0};<br>
<br>
-- <br>
2.53.0<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-devel@gnu.org<=
/a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/grub-devel</=
a><br>
<br>
</blockquote></div>

--00000000000005d2e40657eba8fe--



--===============6801211161485389637==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============6801211161485389637==--


