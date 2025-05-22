Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id F033EC54756
	for <grub-devel@archiver.kernel.org>; Thu, 22 May 2025 03:23:07 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uHwWL-0003mS-SG; Wed, 21 May 2025 23:23:01 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1uHwWK-0003m8-OZ
 for grub-devel@gnu.org; Wed, 21 May 2025 23:23:00 -0400
Received: from mail-ej1-x633.google.com ([2a00:1450:4864:20::633])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1uHwWH-0001Su-E4
 for grub-devel@gnu.org; Wed, 21 May 2025 23:23:00 -0400
Received: by mail-ej1-x633.google.com with SMTP id
 a640c23a62f3a-ad560321ed9so592511966b.1
 for <grub-devel@gnu.org>; Wed, 21 May 2025 20:22:56 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1747884175; x=1748488975; darn=gnu.org;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:from:to:cc:subject:date:message-id:reply-to;
 bh=QCLkX/FhLVPKBoJblq6ROxeRkMxke9TuHV517HZAWkA=;
 b=BKdJZlN9Ecw7g1LMtaFt+PhH3u4xVGih7ewC4EKZR2YufSDXv+P0PVutrSv4AIDzqe
 +WzIFQVDBkBjyWmxM5op07BXRmaTxFE2Fr7qoW66HVUf/+wAjD4wFOSwGLiKOX58q2GH
 /j3BW/9MYoqnWnxdBHFuq5OvdLvI34EJfdmlFBDQiThfalP3whzgSBaMA16gGlp5BtIM
 MZ4MCYEJBhiRiFmGDxtb3gGHHVPTu+cBBy/E+4osaLnbTHzpJO9nAtFAlpb59WuH+7hE
 4s97U2PpujBUcFKyyQ5tONJWqMT2KZBR6ftB7J3Zw5smLbBSjRrWYG6hmdp/j+QgWoV4
 vxKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1747884175; x=1748488975;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=QCLkX/FhLVPKBoJblq6ROxeRkMxke9TuHV517HZAWkA=;
 b=cPJoXY/glahK7aFUFJpVWvhQ0CBeuJoqWF2EoI28kIiA5O3KteS59BJl6snXut3ydb
 EC50CYq2WtPxMNkBSVCmApzZWAUjJKUjpIUp1amySRYE/ONWd3zPogSYQ3vCSMHS7TvL
 qjsfQOz4Yz4JXZoq1lbAVfnYVt6TREdFE86J+1vExfmd97Nxe3zmNjXujSNFP2vsZYwH
 1Y8Bra3XtT+nzg3N+icPwxcjdIWFZuM4uIxjXj5EtYpuusZhjVsAzuQYCuzuD+tttWxX
 LMp3ZTFqBIynzW1tX09l3ctAaeG5YD7Xyga3FCKUXE+vOkijxkRcbDp8ibz814CXwaY4
 kgbw==
X-Gm-Message-State: AOJu0YyBPfx7mHgTn5YGbZxdbvO9w4ycSIkcT7u2U06kvc+swZxX/6pR
 55cnhHJKq5cls90o44o3CBAD0jMkOMnpFGNyP1eXpj4K8bTG2xve34C2nrnjCaYwtvUtkmM+9KN
 RD+rvRP3Jc1lk14ATS1vk7OA9DsNNGxI=
X-Gm-Gg: ASbGncvHkg29V0grQKmG+LgH70DIu7mItJGDMlIC1KGptC40GFrSznAram7DX8panfk
 tjRXmAavZ0gNdfy60r0veh7qrG4ENc2FU0puxfVcviOfncBWkWcFHcsavgQOSfJwr+jfqVMc6im
 BlCuznaJKLTTr8eYgIcfRgMVxPxNfZEjUqiDI=
X-Google-Smtp-Source: AGHT+IGRaXAOVdL9O1ZwWI6w1vPWnwo4ErkhfP9WhSswQYhsqllaW0e4vUfzTyXbxxNP/Ajo6+iLROutJX+QHfqGpcg=
X-Received: by 2002:a17:906:f5a0:b0:aca:b72b:4576 with SMTP id
 a640c23a62f3a-ad52d509d1dmr2015610666b.33.1747884174895; Wed, 21 May 2025
 20:22:54 -0700 (PDT)
MIME-Version: 1.0
References: <20250520020318.24602-1-adhamilt@gmail.com>
 <20250520020318.24602-3-adhamilt@gmail.com>
 <aCylKDYfx0xJV0xT@tomti.i.net-space.pl>
In-Reply-To: <aCylKDYfx0xJV0xT@tomti.i.net-space.pl>
From: Andrew Hamilton <adhamilt@gmail.com>
Date: Wed, 21 May 2025 22:22:43 -0500
X-Gm-Features: AX0GCFvPsfaN7Nl3Qc6v5iAbkJ1XnEyjduWJdWL-WF1a0NmYK5odU-hUTdDcXyE
Message-ID: <CA+04=Da4OnQ4Tjo_XpJ17qQ4iOw=YbkUfvB9z=DQNSJ2V_h0VA@mail.gmail.com>
Subject: Re: [PATCH v2 2/4] fs/ntfs: Correct attribute vs attribute list
 validation
