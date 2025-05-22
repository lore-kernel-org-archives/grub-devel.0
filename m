Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id A30CDC54E65
	for <grub-devel@archiver.kernel.org>; Thu, 22 May 2025 03:22:09 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uHwVS-00034m-Ah; Wed, 21 May 2025 23:22:06 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1uHwVQ-0002ui-Ar
 for grub-devel@gnu.org; Wed, 21 May 2025 23:22:04 -0400
Received: from mail-ej1-x634.google.com ([2a00:1450:4864:20::634])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1uHwVM-0001Hg-GR
 for grub-devel@gnu.org; Wed, 21 May 2025 23:22:03 -0400
Received: by mail-ej1-x634.google.com with SMTP id
 a640c23a62f3a-ad52d9be53cso925691166b.2
 for <grub-devel@gnu.org>; Wed, 21 May 2025 20:21:58 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1747884116; x=1748488916; darn=gnu.org;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:from:to:cc:subject:date:message-id:reply-to;
 bh=yOqaIWng2kJfJSbC/C2DveAaI8Y5W5ipBAlnm0fZies=;
 b=kNwdxeY1zNoShbaiT6ESiGC/1z//TLDthkx8TkTHsi3d5YA8zEeCvhmAnG7oaagoSW
 0/sfwO5QekGhuqRIokmw4QuBqO711Eon9pOct7fujzeOI7TtDnxETcAbMHD+pfOOtxGa
 u/JYVNi9lQoMQamm0IKQjVjlIK6vb0IQW+PmrLx46iUw7KMtCd71ixl4cNCT4Rj3Oh9H
 s8+LwnzIklqiVnF2LDfIT80dQT8u3VE0zajMxvxQb0a65DbG84gr9DkBAFG+uPgjXCHs
 Qh6LLAmDM8nesoT80k2qmzzLH6htOi/X4g2PcEj/mrHV5fELbvTu6++ap+SFcoG6NeGL
 K6Bg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1747884116; x=1748488916;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=yOqaIWng2kJfJSbC/C2DveAaI8Y5W5ipBAlnm0fZies=;
 b=gxUl02geEUl7X8HGPdahYWJ5MizXroKsVtJW48BM9cwr3nHrp0ukCMXhHOVNIE8Jxm
 qJ7OKHo8XLmR5z+ftEsAMiuvvNQzQBjNs/HWiI0ir3HJTLUsn4TnukeghhnvYBAIxwu3
 ZPoGy0ZXMXMpDultPVNp/DI5BEC3FVjjc28a9fV6zzIC1FLiYlf+OqlebgiRrHr46qAF
 mMR6dgrb6jQ3xSy1+PmVhf+s2onoqvqYQ3cLsYwCWHQm/d3K5Fp1y7dHuEOYzIqxxiGV
 HXqEasByB8R48CbPdOoSJ/FCKPjPJdA5aQTkhyRlF4JBcZ1q4Z6vtT5RKmN4hPEn8SSB
 2Phg==
X-Gm-Message-State: AOJu0YwwAEWWS9rmYkpAsl4xrOZyiZYjHEkl3JVaPFFJkdgrVgmNrulQ
 0ZFBfHK+vBoNvQJ6MroWf07P9R50almSL4ZhOZi/xmoVaUnxYizZ88NuG4FEexFikQ+juV3xbbR
 jmDaYqmzKO4k3KsFg0JvZWwxxEv8835wqrRwL
X-Gm-Gg: ASbGncvLFl5vIJJo1w8f/rNbQnGAYrJ1hcjje4yFhISjSmXlKu4UB7D0nBDmrnKc0Uf
 nXrVj53ObYSObmMj9hAYmzTPIDRHjjxu7mT5mib9oIYO0/0luheO1n1ccgs/85bmFIUkynd51jH
 O/S3dk2mYwZqRhguBUhMT3Eu+JD+v0szaYm3c=
