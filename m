Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 4F792C282DE
	for <grub-devel@archiver.kernel.org>; Mon, 10 Mar 2025 12:21:54 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1trc8C-00053k-29; Mon, 10 Mar 2025 08:21:16 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mlewando@redhat.com>)
 id 1trc86-000520-1L
 for grub-devel@gnu.org; Mon, 10 Mar 2025 08:21:13 -0400
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mlewando@redhat.com>)
 id 1trc82-0004kC-2F
 for grub-devel@gnu.org; Mon, 10 Mar 2025 08:21:08 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1741609263;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=14BFbBlcpqCBDVry4H+R2HP0TxJq30bKaf/t8WOTqWk=;
 b=h5LhAYX3lnwhFcTld+92O4iJh/ILK3kvj4m6w+7sfddhLRaaqwtAUcTKQH8taXLOqbMeLh
 QcghRrDpEt/P5mEAfn1yNKSUz5NBQeRenepu3/p6+13cHY79Sb+YXQNcXMqHvXAq8u/WHq
 OHsobRlL6XsKx3dXDAoKpvacGJiktpA=
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com
 [209.85.216.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-294-XtCDg722PoaE1ViboWVHTg-1; Mon, 10 Mar 2025 08:19:52 -0400
X-MC-Unique: XtCDg722PoaE1ViboWVHTg-1
X-Mimecast-MFC-AGG-ID: XtCDg722PoaE1ViboWVHTg_1741609192
Received: by mail-pj1-f69.google.com with SMTP id
 98e67ed59e1d1-2fec3e38c2dso12131341a91.2
 for <grub-devel@gnu.org>; Mon, 10 Mar 2025 05:19:52 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1741609191; x=1742213991;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=14BFbBlcpqCBDVry4H+R2HP0TxJq30bKaf/t8WOTqWk=;
 b=kPMjztrOlIPQ6qtib8ZP78DTvgsdCM7TIlqkpLUsjZAM9zbMkXara55vbmYTeYmg5k
 ZZ7rQn2GR3pRErSxMQnO9bwzGRAfhDR6vOa6EuQa4Ldzb+RUnH3718H3ilk3/NWpflJe
 ITvWtqNDSzN40KU4Broq7YiJ3j1SNJ1GuVixpo65rQj16N0NMXodGU/NqseKNT1NufFI
 y7rIZfPzzxqTlQ3NrujCrIbTiKqruuAFkGcW5f5g/A93gn4ena4ffWZsTje2ukBcX+Pd
 KdgQiB4Xyl1b1NWyRDJbqX5848CGHLK+zMwfYJ2T9H6yAHGgzTR2pyDxl5F0oIvi8hCH
 Y1Xw==
X-Gm-Message-State: AOJu0YwaGhK0fogDOLADIzP1AZs4JSYnPrn/oCGpzn2lf1NnWHS+I9Ak
 XPBnyU7crcZ/Lmqn+xdtJV1jy9yZ9+w3MJwo7bdBbr9pk6cyGIsA1BKPU5lGId6cwKlyY/Uqu4l
 1kFKw11NQtWespgcUjUZCLED+6QEGoD+zy0syiMMFVK7bjnhdBaW7sCOJRPbBsbGouCkS7zvadE
 RkEG3o7/+s3Y40NB8ILpu3fRo4N53dX4gxuA==
X-Gm-Gg: ASbGnctkDo4joNVPaZqJmmIXNMRVLrK/7pf0DPDLBCVcqx3+VcZjnGNiSBYrbkNxF2S
 oMkf0NvueYOh9LA17/8yHEspMjUR+BJVHUxPsVbNLCIsobo8lqSceFE1r+WQt4jsbsgoLIoI=
X-Received: by 2002:a17:90b:4cca:b0:2ff:72f8:3708 with SMTP id
 98e67ed59e1d1-2ff7ce837c9mr24642108a91.17.1741609191332; 
 Mon, 10 Mar 2025 05:19:51 -0700 (PDT)
X-Google-Smtp-Source: AGHT+IG381ACdoXf+YK0c7zqLtFRHUvAPmHKy6wVkQMwP9KsrtNrAEXyXclFzDXDV6N/4LZDJA+Wn9JdODByg/LDqhM=
X-Received: by 2002:a17:90b:4cca:b0:2ff:72f8:3708 with SMTP id
 98e67ed59e1d1-2ff7ce837c9mr24642072a91.17.1741609190915; Mon, 10 Mar 2025
 05:19:50 -0700 (PDT)
MIME-Version: 1.0
References: <20250228130739.84606-2-b@horn.uk>
 <CAEaD8JOed3Sr2_MQAhnoWkHLFao-y8UyVBc8WK-WzA1F8Kvpaw@mail.gmail.com>
 <84ec51e6-1bf8-4658-8c40-50d54951af47@horn.uk>
In-Reply-To: <84ec51e6-1bf8-4658-8c40-50d54951af47@horn.uk>
From: Marta Lewandowska <mlewando@redhat.com>
Date: Mon, 10 Mar 2025 13:19:39 +0100
X-Gm-Features: AQ5f1Jq-xQs0zGm2adpdZcbFcVbLJBwNFedyZzXCeVmygsu2yRAdgtsQ7gaAzFM
Message-ID: <CA+tGYp63EqmBJ6j8SmLbfS8=LPf9Vp=cArs03WR45G4goygW8g@mail.gmail.com>
Subject: Re: [PATCH] fs/ntfs: Check at->attr_cur after calling next_attribute()
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: phcoder@gmail.com
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: k2OSi4qmttyM9LJkOcssUA0sTBu_BzxMmCp1mAfsVwg_1741609192
X-Mimecast-Originator: redhat.com
Received-SPF: pass client-ip=170.10.129.124; envelope-from=mlewando@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 HTML_MESSAGE=0.001, RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H5=0.001,
 RCVD_IN_MSPIKE_WL=0.001, RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001,
 RCVD_IN_VALIDITY_SAFE_BLOCKED=0.001, SPF_HELO_NONE=0.001,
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
Content-Type: multipart/mixed; boundary="===============1616469751658698178=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============1616469751658698178==
Content-Type: multipart/alternative; boundary="000000000000299fb9062ffbfd42"

--000000000000299fb9062ffbfd42
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi,

This patch also fixes an issue introduced by the original patch involving
dual booting: grub-mount seg faults when trying to mount an ntfs volume,
e.g., when grub-mkconfig is run. There are bugs for this on fedora [1] and
arch [2], so further review of this patch is really appreciated!

thanks!
marta

[1] https://bugzilla.redhat.com/show_bug.cgi?id=3D2350327
[2]
https://gitlab.archlinux.org/archlinux/packaging/packages/grub/-/issues/11

On Sat, Mar 1, 2025 at 2:10=E2=80=AFAM B Horn <b@horn.uk> wrote:

>
> On 28/02/2025 22:17, Vladimir 'phcoder' Serbinenko wrote:
> > Why do you remove boundary check? Maybe it's better to add the second
> > boundary check from below
>
> The issue stems from my original patches being rebased over `fs/ntfs:
> Fix out-of-bounds read`, with both my patches and that commit fixing the
> same fuzzed NTFS issue in the while-loop. I felt it was better to get it
> to known good state as I verified my original patches against quite a
> few NTFS volumes including several that caused the original OOB reads.
>
> Keeping the mft_end checks doesn't hurt after adding the attr_cur check
> back in, just not much point as at->end should always be the same value.
>
> >
> > Le ven. 28 f=C3=A9vr. 2025, 16:11, B Horn <b@horn.uk <mailto:b@horn.uk>=
> a
> > =C3=A9crit :
> >
> >     On some NTFS volumes GRUB would enter an infinite loop when
> >     next_attribute() returned NULL, which can happen in normal cases wh=
en
> >     the end of the attribute list is reached.
> >     This would trigger a NULL deref, but as the null page is mapped on
> the
> >     majority of firmware, an infinite loop would occur as the while loo=
p
> >     didn't make any progress.
> >
> >     Fixing this by verifying the value of at->attr_cur on the next
> iteration
> >     of the loop, after it has been set to the result of next_attribute(=
).
> >     Also removing the redundant check against mft_end as the
> >     next_attribute() should handle that now.
> >     A pointer to the end of the buffer is stored in at->end, which is
> >     initialized the same way as mft_end was.
> >
> >     Fixes: https://savannah.gnu.org/bugs/index.php?66855 <https://
> >     savannah.gnu.org/bugs/index.php?66855>
> >
> >     Reported-by: Andreas Klauer <andreas.klauer@metamorpher.de
> >     <mailto:andreas.klauer@metamorpher.de>>
> >     Signed-off-by: B Horn <b@horn.uk <mailto:b@horn.uk>>
> >     ---
> >       grub-core/fs/ntfs.c | 5 +----
> >       1 file changed, 1 insertion(+), 4 deletions(-)
> >
> >     diff --git a/grub-core/fs/ntfs.c b/grub-core/fs/ntfs.c
> >     index 960833a34..77531e627 100644
> >     --- a/grub-core/fs/ntfs.c
> >     +++ b/grub-core/fs/ntfs.c
> >     @@ -311,8 +311,6 @@ free_attr (struct grub_ntfs_attr *at)
> >       static grub_uint8_t *
> >       find_attr (struct grub_ntfs_attr *at, grub_uint8_t attr)
> >       {
> >     -  grub_uint8_t *mft_end;
> >     -
> >         if (at->flags & GRUB_NTFS_AF_ALST)
> >           {
> >           retry:
> >     @@ -386,8 +384,7 @@ find_attr (struct grub_ntfs_attr *at,
> >     grub_uint8_t attr)
> >             return NULL;
> >           }
> >         at->attr_cur =3D at->attr_nxt;
> >     -  mft_end =3D at->mft->buf + (at->mft->data->mft_size <<
> >     GRUB_NTFS_BLK_SHR);
> >     -  while (at->attr_cur < mft_end && *at->attr_cur !=3D 0xFF)
> >     +  while (at->attr_cur && *at->attr_cur !=3D 0xFF)
> >           {
> >             at->attr_nxt =3D next_attribute (at->attr_cur, at->end);
> >             if (*at->attr_cur =3D=3D GRUB_NTFS_AT_ATTRIBUTE_LIST)
> >     --
> >     2.48.1
> >
> >
> >     _______________________________________________
> >     Grub-devel mailing list
> >     Grub-devel@gnu.org <mailto:Grub-devel@gnu.org>
> >     https://lists.gnu.org/mailman/listinfo/grub-devel <https://
> >     lists.gnu.org/mailman/listinfo/grub-devel>
> >
> >
> > _______________________________________________
> > Grub-devel mailing list
> > Grub-devel@gnu.org
> > https://lists.gnu.org/mailman/listinfo/grub-devel
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--000000000000299fb9062ffbfd42
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div dir=3D"ltr"><div>Hi,</div><div><br></div><div>This pa=
tch also fixes an issue introduced by the original patch involving dual boo=
ting: grub-mount seg faults when trying to mount an ntfs volume, e.g., when=
 grub-mkconfig is run. There are bugs for this on fedora [1] and arch [2], =
so further review of this patch is really appreciated!</div><div><br></div>=
<div>thanks!</div><div>marta <br></div><div><br></div><div>[1] <a href=3D"h=
ttps://bugzilla.redhat.com/show_bug.cgi?id=3D2350327">https://bugzilla.redh=
at.com/show_bug.cgi?id=3D2350327</a></div><div>[2] <a href=3D"https://gitla=
b.archlinux.org/archlinux/packaging/packages/grub/-/issues/11">https://gitl=
ab.archlinux.org/archlinux/packaging/packages/grub/-/issues/11</a></div></d=
iv><br><div class=3D"gmail_quote gmail_quote_container"><div dir=3D"ltr" cl=
ass=3D"gmail_attr">On Sat, Mar 1, 2025 at 2:10=E2=80=AFAM B Horn &lt;<a hre=
f=3D"mailto:b@horn.uk">b@horn.uk</a>&gt; wrote:<br></div><blockquote class=
=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-left:1px solid rg=
b(204,204,204);padding-left:1ex"><br>
On 28/02/2025 22:17, Vladimir &#39;phcoder&#39; Serbinenko wrote:<br>
&gt; Why do you remove boundary check? Maybe it&#39;s better to add the sec=
ond <br>
&gt; boundary check from below<br>
<br>
The issue stems from my original patches being rebased over `fs/ntfs: <br>
Fix out-of-bounds read`, with both my patches and that commit fixing the <b=
r>
same fuzzed NTFS issue in the while-loop. I felt it was better to get it <b=
r>
to known good state as I verified my original patches against quite a <br>
few NTFS volumes including several that caused the original OOB reads.<br>
<br>
Keeping the mft_end checks doesn&#39;t hurt after adding the attr_cur check=
 <br>
back in, just not much point as at-&gt;end should always be the same value.=
<br>
<br>
&gt; <br>
&gt; Le ven. 28 f=C3=A9vr. 2025, 16:11, B Horn &lt;<a href=3D"mailto:b@horn=
.uk" target=3D"_blank">b@horn.uk</a> &lt;mailto:<a href=3D"mailto:b@horn.uk=
" target=3D"_blank">b@horn.uk</a>&gt;&gt; a <br>
&gt; =C3=A9crit=C2=A0:<br>
&gt; <br>
&gt;=C2=A0 =C2=A0 =C2=A0On some NTFS volumes GRUB would enter an infinite l=
oop when<br>
&gt;=C2=A0 =C2=A0 =C2=A0next_attribute() returned NULL, which can happen in=
 normal cases when<br>
&gt;=C2=A0 =C2=A0 =C2=A0the end of the attribute list is reached.<br>
&gt;=C2=A0 =C2=A0 =C2=A0This would trigger a NULL deref, but as the null pa=
ge is mapped on the<br>
&gt;=C2=A0 =C2=A0 =C2=A0majority of firmware, an infinite loop would occur =
as the while loop<br>
&gt;=C2=A0 =C2=A0 =C2=A0didn&#39;t make any progress.<br>
&gt; <br>
&gt;=C2=A0 =C2=A0 =C2=A0Fixing this by verifying the value of at-&gt;attr_c=
ur on the next iteration<br>
&gt;=C2=A0 =C2=A0 =C2=A0of the loop, after it has been set to the result of=
 next_attribute().<br>
&gt;=C2=A0 =C2=A0 =C2=A0Also removing the redundant check against mft_end a=
s the<br>
&gt;=C2=A0 =C2=A0 =C2=A0next_attribute() should handle that now.<br>
&gt;=C2=A0 =C2=A0 =C2=A0A pointer to the end of the buffer is stored in at-=
&gt;end, which is<br>
&gt;=C2=A0 =C2=A0 =C2=A0initialized the same way as mft_end was.<br>
&gt; <br>
&gt;=C2=A0 =C2=A0 =C2=A0Fixes: <a href=3D"https://savannah.gnu.org/bugs/ind=
ex.php?66855" rel=3D"noreferrer" target=3D"_blank">https://savannah.gnu.org=
/bugs/index.php?66855</a> &lt;https://<br>
&gt;=C2=A0 =C2=A0 =C2=A0<a href=3D"http://savannah.gnu.org/bugs/index.php?6=
6855" rel=3D"noreferrer" target=3D"_blank">savannah.gnu.org/bugs/index.php?=
66855</a>&gt;<br>
&gt; <br>
&gt;=C2=A0 =C2=A0 =C2=A0Reported-by: Andreas Klauer &lt;<a href=3D"mailto:a=
ndreas.klauer@metamorpher.de" target=3D"_blank">andreas.klauer@metamorpher.=
de</a><br>
&gt;=C2=A0 =C2=A0 =C2=A0&lt;mailto:<a href=3D"mailto:andreas.klauer@metamor=
pher.de" target=3D"_blank">andreas.klauer@metamorpher.de</a>&gt;&gt;<br>
&gt;=C2=A0 =C2=A0 =C2=A0Signed-off-by: B Horn &lt;<a href=3D"mailto:b@horn.=
uk" target=3D"_blank">b@horn.uk</a> &lt;mailto:<a href=3D"mailto:b@horn.uk"=
 target=3D"_blank">b@horn.uk</a>&gt;&gt;<br>
&gt;=C2=A0 =C2=A0 =C2=A0---<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0grub-core/fs/ntfs.c | 5 +----<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A01 file changed, 1 insertion(+), 4 deletions(=
-)<br>
&gt; <br>
&gt;=C2=A0 =C2=A0 =C2=A0diff --git a/grub-core/fs/ntfs.c b/grub-core/fs/ntf=
s.c<br>
&gt;=C2=A0 =C2=A0 =C2=A0index 960833a34..77531e627 100644<br>
&gt;=C2=A0 =C2=A0 =C2=A0--- a/grub-core/fs/ntfs.c<br>
&gt;=C2=A0 =C2=A0 =C2=A0+++ b/grub-core/fs/ntfs.c<br>
&gt;=C2=A0 =C2=A0 =C2=A0@@ -311,8 +311,6 @@ free_attr (struct grub_ntfs_att=
r *at)<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0static grub_uint8_t *<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0find_attr (struct grub_ntfs_attr *at, grub_u=
int8_t attr)<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
&gt;=C2=A0 =C2=A0 =C2=A0-=C2=A0 grub_uint8_t *mft_end;<br>
&gt;=C2=A0 =C2=A0 =C2=A0-<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (at-&gt;flags &amp; GRUB_NTFS_AF_A=
LST)<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0retry:<br>
&gt;=C2=A0 =C2=A0 =C2=A0@@ -386,8 +384,7 @@ find_attr (struct grub_ntfs_att=
r *at,<br>
&gt;=C2=A0 =C2=A0 =C2=A0grub_uint8_t attr)<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0return NULL;<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0at-&gt;attr_cur =3D at-&gt;attr_nxt;<=
br>
&gt;=C2=A0 =C2=A0 =C2=A0-=C2=A0 mft_end =3D at-&gt;mft-&gt;buf + (at-&gt;mf=
t-&gt;data-&gt;mft_size &lt;&lt;<br>
&gt;=C2=A0 =C2=A0 =C2=A0GRUB_NTFS_BLK_SHR);<br>
&gt;=C2=A0 =C2=A0 =C2=A0-=C2=A0 while (at-&gt;attr_cur &lt; mft_end &amp;&a=
mp; *at-&gt;attr_cur !=3D 0xFF)<br>
&gt;=C2=A0 =C2=A0 =C2=A0+=C2=A0 while (at-&gt;attr_cur &amp;&amp; *at-&gt;a=
ttr_cur !=3D 0xFF)<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0at-&gt;attr_nxt =3D nex=
t_attribute (at-&gt;attr_cur, at-&gt;end);<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (*at-&gt;attr_cur =
=3D=3D GRUB_NTFS_AT_ATTRIBUTE_LIST)<br>
&gt;=C2=A0 =C2=A0 =C2=A0-- <br>
&gt;=C2=A0 =C2=A0 =C2=A02.48.1<br>
&gt; <br>
&gt; <br>
&gt;=C2=A0 =C2=A0 =C2=A0_______________________________________________<br>
&gt;=C2=A0 =C2=A0 =C2=A0Grub-devel mailing list<br>
&gt;=C2=A0 =C2=A0 =C2=A0<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_bl=
ank">Grub-devel@gnu.org</a> &lt;mailto:<a href=3D"mailto:Grub-devel@gnu.org=
" target=3D"_blank">Grub-devel@gnu.org</a>&gt;<br>
&gt;=C2=A0 =C2=A0 =C2=A0<a href=3D"https://lists.gnu.org/mailman/listinfo/g=
rub-devel" rel=3D"noreferrer" target=3D"_blank">https://lists.gnu.org/mailm=
an/listinfo/grub-devel</a> &lt;https://<br>
&gt;=C2=A0 =C2=A0 =C2=A0<a href=3D"http://lists.gnu.org/mailman/listinfo/gr=
ub-devel" rel=3D"noreferrer" target=3D"_blank">lists.gnu.org/mailman/listin=
fo/grub-devel</a>&gt;<br>
&gt; <br>
&gt; <br>
&gt; _______________________________________________<br>
&gt; Grub-devel mailing list<br>
&gt; <a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-devel@gnu=
.org</a><br>
&gt; <a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"n=
oreferrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/grub-de=
vel</a><br>
<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-devel@gnu.org<=
/a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/grub-devel</=
a><br>
</blockquote></div></div>

--000000000000299fb9062ffbfd42--



--===============1616469751658698178==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============1616469751658698178==--