To: Daniel Kiper <daniel.kiper@oracle.com>
Cc: grub-devel@gnu.org, phcoder@gmail.com, development@efficientek.com
Received-SPF: pass client-ip=2a00:1450:4864:20::633;
 envelope-from=adhamilt@gmail.com; helo=mail-ej1-x633.google.com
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
Content-Type: multipart/mixed; boundary="===============0451657561909834020=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============0451657561909834020==
Content-Type: multipart/alternative; boundary="0000000000005a6f5f0635b0ff71"

--0000000000005a6f5f0635b0ff71
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

> May I ask you to stick to the GRUB coding style? [1]
I have corrected the comment style in v3.
>
> > +       at->attr_nxt =3D next_attribute (at->attr_cur, at->attr_end,
false);
> >         if ((*at->attr_cur =3D=3D attr) || (attr =3D=3D 0))
> >           {
> >             grub_uint8_t *new_pos, *end;
> > @@ -378,7 +381,9 @@ find_attr (struct grub_ntfs_attr *at, grub_uint8_t
attr)
> >                   {
> >                     return new_pos;
> >                   }
> > -               new_pos =3D next_attribute (new_pos, end);
> > +                 /* Go to the next attribute in the list but do not
validate */
> > +                 /* because this is the attribute list type. */
>
> Ditto.
I have corrected the comment style in v3.
>
> > +                 new_pos =3D next_attribute (new_pos, end, false);
> >               }
> >             grub_error (GRUB_ERR_BAD_FS,
> >                         "can\'t find 0x%X in attribute list",
> > @@ -392,7 +397,19 @@ find_attr (struct grub_ntfs_attr *at, grub_uint8_t
attr)
> >    mft_end =3D at->mft->buf + (at->mft->data->mft_size <<
GRUB_NTFS_BLK_SHR);
> >    while (at->attr_cur >=3D at->mft->buf && at->attr_cur < mft_end &&
*at->attr_cur !=3D 0xFF)
> >      {
> > -      at->attr_nxt =3D next_attribute (at->attr_cur, at->end);
> > +      /* We can't use validate_attribute here because this logic
> > +       * seems to be used for both parsing through attributes
> > +       * and attribute lists. */
>
> Ditto.
I have corrected the comment style in v3.
>
> > +      grub_uint16_t nsize =3D u16at (at->attr_cur, 4);
>
> Please do not mix code with variable definitions. Define variables (and
> initialize if needed) at the beginning of a function or a given block.
> Separate definitions with code with one empty line.
I have made this change in v3.
>
> > +      if (at->attr_cur + nsize >=3D at->end ||
> > +          at->attr_cur + GRUB_NTFS_ATTRIBUTE_HEADER_SIZE >=3D at->end)
>
> if (at->attr_cur + grub_max (GRUB_NTFS_ATTRIBUTE_HEADER_SIZE, nsize) >=3D
at->end))
I have made this change in v3.
>
> > +      {
> > +        at->attr_nxt =3D at->attr_cur;
> > +        break;
> > +      }
> > +      else
> > +        at->attr_nxt =3D at->attr_cur + nsize;
>
> Is there any chance for overflow here? And in the "if" above?
I don't see a way for an overflow to realistically happen here since this i=
s
doing pointer math to calculate a new address and the value being added is
16
bits max. I assume we're at least on a 32-bit address system so we should
be
okay assuming the memory isn't allocated less than 65536 bytes from the end
(0xFFFFFFFF).
>
> >        if (*at->attr_cur =3D=3D GRUB_NTFS_AT_ATTRIBUTE_LIST)
> >       at->attr_end =3D at->attr_cur;
> >        if ((*at->attr_cur =3D=3D attr) || (attr =3D=3D 0))
> > @@ -439,14 +456,18 @@ find_attr (struct grub_ntfs_attr *at,
grub_uint8_t attr)
> >        /* From this point on pa_end is the end of the buffer */
> >        at->end =3D pa_end;
> >
> > -      if (validate_attribute (at->attr_nxt, pa_end) =3D=3D false)
> > -     return NULL;
> > +      if (at->attr_end >=3D pa_end || at->attr_nxt >=3D pa_end)
> > +        return NULL;
> >
> >        while (at->attr_nxt)
> >       {
> >         if ((*at->attr_nxt =3D=3D attr) || (attr =3D=3D 0))
> >           break;
> > -       at->attr_nxt =3D next_attribute (at->attr_nxt, pa_end);
> > +
> > +       grub_uint16_t nxt_offset =3D u16at (at->attr_nxt, 4);
>
> Again, please move this to the beginning of this code block.
I have made this change in v3.
>
> > +       at->attr_nxt +=3D nxt_offset;
> > +       if (nxt_offset =3D=3D 0 || at->attr_nxt >=3D (pa_end - 4))
>
> I think at least "(pa_end - 4)" begs for explanation in the comment.
Added commentary for this in v3.
>
> > +         at->attr_nxt =3D NULL;
> >       }
> >
> >        if (at->attr_nxt >=3D at->attr_end || at->attr_nxt =3D=3D NULL)
> > @@ -471,7 +492,7 @@ find_attr (struct grub_ntfs_attr *at, grub_uint8_t
attr)
> >                                                 + 1));
> >         pa =3D at->attr_nxt + u16at (pa, 4);
> >
> > -       if (validate_attribute (pa, pa_end) =3D=3D true)
> > +       if (pa >=3D pa_end)
> >           pa =3D NULL;
> >
> >         while (pa)
> > @@ -490,7 +511,9 @@ find_attr (struct grub_ntfs_attr *at, grub_uint8_t
attr)
> >                  u32at (pa, 0x10) * (at->mft->data->mft_size <<
GRUB_NTFS_BLK_SHR),
> >                  at->mft->data->mft_size << GRUB_NTFS_BLK_SHR, 0, 0, 0)=
)
> >               return NULL;
> > -           pa =3D next_attribute (pa, pa_end);
> > +           pa +=3D u16at(pa, 4);
>
> When you introduce math are you sure there is no chance for overflow?
I think we should be safe from overflow here since a bit above this there i=
s
a check that includes "if ((pa >=3D pa_end) ||" that will trigger an error.=
 So