X-Google-Smtp-Source: AGHT+IEE97QjJX2kQj4LE0QHBonUAe6JvRA1lqunvrCWDbINc9NaHyQaYRE8NXncCAvt4DvgQLHASCZzEe7S/ZGwJSI=
X-Received: by 2002:a17:906:3491:b0:ad5:40ab:ad38 with SMTP id
 a640c23a62f3a-ad540abc1d8mr1518147966b.51.1747884115902; Wed, 21 May 2025
 20:21:55 -0700 (PDT)
MIME-Version: 1.0
References: <20250520020318.24602-1-adhamilt@gmail.com>
 <20250520020318.24602-5-adhamilt@gmail.com>
 <aCyu7s1Ff2Q+GML3@tomti.i.net-space.pl>
In-Reply-To: <aCyu7s1Ff2Q+GML3@tomti.i.net-space.pl>
From: Andrew Hamilton <adhamilt@gmail.com>
Date: Wed, 21 May 2025 22:21:43 -0500
X-Gm-Features: AX0GCFvTXx_Trigy3nUTTxIZUs2zA8Qfbqj2HWi7Kuik13Qil2wK0eiAWZ6Ihko
Message-ID: <CA+04=DZv43n--29kCQorB5kiqvJjLieOUwmUMWw4OMk4RfiUFw@mail.gmail.com>
Subject: Re: [PATCH v2 4/4] fs/ntfs: Correct possible access violations and
 hangs
To: Daniel Kiper <daniel.kiper@oracle.com>
Cc: grub-devel@gnu.org, phcoder@gmail.com, development@efficientek.com
Received-SPF: pass client-ip=2a00:1450:4864:20::634;
 envelope-from=adhamilt@gmail.com; helo=mail-ej1-x634.google.com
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
Content-Type: multipart/mixed; boundary="===============5833956529195105731=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============5833956529195105731==
Content-Type: multipart/alternative; boundary="000000000000d643cc0635b0fb1a"

--000000000000d643cc0635b0fb1a
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

I've sent out a v3 just now with fixes for these.

Thanks,
Andrew

On Tue, May 20, 2025 at 11:34=E2=80=AFAM Daniel Kiper <daniel.kiper@oracle.=
com>
wrote:

> I think you should change the order of this patch and patch #3.
>
> On Mon, May 19, 2025 at 09:03:18PM -0500, Andrew Hamilton wrote:
> > Correct several memory access violations and hangs found during fuzzing=
.
> > The issues fixed here could occur if certain specific malformed NTFS
> > file systems were presented to GRUB. Currently, GRUB does not allow NTF=
S
> > file system access when lockdown mode is enforced, so these should be o=
f
> > minimal impact.
> >
> > The changes made in this commit generally correct issues where pointers
> > into data buffers were being calculated using lengths read from the
> > NTFS file system without sufficient bounds / sanity checking; attemptin=
g
> > to iterate through a buffer using a length read from the NTFS file syst=
em
> > without confirming the length is larger than 0 (possible hang / infinit=
e
> > loop); or attempting to access elements of a structure to free them, wh=
en
> > the structure pointer is null.
>
> s/null/NULL/
>
> Is it possible to group the changes logically and put them in
> separate patches? The leftovers can be put into one last patch.
>
> > Signed-off-by: Andrew Hamilton <adhamilt@gmail.com>
> > ---
> >  grub-core/fs/ntfs.c | 95 ++++++++++++++++++++++++++++++++++++++-------
> >  1 file changed, 80 insertions(+), 15 deletions(-)
> >
> > diff --git a/grub-core/fs/ntfs.c b/grub-core/fs/ntfs.c
> > index 0d087acd8..45fff2400 100644
> > --- a/grub-core/fs/ntfs.c
> > +++ b/grub-core/fs/ntfs.c
> > @@ -246,6 +246,7 @@ fixup (grub_uint8_t *buf, grub_size_t len, const
> grub_uint8_t *magic)
> >    grub_uint16_t ss;
> >    grub_uint8_t *pu;
> >    grub_uint16_t us;
> > +  grub_uint16_t pu_offset;
> >
> >    COMPILE_TIME_ASSERT ((1 << GRUB_NTFS_BLK_SHR) =3D=3D
> GRUB_DISK_SECTOR_SIZE);
> >
> > @@ -255,7 +256,10 @@ fixup (grub_uint8_t *buf, grub_size_t len, const
> grub_uint8_t *magic)
> >    ss =3D u16at (buf, 6) - 1;
> >    if (ss !=3D len)
> >      return grub_error (GRUB_ERR_BAD_FS, "size not match");
> > -  pu =3D buf + u16at (buf, 4);
> > +  pu_offset =3D u16at (buf, 4);
> > +  if (pu_offset >=3D (len * GRUB_DISK_SECTOR_SIZE - (2 * ss)))
> > +    return grub_error (GRUB_ERR_BAD_FS, "pu offset size incorrect");
> > +  pu =3D buf + pu_offset;
> >    us =3D u16at (pu, 0);
> >    buf -=3D 2;
> >    while (ss > 0)
> > @@ -373,6 +377,7 @@ find_attr (struct grub_ntfs_attr *at, grub_uint8_t
> attr)
> >
> >             new_pos =3D &at->emft_buf[first_attr_off (at->emft_buf)];
> >             end =3D &at->emft_buf[emft_buf_size];
> > +           at->end =3D end;
> >
> >             while (new_pos && *new_pos !=3D 0xFF)
> >               {
> > @@ -395,7 +400,8 @@ find_attr (struct grub_ntfs_attr *at, grub_uint8_t
> attr)
> >      }
> >    at->attr_cur =3D at->attr_nxt;
> >    mft_end =3D at->mft->buf + (at->mft->data->mft_size <<
> GRUB_NTFS_BLK_SHR);
> > -  while (at->attr_cur >=3D at->mft->buf && at->attr_cur < mft_end &&
> *at->attr_cur !=3D 0xFF)
> > +  while (at->attr_cur >=3D at->mft->buf && at->attr_cur < (mft_end - 4=
)
> > +         && *at->attr_cur !=3D 0xFF)
> >      {
> >        /* We can't use validate_attribute here because this logic
> >         * seems to be used for both parsing through attributes
> > @@ -412,7 +418,7 @@ find_attr (struct grub_ntfs_attr *at, grub_uint8_t
> attr)
> >
> >        if (*at->attr_cur =3D=3D GRUB_NTFS_AT_ATTRIBUTE_LIST)
> >       at->attr_end =3D at->attr_cur;
> > -      if ((*at->attr_cur =3D=3D attr) || (attr =3D=3D 0))
> > +      if ((*at->attr_cur =3D=3D attr) || (attr =3D=3D 0) || (nsize =3D=
=3D 0))
> >       return at->attr_cur;
> >        at->attr_cur =3D at->attr_nxt;
> >      }
> > @@ -442,13 +448,23 @@ find_attr (struct grub_ntfs_attr *at, grub_uint8_=
t
> attr)
> >             return NULL;
> >           }
> >         at->attr_nxt =3D at->edat_buf;
> > -       at->attr_end =3D at->edat_buf + u32at (pa, 0x30);
> > +       grub_uint32_t edat_offset =3D u32at (pa, 0x30);
> > +       if (edat_offset >=3D n) {
> > +         grub_error (GRUB_ERR_BAD_FS, "edat offset is out of bounds");
> > +         return NULL;
> > +       }
> > +       at->attr_end =3D at->edat_buf + edat_offset;
> >         pa_end =3D at->edat_buf + n;
> >       }
> >        else
> >       {
> >         at->attr_nxt =3D at->attr_end + res_attr_data_off (pa);
> > -       at->attr_end =3D at->attr_end + u32at (pa, 4);
> > +       grub_uint32_t edat_offset =3D u32at (pa, 4);
> > +       if ((at->attr_end + edat_offset) >=3D (at->end)) {
> > +         grub_error (GRUB_ERR_BAD_FS, "edat offset is out of bounds");
> > +         return NULL;
> > +       }
> > +       at->attr_end =3D at->attr_end + edat_offset;
> >         pa_end =3D at->mft->buf + (at->mft->data->mft_size <<
> GRUB_NTFS_BLK_SHR);
> >       }
> >        at->flags |=3D GRUB_NTFS_AF_ALST;
> > @@ -470,7 +486,7 @@ find_attr (struct grub_ntfs_attr *at, grub_uint8_t
> attr)
> >           at->attr_nxt =3D NULL;
> >       }
> >
> > -      if (at->attr_nxt >=3D at->attr_end || at->attr_nxt =3D=3D NULL)
> > +      if ((at->attr_nxt + GRUB_NTFS_ATTRIBUTE_HEADER_SIZE) >=3D
> at->attr_end || at->attr_nxt =3D=3D NULL)
> >       return NULL;
> >
> >        if ((at->flags & GRUB_NTFS_AF_MMFT) && (attr =3D=3D
> GRUB_NTFS_AT_DATA))
> > @@ -537,13 +553,16 @@ locate_attr (struct grub_ntfs_attr *at, struct
> grub_ntfs_file *mft,
> >      return NULL;
> >    if ((at->flags & GRUB_NTFS_AF_ALST) =3D=3D 0)
> >      {
> > +      /* Used to make sure we're not stuck in a loop. */
> > +      grub_uint8_t *last_pa =3D NULL;
>
> Missing empty line...
>
> >        while (1)
> >       {
> >         pa =3D find_attr (at, attr);
> > -       if (pa =3D=3D NULL)
> > +       if (pa =3D=3D NULL || pa =3D=3D last_pa)
> >           break;
> >         if (at->flags & GRUB_NTFS_AF_ALST)
> >           return pa;
> > +       last_pa =3D pa;
> >       }
> >        grub_errno =3D GRUB_ERR_NONE;
> >        free_attr (at);
> > @@ -639,6 +658,7 @@ read_data (struct grub_ntfs_attr *at, grub_uint8_t
> *pa, grub_uint8_t *dest,
> >          grub_disk_read_hook_t read_hook, void *read_hook_data)
> >  {
> >    struct grub_ntfs_rlst cc, *ctx;
> > +  grub_uint8_t *end_ptr =3D (pa + len);
> >
> >    if (len =3D=3D 0)
> >      return 0;
> > @@ -671,7 +691,13 @@ read_data (struct grub_ntfs_attr *at, grub_uint8_t
> *pa, grub_uint8_t *dest,
> >        return 0;
> >      }
> >
> > -  ctx->cur_run =3D pa + u16at (pa, 0x20);
> > +  grub_uint16_t run_offset =3D u16at (pa, 0x20);
>
> Please move variable definition to proper place...
>
> Daniel
>

--000000000000d643cc0635b0fb1a
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">I&#39;ve sent out a v3 just now with fixes for these.<div>=
<br></div><div>Thanks,</div><div>Andrew</div></div><br><div class=3D"gmail_=
quote gmail_quote_container"><div dir=3D"ltr" class=3D"gmail_attr">On Tue, =
May 20, 2025 at 11:34=E2=80=AFAM Daniel Kiper &lt;<a href=3D"mailto:daniel.=
kiper@oracle.com">daniel.kiper@oracle.com</a>&gt; wrote:<br></div><blockquo=
te class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-left:1px =
solid rgb(204,204,204);padding-left:1ex">I think you should change the orde=
r of this patch and patch #3.<br>
<br>
On Mon, May 19, 2025 at 09:03:18PM -0500, Andrew Hamilton wrote:<br>
&gt; Correct several memory access violations and hangs found during fuzzin=
g.<br>
&gt; The issues fixed here could occur if certain specific malformed NTFS<b=
r>
&gt; file systems were presented to GRUB. Currently, GRUB does not allow NT=
FS<br>
&gt; file system access when lockdown mode is enforced, so these should be =
of<br>
&gt; minimal impact.<br>
&gt;<br>
&gt; The changes made in this commit generally correct issues where pointer=
s<br>
&gt; into data buffers were being calculated using lengths read from the<br=
>
&gt; NTFS file system without sufficient bounds / sanity checking; attempti=
ng<br>
&gt; to iterate through a buffer using a length read from the NTFS file sys=
tem<br>
&gt; without confirming the length is larger than 0 (possible hang / infini=
te<br>
&gt; loop); or attempting to access elements of a structure to free them, w=
hen<br>
&gt; the structure pointer is null.<br>
<br>
s/null/NULL/<br>
<br>
Is it possible to group the changes logically and put them in<br>
separate patches? The leftovers can be put into one last patch.<br>
<br>
&gt; Signed-off-by: Andrew Hamilton &lt;<a href=3D"mailto:adhamilt@gmail.co=
m" target=3D"_blank">adhamilt@gmail.com</a>&gt;<br>
&gt; ---<br>
&gt;=C2=A0 grub-core/fs/ntfs.c | 95 ++++++++++++++++++++++++++++++++++++++-=
------<br>
&gt;=C2=A0 1 file changed, 80 insertions(+), 15 deletions(-)<br>
&gt;<br>
&gt; diff --git a/grub-core/fs/ntfs.c b/grub-core/fs/ntfs.c<br>
&gt; index 0d087acd8..45fff2400 100644<br>
&gt; --- a/grub-core/fs/ntfs.c<br>
&gt; +++ b/grub-core/fs/ntfs.c<br>
&gt; @@ -246,6 +246,7 @@ fixup (grub_uint8_t *buf, grub_size_t len, const g=
rub_uint8_t *magic)<br>
&gt;=C2=A0 =C2=A0 grub_uint16_t ss;<br>
&gt;=C2=A0 =C2=A0 grub_uint8_t *pu;<br>
&gt;=C2=A0 =C2=A0 grub_uint16_t us;<br>
&gt; +=C2=A0 grub_uint16_t pu_offset;<br>
&gt;<br>
&gt;=C2=A0 =C2=A0 COMPILE_TIME_ASSERT ((1 &lt;&lt; GRUB_NTFS_BLK_SHR) =3D=
=3D GRUB_DISK_SECTOR_SIZE);<br>
&gt;<br>
&gt; @@ -255,7 +256,10 @@ fixup (grub_uint8_t *buf, grub_size_t len, const =
grub_uint8_t *magic)<br>
&gt;=C2=A0 =C2=A0 ss =3D u16at (buf, 6) - 1;<br>
&gt;=C2=A0 =C2=A0 if (ss !=3D len)<br>
&gt;=C2=A0 =C2=A0 =C2=A0 return grub_error (GRUB_ERR_BAD_FS, &quot;size not=
 match&quot;);<br>
&gt; -=C2=A0 pu =3D buf + u16at (buf, 4);<br>
&gt; +=C2=A0 pu_offset =3D u16at (buf, 4);<br>
&gt; +=C2=A0 if (pu_offset &gt;=3D (len * GRUB_DISK_SECTOR_SIZE - (2 * ss))=
)<br>
&gt; +=C2=A0 =C2=A0 return grub_error (GRUB_ERR_BAD_FS, &quot;pu offset siz=
e incorrect&quot;);<br>
&gt; +=C2=A0 pu =3D buf + pu_offset;<br>
&gt;=C2=A0 =C2=A0 us =3D u16at (pu, 0);<br>
&gt;=C2=A0 =C2=A0 buf -=3D 2;<br>
&gt;=C2=A0 =C2=A0 while (ss &gt; 0)<br>
&gt; @@ -373,6 +377,7 @@ find_attr (struct grub_ntfs_attr *at, grub_uint8_t=
 attr)<br>
&gt;<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0new_pos =3D &amp;at-&gt=
;emft_buf[first_attr_off (at-&gt;emft_buf)];<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0end =3D &amp;at-&gt;emf=
t_buf[emft_buf_size];<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0at-&gt;end =3D end;<br>
&gt;<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0while (new_pos &amp;&am=
p; *new_pos !=3D 0xFF)<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
&gt; @@ -395,7 +400,8 @@ find_attr (struct grub_ntfs_attr *at, grub_uint8_t=
 attr)<br>
&gt;=C2=A0 =C2=A0 =C2=A0 }<br>
&gt;=C2=A0 =C2=A0 at-&gt;attr_cur =3D at-&gt;attr_nxt;<br>
&gt;=C2=A0 =C2=A0 mft_end =3D at-&gt;mft-&gt;buf + (at-&gt;mft-&gt;data-&gt=
;mft_size &lt;&lt; GRUB_NTFS_BLK_SHR);<br>
&gt; -=C2=A0 while (at-&gt;attr_cur &gt;=3D at-&gt;mft-&gt;buf &amp;&amp; a=
t-&gt;attr_cur &lt; mft_end &amp;&amp; *at-&gt;attr_cur !=3D 0xFF)<br>
&gt; +=C2=A0 while (at-&gt;attr_cur &gt;=3D at-&gt;mft-&gt;buf &amp;&amp; a=
t-&gt;attr_cur &lt; (mft_end - 4)<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&amp;&amp; *at-&gt;attr_cur !=3D 0x=
FF)<br>
&gt;=C2=A0 =C2=A0 =C2=A0 {<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 /* We can&#39;t use validate_attribute here=
 because this logic<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0* seems to be used for both parsing t=
hrough attributes<br>
&gt; @@ -412,7 +418,7 @@ find_attr (struct grub_ntfs_attr *at, grub_uint8_t=
 attr)<br>
&gt;<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 if (*at-&gt;attr_cur =3D=3D GRUB_NTFS_AT_AT=
TRIBUTE_LIST)<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0at-&gt;attr_end =3D at-&gt;attr_cur;<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 if ((*at-&gt;attr_cur =3D=3D attr) || (attr =3D=
=3D 0))<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 if ((*at-&gt;attr_cur =3D=3D attr) || (attr =3D=
=3D 0) || (nsize =3D=3D 0))<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0return at-&gt;attr_cur;<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 at-&gt;attr_cur =3D at-&gt;attr_nxt;<br>
&gt;=C2=A0 =C2=A0 =C2=A0 }<br>
&gt; @@ -442,13 +448,23 @@ find_attr (struct grub_ntfs_attr *at, grub_uint8=
_t attr)<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0return NULL;<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0at-&gt;attr_nxt =3D at-&gt;edat_buf;<=
br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0at-&gt;attr_end =3D at-&gt;edat_buf + u32a=
t (pa, 0x30);<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0grub_uint32_t edat_offset =3D u32at (pa, 0=
x30);<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0if (edat_offset &gt;=3D n) {<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_error (GRUB_ERR_BAD_FS, &quot;=
edat offset is out of bounds&quot;);<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0return NULL;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0at-&gt;attr_end =3D at-&gt;edat_buf + edat=
_offset;<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0pa_end =3D at-&gt;edat_buf + n;<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 else<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0at-&gt;attr_nxt =3D at-&gt;attr_end +=
 res_attr_data_off (pa);<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0at-&gt;attr_end =3D at-&gt;attr_end + u32a=
t (pa, 4);<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0grub_uint32_t edat_offset =3D u32at (pa, 4=
);<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0if ((at-&gt;attr_end + edat_offset) &gt;=
=3D (at-&gt;end)) {<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_error (GRUB_ERR_BAD_FS, &quot;=
edat offset is out of bounds&quot;);<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0return NULL;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0at-&gt;attr_end =3D at-&gt;attr_end + edat=
_offset;<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0pa_end =3D at-&gt;mft-&gt;buf + (at-&=
gt;mft-&gt;data-&gt;mft_size &lt;&lt; GRUB_NTFS_BLK_SHR);<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 at-&gt;flags |=3D GRUB_NTFS_AF_ALST;<br>
&gt; @@ -470,7 +486,7 @@ find_attr (struct grub_ntfs_attr *at, grub_uint8_t=
 attr)<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0at-&gt;attr_nxt =3D NULL;<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
&gt;<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 if (at-&gt;attr_nxt &gt;=3D at-&gt;attr_end || a=
t-&gt;attr_nxt =3D=3D NULL)<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 if ((at-&gt;attr_nxt + GRUB_NTFS_ATTRIBUTE_HEADE=
R_SIZE) &gt;=3D at-&gt;attr_end || at-&gt;attr_nxt =3D=3D NULL)<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0return NULL;<br>
&gt;<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 if ((at-&gt;flags &amp; GRUB_NTFS_AF_MMFT) =
&amp;&amp; (attr =3D=3D GRUB_NTFS_AT_DATA))<br>
&gt; @@ -537,13 +553,16 @@ locate_attr (struct grub_ntfs_attr *at, struct g=
rub_ntfs_file *mft,<br>
&gt;=C2=A0 =C2=A0 =C2=A0 return NULL;<br>
&gt;=C2=A0 =C2=A0 if ((at-&gt;flags &amp; GRUB_NTFS_AF_ALST) =3D=3D 0)<br>
&gt;=C2=A0 =C2=A0 =C2=A0 {<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 /* Used to make sure we&#39;re not stuck in a lo=
op. */<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 grub_uint8_t *last_pa =3D NULL;<br>
<br>
Missing empty line...<br>
<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 while (1)<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0pa =3D find_attr (at, attr);<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0if (pa =3D=3D NULL)<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0if (pa =3D=3D NULL || pa =3D=3D last_pa)<b=
r>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0break;<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (at-&gt;flags &amp; GRUB_NTFS_AF_A=
LST)<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0return pa;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0last_pa =3D pa;<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_errno =3D GRUB_ERR_NONE;<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 free_attr (at);<br>
&gt; @@ -639,6 +658,7 @@ read_data (struct grub_ntfs_attr *at, grub_uint8_t=
 *pa, grub_uint8_t *dest,<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_disk_read_hook_t read_hook, voi=
d *read_hook_data)<br>
&gt;=C2=A0 {<br>
&gt;=C2=A0 =C2=A0 struct grub_ntfs_rlst cc, *ctx;<br>
&gt; +=C2=A0 grub_uint8_t *end_ptr =3D (pa + len);<br>
&gt;<br>
&gt;=C2=A0 =C2=A0 if (len =3D=3D 0)<br>
&gt;=C2=A0 =C2=A0 =C2=A0 return 0;<br>
&gt; @@ -671,7 +691,13 @@ read_data (struct grub_ntfs_attr *at, grub_uint8_=
t *pa, grub_uint8_t *dest,<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 return 0;<br>
&gt;=C2=A0 =C2=A0 =C2=A0 }<br>
&gt;<br>
&gt; -=C2=A0 ctx-&gt;cur_run =3D pa + u16at (pa, 0x20);<br>
&gt; +=C2=A0 grub_uint16_t run_offset =3D u16at (pa, 0x20);<br>
<br>
Please move variable definition to proper place...<br>
<br>
Daniel<br>
</blockquote></div>

--000000000000d643cc0635b0fb1a--


--===============5833956529195105731==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============5833956529195105731==--

