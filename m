Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id BCDACC282EC
	for <grub-devel@archiver.kernel.org>; Tue, 18 Mar 2025 14:23:36 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tuXqb-0003SM-1p; Tue, 18 Mar 2025 10:23:14 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1tuXqT-0003Mv-BS
 for grub-devel@gnu.org; Tue, 18 Mar 2025 10:23:05 -0400
Received: from mail-ed1-x52e.google.com ([2a00:1450:4864:20::52e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1tuXqQ-0000bu-2G
 for grub-devel@gnu.org; Tue, 18 Mar 2025 10:23:04 -0400
Received: by mail-ed1-x52e.google.com with SMTP id
 4fb4d7f45d1cf-5dc89df7eccso9468845a12.3
 for <grub-devel@gnu.org>; Tue, 18 Mar 2025 07:23:01 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1742307779; x=1742912579; darn=gnu.org;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:from:to:cc:subject:date:message-id:reply-to;
 bh=O2WeD7+sMmLkVBiG1B7q84oF/WERX5wKOgQ6Rl/IIy0=;
 b=KLuTAy0S1JzUY5CdD7EE6Ak3UTj8KmRnrF5sFuqKNHfLGDGahbGYKTaK7AWNCjCymi
 d/eLWxcr68ArZX0l4JG4EAQzB2LN0JN1jSoVHHxIFMz99L5IDuxKUCv1fQR2OqacIGGe
 3zBPMYGo2GsWO3vQeOUcHQCpHjnlLVCVTfCIY953kBJHF7mWS/B6wmCnFfthFwor4R8k
 4mTXCsRPritJPZyUVy+6ZQWOALaZQAYnxKMgWXeewxtIuA2h3Al4l/qhchBJ146BGTba
 CRXWFZwjwYSH7MWNREpnLZlZrfMHXJohH+G9QWMalP84DDxGa9KOxEXmwspeQn1Hfvnn
 Cglw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1742307779; x=1742912579;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=O2WeD7+sMmLkVBiG1B7q84oF/WERX5wKOgQ6Rl/IIy0=;
 b=O+zzMnuuRlKAwLViUkupUtYju7FnfJJCw75B6A6QVcL87raEk85diTIylcd5g2TDOA
 Y1f/n1RkEl83tJrVdbW49vSOZRLgbCndjR94gZyzP8fa/gIo5/E89H/Z4DnPqj0NMQ11
 2dCQa+HVNacRYtyIB2nKdIe9DfcPU6LD46/s6rogsUNCgcmxYSet2VsA4wgRj0GwQopY
 yKY+PKtA0gk3RJuy2739lsJADt5XK5oEPQcCwiJcBjDbZHF4Lc0LM2aB0PgJj5xi3iVy
 7M7wCp5rJmD1QrPgourNvbO8dWg+UKqHA5UpYkJ9Nq6IqmE14R6wWfmFE0svDFcfwTJt
 q7Nw==
X-Gm-Message-State: AOJu0YycIKZnPinl/6lavtdBMHhyTLbHmcAdGehWYSddNH63jEXn2Ww4
 rBl5zVvR7OBo102nY6sKAsd4ykTNQwGIzLh4OUyOph8kPezJupnHdvT50dLeQvoIiTYr4ZEw0Pe
 NYAToI98EJPTkTiEwZIVHxKPQUEvBzQ==
X-Gm-Gg: ASbGnctQJMUK/I8ACm4+NJzf5FR2TNzMTigfp2VorXbOb02/9r9o+thQt45gUg7RoB0
 YATWnj5RM1sa3HDBQ+bQhJZOAvd5rH8at99PA4kjZBLyyAhG8emrIo44S6eBVGbiHr8pIr1fOFO
 0RelcEBskDz/GokLwXSLvp7Rwm6g==
X-Google-Smtp-Source: AGHT+IFoPI22Ws7FqFw8M39hPF8T4iRcB+SdnYQEvKz9Eb68G/LdLupec76R4XcSiw54ooPD1UxCveTlcbxQlKcRcAk=
X-Received: by 2002:a17:907:6ea9:b0:ac1:e759:fbf2 with SMTP id
 a640c23a62f3a-ac330105cb1mr1775516066b.7.1742307779027; Tue, 18 Mar 2025
 07:22:59 -0700 (PDT)
MIME-Version: 1.0
References: <20250228130739.84606-2-b@horn.uk>
 <CAEaD8JOed3Sr2_MQAhnoWkHLFao-y8UyVBc8WK-WzA1F8Kvpaw@mail.gmail.com>
 <84ec51e6-1bf8-4658-8c40-50d54951af47@horn.uk>
 <CA+04=DaTj5yZ9wD7HY1ac6wtGDobjys1UwLVS9-cmvW3M1QR8A@mail.gmail.com>
In-Reply-To: <CA+04=DaTj5yZ9wD7HY1ac6wtGDobjys1UwLVS9-cmvW3M1QR8A@mail.gmail.com>
From: Andrew Hamilton <adhamilt@gmail.com>
Date: Tue, 18 Mar 2025 09:22:46 -0500
X-Gm-Features: AQ5f1JqnX8-EZtnD8JWa8qPHfAguKjcCKtvaJblOimJroN5laRLf93vKcv5fFk4
Message-ID: <CA+04=DY_9fPM_qxxK=fu9eFQvJG-wniLBB7A6Z_XbaNxBjSWdg@mail.gmail.com>
Subject: Re: [PATCH] fs/ntfs: Check at->attr_cur after calling next_attribute()
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: phcoder@gmail.com
Received-SPF: pass client-ip=2a00:1450:4864:20::52e;
 envelope-from=adhamilt@gmail.com; helo=mail-ed1-x52e.google.com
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
Content-Type: multipart/mixed; boundary="===============8411998412758177501=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============8411998412758177501==
Content-Type: multipart/alternative; boundary="00000000000042308206309ea441"

--00000000000042308206309ea441
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Unless someone else is already working on this, I started working on a
patch for this as well as fixes to correct the NTFS Grub test failures -
I=E2=80=99ll hopefully submit something for review in a few days.

Once it is available - any additional testing that can be done would be
appreciated.

Thanks,
Andrew

On Mon, Mar 17, 2025 at 7:47=E2=80=AFAM Andrew Hamilton <adhamilt@gmail.com=
> wrote:

> For some fuzzers I=E2=80=99m working on, l happened to run into the same =
issue
> this patch is addressing and used a fix similar to what Vladimir suggeste=
d
> (keeping mft_end check and adding attr_cur !=3D NULL check). This fixes t=
he
> issue for me in my fuzzer so far.
>
> Thanks,
> Andrew
>
> On Fri, Feb 28, 2025 at 7:12=E2=80=AFPM B Horn <b@horn.uk> wrote:
>
>>
>> On 28/02/2025 22:17, Vladimir 'phcoder' Serbinenko wrote:
>> > Why do you remove boundary check? Maybe it's better to add the second
>> > boundary check from below
>>
>> The issue stems from my original patches being rebased over `fs/ntfs:
>> Fix out-of-bounds read`, with both my patches and that commit fixing the
>> same fuzzed NTFS issue in the while-loop. I felt it was better to get it
>> to known good state as I verified my original patches against quite a
>> few NTFS volumes including several that caused the original OOB reads.
>>
>> Keeping the mft_end checks doesn't hurt after adding the attr_cur check
>> back in, just not much point as at->end should always be the same value.
>>
>> >
>> > Le ven. 28 f=C3=A9vr. 2025, 16:11, B Horn <b@horn.uk <mailto:b@horn.uk=
>> a
>> > =C3=A9crit :
>> >
>> >     On some NTFS volumes GRUB would enter an infinite loop when
>> >     next_attribute() returned NULL, which can happen in normal cases
>> when
>> >     the end of the attribute list is reached.
>> >     This would trigger a NULL deref, but as the null page is mapped on
>> the
>> >     majority of firmware, an infinite loop would occur as the while lo=
op
>> >     didn't make any progress.
>> >
>> >     Fixing this by verifying the value of at->attr_cur on the next
>> iteration
>> >     of the loop, after it has been set to the result of
>> next_attribute().
>> >     Also removing the redundant check against mft_end as the
>> >     next_attribute() should handle that now.
>> >     A pointer to the end of the buffer is stored in at->end, which is
>> >     initialized the same way as mft_end was.
>> >
>> >     Fixes: https://savannah.gnu.org/bugs/index.php?66855 <https://
>> >     savannah.gnu.org/bugs/index.php?66855>
>> >
>> >     Reported-by: Andreas Klauer <andreas.klauer@metamorpher.de
>> >     <mailto:andreas.klauer@metamorpher.de>>
>> >     Signed-off-by: B Horn <b@horn.uk <mailto:b@horn.uk>>
>> >     ---
>> >       grub-core/fs/ntfs.c | 5 +----
>> >       1 file changed, 1 insertion(+), 4 deletions(-)
>> >
>> >     diff --git a/grub-core/fs/ntfs.c b/grub-core/fs/ntfs.c
>> >     index 960833a34..77531e627 100644
>> >     --- a/grub-core/fs/ntfs.c
>> >     +++ b/grub-core/fs/ntfs.c
>> >     @@ -311,8 +311,6 @@ free_attr (struct grub_ntfs_attr *at)
>> >       static grub_uint8_t *
>> >       find_attr (struct grub_ntfs_attr *at, grub_uint8_t attr)
>> >       {
>> >     -  grub_uint8_t *mft_end;
>> >     -
>> >         if (at->flags & GRUB_NTFS_AF_ALST)
>> >           {
>> >           retry:
>> >     @@ -386,8 +384,7 @@ find_attr (struct grub_ntfs_attr *at,
>> >     grub_uint8_t attr)
>> >             return NULL;
>> >           }
>> >         at->attr_cur =3D at->attr_nxt;
>> >     -  mft_end =3D at->mft->buf + (at->mft->data->mft_size <<
>> >     GRUB_NTFS_BLK_SHR);
>> >     -  while (at->attr_cur < mft_end && *at->attr_cur !=3D 0xFF)
>> >     +  while (at->attr_cur && *at->attr_cur !=3D 0xFF)
>> >           {
>> >             at->attr_nxt =3D next_attribute (at->attr_cur, at->end);
>> >             if (*at->attr_cur =3D=3D GRUB_NTFS_AT_ATTRIBUTE_LIST)
>> >     --
>> >     2.48.1
>> >
>> >
>> >     _______________________________________________
>> >     Grub-devel mailing list
>> >     Grub-devel@gnu.org <mailto:Grub-devel@gnu.org>
>> >     https://lists.gnu.org/mailman/listinfo/grub-devel <https://
>> >     lists.gnu.org/mailman/listinfo/grub-devel>
>> >
>> >
>> > _______________________________________________
>> > Grub-devel mailing list
>> > Grub-devel@gnu.org
>> > https://lists.gnu.org/mailman/listinfo/grub-devel
>>
>>
>> _______________________________________________
>> Grub-devel mailing list
>> Grub-devel@gnu.org
>> https://lists.gnu.org/mailman/listinfo/grub-devel
>>
>

--00000000000042308206309ea441
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto">Unless someone else is already working on this, I started=
 working on a patch for this as well as fixes to correct the NTFS Grub test=
 failures - I=E2=80=99ll hopefully submit something for review in a few day=
s.</div><div dir=3D"auto"><br></div><div dir=3D"auto">Once it is available =
- any additional testing that can be done would be appreciated.</div><div d=
ir=3D"auto"><br></div><div dir=3D"auto">Thanks,</div><div dir=3D"auto">Andr=
ew=C2=A0</div><div><br><div class=3D"gmail_quote gmail_quote_container"><di=
v dir=3D"ltr" class=3D"gmail_attr">On Mon, Mar 17, 2025 at 7:47=E2=80=AFAM =
Andrew Hamilton &lt;<a href=3D"mailto:adhamilt@gmail.com">adhamilt@gmail.co=
m</a>&gt; wrote:<br></div><blockquote class=3D"gmail_quote" style=3D"margin=
:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex"><div dir=3D"auto">=
For some fuzzers I=E2=80=99m working on, l happened to run into the same is=
sue this patch is addressing and used a fix similar to what Vladimir sugges=
ted (keeping mft_end check and adding attr_cur !=3D NULL check). This fixes=
 the issue for me in my fuzzer so far.</div><div dir=3D"auto"><br></div><di=
v dir=3D"auto">Thanks,</div><div dir=3D"auto">Andrew=C2=A0</div><div><br><d=
iv class=3D"gmail_quote"><div dir=3D"ltr" class=3D"gmail_attr">On Fri, Feb =
28, 2025 at 7:12=E2=80=AFPM B Horn &lt;<a href=3D"mailto:b@horn.uk" target=
=3D"_blank">b@horn.uk</a>&gt; wrote:<br></div><blockquote class=3D"gmail_qu=
ote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex=
"><br>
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
</blockquote></div></div>

--00000000000042308206309ea441--


--===============8411998412758177501==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============8411998412758177501==--