for a minimum 32-bit address system we should be safe since this is pointer
arithmetic adding a 16-bit value.
>
> And a nit, missing space before "("...
Corrected this in v3.

Thanks,
Andrew

On Tue, May 20, 2025 at 10:52=E2=80=AFAM Daniel Kiper <daniel.kiper@oracle.=
com>
wrote:

> On Mon, May 19, 2025 at 09:03:16PM -0500, Andrew Hamilton wrote:
> > Correct ntfs_test test failures around attempting to validate attribute
> > list entries as attributes. The NTFS code uses common logic in some
> > places to parse both attributes and attribute_lists which complicates
> > validation. Attribute lists contain different headers including a
> > different size of the length field (2 bytes) at offset 4 instead of the
> > 4 byte length field used in attributes at offset 4. There are other
> > differences as well, but attempting to validate attribute list types
> > using attribute header validation was causing failure of the NTFS test
> > suite. This change restores some of the validation logic which may be
> > shared between attributes and attribute lists to be closer to the
> > original logic prior to fixes for previous CVEs. A following commit wil=
l
> > address some of the implications of removing this validation logic by
> > correcting some fuzzer failures (some which are exposed by removing the
> > validation in some of the cases).
> >
> > Fixes: 067b6d225 (fs/ntfs: Implement attribute verification)
> >
> > Signed-off-by: Andrew Hamilton <adhamilt@gmail.com>
> > ---
> >  grub-core/fs/ntfs.c | 45 ++++++++++++++++++++++++++++++++++-----------
> >  1 file changed, 34 insertions(+), 11 deletions(-)
> >
> > diff --git a/grub-core/fs/ntfs.c b/grub-core/fs/ntfs.c
> > index 3eb70111b..0d087acd8 100644
> > --- a/grub-core/fs/ntfs.c
> > +++ b/grub-core/fs/ntfs.c
> > @@ -219,7 +219,7 @@ validate_attribute (grub_uint8_t *attr, void *end)
> >
> >  /* Return the next attribute if it exists, otherwise return NULL. */
> >  static grub_uint8_t *
> > -next_attribute (grub_uint8_t *curr_attribute, void *end)
> > +next_attribute (grub_uint8_t *curr_attribute, void *end, bool validate=
)
> >  {
> >    grub_uint8_t *next =3D curr_attribute;
> >
> > @@ -231,7 +231,7 @@ next_attribute (grub_uint8_t *curr_attribute, void
> *end)
> >      return NULL;
> >
> >    next +=3D u16at (curr_attribute, 4);
> > -  if (validate_attribute (next, end) =3D=3D false)
> > +  if (validate && validate_attribute (next, end) =3D=3D false)
> >      return NULL;
> >
> >    return next;
> > @@ -316,13 +316,16 @@ find_attr (struct grub_ntfs_attr *at, grub_uint8_=
t
> attr)
> >  {
> >    grub_uint8_t *mft_end;
> >
> > +  /* GRUB_NTFS_AF_ALST indicates the attribute list type */
> >    if (at->flags & GRUB_NTFS_AF_ALST)
> >      {
> >      retry:
> >        while (at->attr_nxt)
> >       {
> >         at->attr_cur =3D at->attr_nxt;
> > -       at->attr_nxt =3D next_attribute (at->attr_cur, at->attr_end);
> > +       /* Go to the next attribute in the list but do not validate */
> > +       /* because this is the attribute list type. */
>
> May I ask you to stick to the GRUB coding style? [1]
>
> > +       at->attr_nxt =3D next_attribute (at->attr_cur, at->attr_end,
> false);
> >         if ((*at->attr_cur =3D=3D attr) || (attr =3D=3D 0))
> >           {
> >             grub_uint8_t *new_pos, *end;
> > @@ -378,7 +381,9 @@ find_attr (struct grub_ntfs_attr *at, grub_uint8_t
> attr)
> >                   {
> >                     return new_pos;
> >                   }
> > -               new_pos =3D next_attribute (new_pos, end);
> > +                 /* Go to the next attribute in the list but do not
> validate */
> > +                 /* because this is the attribute list type. */
>
> Ditto.
>
> > +                 new_pos =3D next_attribute (new_pos, end, false);
> >               }
> >             grub_error (GRUB_ERR_BAD_FS,
> >                         "can\'t find 0x%X in attribute list",
> > @@ -392,7 +397,19 @@ find_attr (struct grub_ntfs_attr *at, grub_uint8_t
> attr)
> >    mft_end =3D at->mft->buf + (at->mft->data->mft_size <<
> GRUB_NTFS_BLK_SHR);
> >    while (at->attr_cur >=3D at->mft->buf && at->attr_cur < mft_end &&
> *at->attr_cur !=3D 0xFF)
> >      {
> > -      at->attr_nxt =3D next_attribute (at->attr_cur, at->end);
> > +      /* We can't use validate_attribute here because this logic
> > +       * seems to be used for both parsing through attributes
> > +       * and attribute lists. */
>
> Ditto.
>
> > +      grub_uint16_t nsize =3D u16at (at->attr_cur, 4);
>
> Please do not mix code with variable definitions. Define variables (and
> initialize if needed) at the beginning of a function or a given block.
> Separate definitions with code with one empty line.
>
> > +      if (at->attr_cur + nsize >=3D at->end ||
> > +          at->attr_cur + GRUB_NTFS_ATTRIBUTE_HEADER_SIZE >=3D at->end)
>
> if (at->attr_cur + grub_max (GRUB_NTFS_ATTRIBUTE_HEADER_SIZE, nsize) >=3D
> at->end))
>
> > +      {
> > +        at->attr_nxt =3D at->attr_cur;
> > +        break;
> > +      }
> > +      else
> > +        at->attr_nxt =3D at->attr_cur + nsize;
>
> Is there any chance for overflow here? And in the "if" above?
>
> >        if (*at->attr_cur =3D=3D GRUB_NTFS_AT_ATTRIBUTE_LIST)
> >       at->attr_end =3D at->attr_cur;
> >        if ((*at->attr_cur =3D=3D attr) || (attr =3D=3D 0))
> > @@ -439,14 +456,18 @@ find_attr (struct grub_ntfs_attr *at, grub_uint8_=
t
> attr)
> >        /* From this point on pa_end is the end of the buffer */
> >        at->end =3D pa_end;
> >
> > -      if (validate_attribute (at->attr_nxt, pa_end) =3D=3D false)
> > -     return NULL;
> > +      if (at->attr_end >=3D pa_end || at->attr_nxt >=3D pa_end)
> > +        return NULL;
> >
> >        while (at->attr_nxt)
> >       {
> >         if ((*at->attr_nxt =3D=3D attr) || (attr =3D=3D 0))
> >           break;
> > -       at->attr_nxt =3D next_attribute (at->attr_nxt, pa_end);
> > +
> > +       grub_uint16_t nxt_offset =3D u16at (at->attr_nxt, 4);
>
> Again, please move this to the beginning of this code block.
>
> > +       at->attr_nxt +=3D nxt_offset;
> > +       if (nxt_offset =3D=3D 0 || at->attr_nxt >=3D (pa_end - 4))
>
> I think at least "(pa_end - 4)" begs for explanation in the comment.
>
> > +         at->attr_nxt =3D NULL;
> >       }
> >
> >        if (at->attr_nxt >=3D at->attr_end || at->attr_nxt =3D=3D NULL)
> > @@ -471,7 +492,7 @@ find_attr (struct grub_ntfs_attr *at, grub_uint8_t
> attr)
> >                                                 + 1));
> >         pa =3D at->attr_nxt + u16at (pa, 4);
> >
> > -       if (validate_attribute (pa, pa_end) =3D=3D true)
> > +       if (pa >=3D pa_end)
> >           pa =3D NULL;
> >
> >         while (pa)
> > @@ -490,7 +511,9 @@ find_attr (struct grub_ntfs_attr *at, grub_uint8_t
> attr)
> >                  u32at (pa, 0x10) * (at->mft->data->mft_size <<
> GRUB_NTFS_BLK_SHR),
> >                  at->mft->data->mft_size << GRUB_NTFS_BLK_SHR, 0, 0, 0)=
)
> >               return NULL;
> > -           pa =3D next_attribute (pa, pa_end);
> > +           pa +=3D u16at(pa, 4);
>
> When you introduce math are you sure there is no chance for overflow?
>
> And a nit, missing space before "("...
>
> Daniel
>
> [1]
> https://www.gnu.org/software/grub/manual/grub-dev/grub-dev.html#Comments
>

--0000000000005a6f5f0635b0ff71
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div dir=3D"ltr"><div>&gt; May I ask you to stick to the G=
RUB coding style? [1]</div><div>I have corrected the comment style in v3.</=
div><div>&gt;=C2=A0</div><div>&gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0at-&gt;=
attr_nxt =3D next_attribute (at-&gt;attr_cur, at-&gt;attr_end, false);</div=
><div>&gt; &gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if ((*at-&gt;attr_cur =3D=
=3D attr) || (attr =3D=3D 0))</div><div>&gt; &gt;=C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0{</div><div>&gt; &gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0grub_uint8_t *new_pos, *end;</div><div>&gt; &gt; @@ -378,7 +38=
1,9 @@ find_attr (struct grub_ntfs_attr *at, grub_uint8_t attr)</div><div>&=
gt; &gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0{</div><div>&gt; &gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0return new_pos;</div><div>&gt; &gt;=C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0}</div><div>&gt; &g=
t; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0new_pos =3D next=
_attribute (new_pos, end);</div><div>&gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0/* Go to the next attribute in the list =
but do not validate */</div><div>&gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0/* because this is the attribute list type. =
*/</div><div>&gt;=C2=A0</div><div>&gt; Ditto.</div><div>I have corrected th=
e comment style in v3.</div><div>&gt;=C2=A0</div><div>&gt; &gt; +=C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0new_pos =3D next_attrib=
ute (new_pos, end, false);</div><div>&gt; &gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0}</div><div>&gt; &gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0grub_error (GRUB_ERR_BAD_FS,</div><div>&gt; &gt;=C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0&quot;can\&#39;t find 0x%X in attribute list&quot;,</div><div>&gt=
; &gt; @@ -392,7 +397,19 @@ find_attr (struct grub_ntfs_attr *at, grub_uint=
8_t attr)</div><div>&gt; &gt;=C2=A0 =C2=A0 mft_end =3D at-&gt;mft-&gt;buf +=
 (at-&gt;mft-&gt;data-&gt;mft_size &lt;&lt; GRUB_NTFS_BLK_SHR);</div><div>&=
gt; &gt;=C2=A0 =C2=A0 while (at-&gt;attr_cur &gt;=3D at-&gt;mft-&gt;buf &am=
p;&amp; at-&gt;attr_cur &lt; mft_end &amp;&amp; *at-&gt;attr_cur !=3D 0xFF)=
</div><div>&gt; &gt;=C2=A0 =C2=A0 =C2=A0 {</div><div>&gt; &gt; -=C2=A0 =C2=
=A0 =C2=A0 at-&gt;attr_nxt =3D next_attribute (at-&gt;attr_cur, at-&gt;end)=
;</div><div>&gt; &gt; +=C2=A0 =C2=A0 =C2=A0 /* We can&#39;t use validate_at=
tribute here because this logic</div><div>&gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =
=C2=A0* seems to be used for both parsing through attributes</div><div>&gt;=
 &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0* and attribute lists. */</div><div>&gt;=
=C2=A0</div><div>&gt; Ditto.</div><div>I have corrected the comment style i=
n v3.</div><div>&gt;=C2=A0</div><div>&gt; &gt; +=C2=A0 =C2=A0 =C2=A0 grub_u=
int16_t nsize =3D u16at (at-&gt;attr_cur, 4);</div><div>&gt;=C2=A0</div><di=
v>&gt; Please do not mix code with variable definitions. Define variables (=
and</div><div>&gt; initialize if needed) at the beginning of a function or =
a given block.</div><div>&gt; Separate definitions with code with one empty=
 line.</div><div>I have made this change in v3.</div><div>&gt;=C2=A0</div><=
div>&gt; &gt; +=C2=A0 =C2=A0 =C2=A0 if (at-&gt;attr_cur + nsize &gt;=3D at-=
&gt;end ||</div><div>&gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 at-&gt;a=
ttr_cur + GRUB_NTFS_ATTRIBUTE_HEADER_SIZE &gt;=3D at-&gt;end)</div><div>&gt=
;=C2=A0</div><div>&gt; if (at-&gt;attr_cur + grub_max (GRUB_NTFS_ATTRIBUTE_=
HEADER_SIZE, nsize) &gt;=3D at-&gt;end))</div><div>I have made this change =
in v3.</div><div>&gt;=C2=A0</div><div>&gt; &gt; +=C2=A0 =C2=A0 =C2=A0 {</di=
v><div>&gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 at-&gt;attr_nxt =3D at-&gt;at=
tr_cur;</div><div>&gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 break;</div><div>&=
gt; &gt; +=C2=A0 =C2=A0 =C2=A0 }</div><div>&gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =
else</div><div>&gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 at-&gt;attr_nxt =3D a=
t-&gt;attr_cur + nsize;</div><div>&gt;=C2=A0</div><div>&gt; Is there any ch=
ance for overflow here? And in the &quot;if&quot; above?</div><div>I don&#3=
9;t see a way for an overflow to realistically happen here since this is</d=
iv><div>doing pointer math to calculate a new address and the value being a=
dded is 16</div><div>bits max. I assume we&#39;re at least on a 32-bit addr=
ess system so we should be=C2=A0</div><div>okay assuming the memory isn&#39=
;t allocated less than 65536 bytes from the end</div><div>(0xFFFFFFFF).</di=
v><div>&gt;=C2=A0</div><div>&gt; &gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 if (*at-&g=
t;attr_cur =3D=3D GRUB_NTFS_AT_ATTRIBUTE_LIST)</div><div>&gt; &gt;=C2=A0 =
=C2=A0 =C2=A0 =C2=A0at-&gt;attr_end =3D at-&gt;attr_cur;</div><div>&gt; &gt=
;=C2=A0 =C2=A0 =C2=A0 =C2=A0 if ((*at-&gt;attr_cur =3D=3D attr) || (attr =
=3D=3D 0))</div><div>&gt; &gt; @@ -439,14 +456,18 @@ find_attr (struct grub=
_ntfs_attr *at, grub_uint8_t attr)</div><div>&gt; &gt;=C2=A0 =C2=A0 =C2=A0 =
=C2=A0 /* From this point on pa_end is the end of the buffer */</div><div>&=
gt; &gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 at-&gt;end =3D pa_end;</div><div>&gt; &=
gt;</div><div>&gt; &gt; -=C2=A0 =C2=A0 =C2=A0 if (validate_attribute (at-&g=
t;attr_nxt, pa_end) =3D=3D false)</div><div>&gt; &gt; -=C2=A0 =C2=A0 =C2=A0=
return NULL;</div><div>&gt; &gt; +=C2=A0 =C2=A0 =C2=A0 if (at-&gt;attr_end =
&gt;=3D pa_end || at-&gt;attr_nxt &gt;=3D pa_end)</div><div>&gt; &gt; +=C2=
=A0 =C2=A0 =C2=A0 =C2=A0 return NULL;</div><div>&gt; &gt;</div><div>&gt; &g=
t;=C2=A0 =C2=A0 =C2=A0 =C2=A0 while (at-&gt;attr_nxt)</div><div>&gt; &gt;=
=C2=A0 =C2=A0 =C2=A0 =C2=A0{</div><div>&gt; &gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0if ((*at-&gt;attr_nxt =3D=3D attr) || (attr =3D=3D 0))</div><div>&gt=
; &gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0break;</div><div>&gt; &gt; -=
=C2=A0 =C2=A0 =C2=A0 =C2=A0at-&gt;attr_nxt =3D next_attribute (at-&gt;attr_=
nxt, pa_end);</div><div>&gt; &gt; +</div><div>&gt; &gt; +=C2=A0 =C2=A0 =C2=
=A0 =C2=A0grub_uint16_t nxt_offset =3D u16at (at-&gt;attr_nxt, 4);</div><di=
v>&gt;=C2=A0</div><div>&gt; Again, please move this to the beginning of thi=
s code block.</div><div>I have made this change in v3.</div><div>&gt;=C2=A0=
</div><div>&gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0at-&gt;attr_nxt +=3D nxt_o=
ffset;</div><div>&gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0if (nxt_offset =3D=
=3D 0 || at-&gt;attr_nxt &gt;=3D (pa_end - 4))</div><div>&gt;=C2=A0</div><d=
iv>&gt; I think at least &quot;(pa_end - 4)&quot; begs for explanation in t=
he comment.</div><div>Added commentary for this in v3.</div><div>&gt;=C2=A0=
</div><div>&gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0at-&gt;attr_nxt =3D=
 NULL;</div><div>&gt; &gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0}</div><div>&gt; &gt;<=
/div><div>&gt; &gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 if (at-&gt;attr_nxt &gt;=3D =
at-&gt;attr_end || at-&gt;attr_nxt =3D=3D NULL)</div><div>&gt; &gt; @@ -471=
,7 +492,7 @@ find_attr (struct grub_ntfs_attr *at, grub_uint8_t attr)</div>=
<div>&gt; &gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0+ 1));</div><div>&gt; &gt;=C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0pa =3D at-&gt;attr_nxt + u16at (pa, 4);</div><di=
v>&gt; &gt;</div><div>&gt; &gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0if (validate_at=
tribute (pa, pa_end) =3D=3D true)</div><div>&gt; &gt; +=C2=A0 =C2=A0 =C2=A0=
 =C2=A0if (pa &gt;=3D pa_end)</div><div>&gt; &gt;=C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0pa =3D NULL;</div><div>&gt; &gt;</div><div>&gt; &gt;=C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0while (pa)</div><div>&gt; &gt; @@ -490,7 +511,9=
 @@ find_attr (struct grub_ntfs_attr *at, grub_uint8_t attr)</div><div>&gt;=
 &gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 u32at (=
pa, 0x10) * (at-&gt;mft-&gt;data-&gt;mft_size &lt;&lt; GRUB_NTFS_BLK_SHR),<=
/div><div>&gt; &gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 at-&gt;mft-&gt;data-&gt;mft_size &lt;&lt; GRUB_NTFS_BLK_SHR, 0, 0, 0=
))</div><div>&gt; &gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0return NULL;</div><div>&gt; &gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0pa =3D next_attribute (pa, pa_end);</div><div>&gt; &gt; +=C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0pa +=3D u16at(pa, 4);</div><div>&gt;=C2=A0</div>=
<div>&gt; When you introduce math are you sure there is no chance for overf=
low?</div><div>I think we should be safe from overflow here since a bit abo=
ve this there is</div><div>a check that includes &quot;if ((pa &gt;=3D pa_e=
nd) ||&quot; that will trigger an error. So</div><div>for a minimum 32-bit =
address system we should be safe since this is pointer</div><div>arithmetic=
 adding a 16-bit value.</div><div>&gt;=C2=A0</div><div>&gt; And a nit, miss=
ing space before &quot;(&quot;...</div><div>Corrected this in v3.</div><div=
><br></div><div>Thanks,</div><div>Andrew</div></div></div><br><div class=3D=
"gmail_quote gmail_quote_container"><div dir=3D"ltr" class=3D"gmail_attr">O=
n Tue, May 20, 2025 at 10:52=E2=80=AFAM Daniel Kiper &lt;<a href=3D"mailto:=
daniel.kiper@oracle.com">daniel.kiper@oracle.com</a>&gt; wrote:<br></div><b=
lockquote class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-le=
ft:1px solid rgb(204,204,204);padding-left:1ex">On Mon, May 19, 2025 at 09:=
03:16PM -0500, Andrew Hamilton wrote:<br>
&gt; Correct ntfs_test test failures around attempting to validate attribut=
e<br>
&gt; list entries as attributes. The NTFS code uses common logic in some<br=
>
&gt; places to parse both attributes and attribute_lists which complicates<=
br>
&gt; validation. Attribute lists contain different headers including a<br>
&gt; different size of the length field (2 bytes) at offset 4 instead of th=
e<br>
&gt; 4 byte length field used in attributes at offset 4. There are other<br=
>
&gt; differences as well, but attempting to validate attribute list types<b=
r>
&gt; using attribute header validation was causing failure of the NTFS test=
<br>
&gt; suite. This change restores some of the validation logic which may be<=
br>
&gt; shared between attributes and attribute lists to be closer to the<br>
&gt; original logic prior to fixes for previous CVEs. A following commit wi=
ll<br>
&gt; address some of the implications of removing this validation logic by<=
br>
&gt; correcting some fuzzer failures (some which are exposed by removing th=
e<br>
&gt; validation in some of the cases).<br>
&gt;<br>
&gt; Fixes: 067b6d225 (fs/ntfs: Implement attribute verification)<br>
&gt;<br>
&gt; Signed-off-by: Andrew Hamilton &lt;<a href=3D"mailto:adhamilt@gmail.co=
m" target=3D"_blank">adhamilt@gmail.com</a>&gt;<br>
&gt; ---<br>
&gt;=C2=A0 grub-core/fs/ntfs.c | 45 ++++++++++++++++++++++++++++++++++-----=
------<br>
&gt;=C2=A0 1 file changed, 34 insertions(+), 11 deletions(-)<br>
&gt;<br>
&gt; diff --git a/grub-core/fs/ntfs.c b/grub-core/fs/ntfs.c<br>
&gt; index 3eb70111b..0d087acd8 100644<br>
&gt; --- a/grub-core/fs/ntfs.c<br>
&gt; +++ b/grub-core/fs/ntfs.c<br>
&gt; @@ -219,7 +219,7 @@ validate_attribute (grub_uint8_t *attr, void *end)=
<br>
&gt;<br>
&gt;=C2=A0 /* Return the next attribute if it exists, otherwise return NULL=
. */<br>
&gt;=C2=A0 static grub_uint8_t *<br>
&gt; -next_attribute (grub_uint8_t *curr_attribute, void *end)<br>
&gt; +next_attribute (grub_uint8_t *curr_attribute, void *end, bool validat=
e)<br>
&gt;=C2=A0 {<br>
&gt;=C2=A0 =C2=A0 grub_uint8_t *next =3D curr_attribute;<br>
&gt;<br>
&gt; @@ -231,7 +231,7 @@ next_attribute (grub_uint8_t *curr_attribute, void=
 *end)<br>
&gt;=C2=A0 =C2=A0 =C2=A0 return NULL;<br>
&gt;<br>
&gt;=C2=A0 =C2=A0 next +=3D u16at (curr_attribute, 4);<br>
&gt; -=C2=A0 if (validate_attribute (next, end) =3D=3D false)<br>
&gt; +=C2=A0 if (validate &amp;&amp; validate_attribute (next, end) =3D=3D =
false)<br>
&gt;=C2=A0 =C2=A0 =C2=A0 return NULL;<br>
&gt;<br>
&gt;=C2=A0 =C2=A0 return next;<br>
&gt; @@ -316,13 +316,16 @@ find_attr (struct grub_ntfs_attr *at, grub_uint8=
_t attr)<br>
&gt;=C2=A0 {<br>
&gt;=C2=A0 =C2=A0 grub_uint8_t *mft_end;<br>
&gt;<br>
&gt; +=C2=A0 /* GRUB_NTFS_AF_ALST indicates the attribute list type */<br>
&gt;=C2=A0 =C2=A0 if (at-&gt;flags &amp; GRUB_NTFS_AF_ALST)<br>
&gt;=C2=A0 =C2=A0 =C2=A0 {<br>
&gt;=C2=A0 =C2=A0 =C2=A0 retry:<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 while (at-&gt;attr_nxt)<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0at-&gt;attr_cur =3D at-&gt;attr_nxt;<=
br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0at-&gt;attr_nxt =3D next_attribute (at-&gt=
;attr_cur, at-&gt;attr_end);<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0/* Go to the next attribute in the list bu=
t do not validate */<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0/* because this is the attribute list type=
. */<br>
<br>
May I ask you to stick to the GRUB coding style? [1]<br>
<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0at-&gt;attr_nxt =3D next_attribute (at-&gt=
;attr_cur, at-&gt;attr_end, false);<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if ((*at-&gt;attr_cur =3D=3D attr) ||=
 (attr =3D=3D 0))<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_uint8_t *new_pos, =
*end;<br>
&gt; @@ -378,7 +381,9 @@ find_attr (struct grub_ntfs_attr *at, grub_uint8_t=
 attr)<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0{<=
br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0return new_pos;<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0}<=
br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0new_pos =3D ne=
xt_attribute (new_pos, end);<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0/* Go t=
o the next attribute in the list but do not validate */<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0/* beca=
use this is the attribute list type. */<br>
<br>
Ditto.<br>
<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0new_pos=
 =3D next_attribute (new_pos, end, false);<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_error (GRUB_ERR_BA=
D_FS,<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0&quot;can\&#39;t find 0x%X in attribute list&quot;,<br>
&gt; @@ -392,7 +397,19 @@ find_attr (struct grub_ntfs_attr *at, grub_uint8_=
t attr)<br>
&gt;=C2=A0 =C2=A0 mft_end =3D at-&gt;mft-&gt;buf + (at-&gt;mft-&gt;data-&gt=
;mft_size &lt;&lt; GRUB_NTFS_BLK_SHR);<br>
&gt;=C2=A0 =C2=A0 while (at-&gt;attr_cur &gt;=3D at-&gt;mft-&gt;buf &amp;&a=
mp; at-&gt;attr_cur &lt; mft_end &amp;&amp; *at-&gt;attr_cur !=3D 0xFF)<br>
&gt;=C2=A0 =C2=A0 =C2=A0 {<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 at-&gt;attr_nxt =3D next_attribute (at-&gt;attr_=
cur, at-&gt;end);<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 /* We can&#39;t use validate_attribute here beca=
use this logic<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0* seems to be used for both parsing throug=
h attributes<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0* and attribute lists. */<br>
<br>
Ditto.<br>
<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 grub_uint16_t nsize =3D u16at (at-&gt;attr_cur, =
4);<br>
<br>
Please do not mix code with variable definitions. Define variables (and<br>
initialize if needed) at the beginning of a function or a given block.<br>
Separate definitions with code with one empty line.<br>
<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 if (at-&gt;attr_cur + nsize &gt;=3D at-&gt;end |=
|<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 at-&gt;attr_cur + GRUB_NTFS_ATTRIB=
UTE_HEADER_SIZE &gt;=3D at-&gt;end)<br>
<br>
if (at-&gt;attr_cur + grub_max (GRUB_NTFS_ATTRIBUTE_HEADER_SIZE, nsize) &gt=
;=3D at-&gt;end))<br>
<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 {<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 at-&gt;attr_nxt =3D at-&gt;attr_cur;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 break;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 }<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 else<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 at-&gt;attr_nxt =3D at-&gt;attr_cur + nsi=
ze;<br>
<br>
Is there any chance for overflow here? And in the &quot;if&quot; above?<br>
<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 if (*at-&gt;attr_cur =3D=3D GRUB_NTFS_AT_AT=
TRIBUTE_LIST)<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0at-&gt;attr_end =3D at-&gt;attr_cur;<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 if ((*at-&gt;attr_cur =3D=3D attr) || (attr=
 =3D=3D 0))<br>
&gt; @@ -439,14 +456,18 @@ find_attr (struct grub_ntfs_attr *at, grub_uint8=
_t attr)<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 /* From this point on pa_end is the end of =
the buffer */<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 at-&gt;end =3D pa_end;<br>
&gt;<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 if (validate_attribute (at-&gt;attr_nxt, pa_end)=
 =3D=3D false)<br>
&gt; -=C2=A0 =C2=A0 =C2=A0return NULL;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 if (at-&gt;attr_end &gt;=3D pa_end || at-&gt;att=
r_nxt &gt;=3D pa_end)<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 return NULL;<br>
&gt;<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 while (at-&gt;attr_nxt)<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if ((*at-&gt;attr_nxt =3D=3D attr) ||=
 (attr =3D=3D 0))<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0break;<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0at-&gt;attr_nxt =3D next_attribute (at-&gt=
;attr_nxt, pa_end);<br>
&gt; +<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0grub_uint16_t nxt_offset =3D u16at (at-&gt=
;attr_nxt, 4);<br>
<br>
Again, please move this to the beginning of this code block.<br>
<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0at-&gt;attr_nxt +=3D nxt_offset;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0if (nxt_offset =3D=3D 0 || at-&gt;attr_nxt=
 &gt;=3D (pa_end - 4))<br>
<br>
I think at least &quot;(pa_end - 4)&quot; begs for explanation in the comme=
nt.<br>
<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0at-&gt;attr_nxt =3D NULL;<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
&gt;<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 if (at-&gt;attr_nxt &gt;=3D at-&gt;attr_end=
 || at-&gt;attr_nxt =3D=3D NULL)<br>
&gt; @@ -471,7 +492,7 @@ find_attr (struct grub_ntfs_attr *at, grub_uint8_t=
 attr)<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0+ 1));<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0pa =3D at-&gt;attr_nxt + u16at (pa, 4=
);<br>
&gt;<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0if (validate_attribute (pa, pa_end) =3D=3D=
 true)<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0if (pa &gt;=3D pa_end)<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0pa =3D NULL;<br>
&gt;<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0while (pa)<br>
&gt; @@ -490,7 +511,9 @@ find_attr (struct grub_ntfs_attr *at, grub_uint8_t=
 attr)<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 u32at (p=
a, 0x10) * (at-&gt;mft-&gt;data-&gt;mft_size &lt;&lt; GRUB_NTFS_BLK_SHR),<b=
r>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 at-&gt;m=
ft-&gt;data-&gt;mft_size &lt;&lt; GRUB_NTFS_BLK_SHR, 0, 0, 0))<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0return NULL;<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0pa =3D next_attribute (pa, p=
a_end);<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0pa +=3D u16at(pa, 4);<br>
<br>
When you introduce math are you sure there is no chance for overflow?<br>
<br>
And a nit, missing space before &quot;(&quot;...<br>
<br>
Daniel<br>
<br>
[1] <a href=3D"https://www.gnu.org/software/grub/manual/grub-dev/grub-dev.h=
tml#Comments" rel=3D"noreferrer" target=3D"_blank">https://www.gnu.org/soft=
ware/grub/manual/grub-dev/grub-dev.html#Comments</a><br>
</blockquote></div>

--0000000000005a6f5f0635b0ff71--


--===============0451657561909834020==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============0451657561909834020==--

