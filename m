Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id CE0F3C3ABB0
	for <grub-devel@archiver.kernel.org>; Mon,  5 May 2025 15:27:28 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uBxiy-0000rh-6c; Mon, 05 May 2025 11:27:20 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1uBxiw-0000rP-Oq
 for grub-devel@gnu.org; Mon, 05 May 2025 11:27:18 -0400
Received: from mail-ej1-x62d.google.com ([2a00:1450:4864:20::62d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1uBxiv-0000qZ-0z
 for grub-devel@gnu.org; Mon, 05 May 2025 11:27:18 -0400
Received: by mail-ej1-x62d.google.com with SMTP id
 a640c23a62f3a-ace94273f0dso83631166b.3
 for <grub-devel@gnu.org>; Mon, 05 May 2025 08:27:16 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1746458835; x=1747063635; darn=gnu.org;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:from:to:cc:subject:date:message-id:reply-to;
 bh=ONf1DDxEjuqC6Kunl4kV4IGfmme7hyq4d/jrh7z6H2w=;
 b=M1efZfjeCp2WHis4Aw5TH11RHcFnrbW5EYSGvpeUXuakrCyZ8bPWPQBsCNTdBoUAgD
 eFdOMvS3bFM8GGomEyuUIF8/XHBcr8BpBoNM6SdgEP9rHS7EM1Jv9MNVWBWw20uR7fVd
 vs5iskqLOnvornkcyCbz+uf7VFPIUFdIf6xYgRr7u7Lh69arv871N5oOukdG+XAyBSTS
 p/AN825bgsXWyA2gzg0hzbEIuoy/w/hkVIX4ESuS/fd9G/w30xg49OzfZxsghqMWQeEh
 enYglcUFCq3J0GfbbDDoCFijXgmPr8eRMm9TS5g4vs4GCk4GSsUjQR3bq6E3k4MUI6rI
 DH5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1746458835; x=1747063635;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=ONf1DDxEjuqC6Kunl4kV4IGfmme7hyq4d/jrh7z6H2w=;
 b=UqElxisvFuzmTE26ZNvtPVApO6yLe+zthFy+ruEBVFuwIgqLBjnGNqRqfUmbW2fyYR
 kBWYw9E7M62eMXPRBS4O9gsjCTK2qqhldjVYUK5sKTE2MIcSqXBteIvvAOB1ofQRg/jr
 NzWxPnY3wZA1i2JceLuXoBWiRJ99UJ0oyH1p/CodRika6wviUZ5XHgy6P6UtStyZnnn8
 PEPHRUvtWeBSlJ31rsyFhQdCIJk+gt0z2iFczWnPRQiXPYrUoPQ7xuY0aIy2RAnKcKpb
 JJsLBWgKa0t1o42lwtmOiFkJaQG7BXN5FiJMeyael7PGkHW/rySGGegKVrGJ0FTa/WpJ
 mtNg==
X-Forwarded-Encrypted: i=1;
 AJvYcCX8juHMw1JPCyv2A8DTBVJwmnTVE9J2KAF0UXlEQBd2/xNdnp0EXvZbeV+AGbAY+03j3OEyg3HjXMBw@gnu.org
X-Gm-Message-State: AOJu0YwE4ToKh/SKPIfcTnPXPkVHgpjuKXrpoKZ4s6tFMvwCFT5RvVbV
 J6ffKwxMToh6kxvQjCfmRSNfwHcoOLeGxH/MqMpx2nEryrp2AA8qGdOhOuGExkIXN/gSV/zkQEM
 OL5hmHOrxXp75DrWbKPltCNsSxNxPlg==
X-Gm-Gg: ASbGncsOk1f+6sSSCH2XDBOld2ybWZ9dP97Zz1oZkrV5t2xkftdXwKZzGcjUsvjvqKQ
 TmXOywSeydviXlw/lH5IioIrAz/VvjAfnKCMn//lboBPdytEF8rJHfQSVe1xHGhoL+ZJia7FZC7
 MwL6Jbfy61dvxoYEDezoiwyg==
X-Google-Smtp-Source: AGHT+IHiXW8S6zYEvzkC57R5yEO1xxiL9LqX/wUh7y5nL0J7RLChnPA6u4hyRPOBom6FfN7XNvkQpe264dNoLinusX8=
X-Received: by 2002:a17:907:2cc2:b0:ac2:6910:a12f with SMTP id
 a640c23a62f3a-ad1a4abba70mr720311966b.46.1746458834569; Mon, 05 May 2025
 08:27:14 -0700 (PDT)
MIME-Version: 1.0
References: <20250503080217.12785-1-phcoder@gmail.com>
 <20250505102227.169aecc0@crass-HP-ZBook-15-G2>
In-Reply-To: <20250505102227.169aecc0@crass-HP-ZBook-15-G2>
From: Andrew Hamilton <adhamilt@gmail.com>
Date: Mon, 5 May 2025 10:27:03 -0500
X-Gm-Features: ATxdqUFzvFB89b_ctL8XCS4uqO_le3Z1eCqGrXmWHLp81dVnOo0gdKAvKG4_noc
Message-ID: <CA+04=DbeAjo0RwYER4FqNCWtZtETAFXy83M9Ff0ioVhcRBQQ8A@mail.gmail.com>
Subject: Re: [PATCH] ntfs: Fix attribute validation check
To: development@efficientek.com
Cc: Vladimir Serbinenko <phcoder@gmail.com>,
 The development of GNU GRUB <grub-devel@gnu.org>, 
 Daniel Kiper <dkiper@net-space.pl>
Received-SPF: pass client-ip=2a00:1450:4864:20::62d;
 envelope-from=adhamilt@gmail.com; helo=mail-ej1-x62d.google.com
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
Content-Type: multipart/mixed; boundary="===============5587845705930868845=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============5587845705930868845==
Content-Type: multipart/alternative; boundary="000000000000730f18063465225e"

--000000000000730f18063465225e
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Yes this matches with the first layer of the onion I also found.

The hard link fail issue seems to stem from attempting to use
validate_attribute on attribute lists instead of attributes, I=E2=80=99m wo=
rking on
a fix for that but it=E2=80=99s taking some time as it creates new fuzzer
identified flaws once changed.

Thanks
Andrew

On Mon, May 5, 2025 at 10:22=E2=80=AFAM Glenn Washburn <development@efficie=
ntek.com>
wrote:

> On Sat,  3 May 2025 08:02:07 +0000
> Vladimir Serbinenko <phcoder@gmail.com> wrote:
>
> > Without this fix GRUB doesn't see most of the files
> > on NTFS partition.
>
> I can confirm that this fixes the testing issue I mentioned in another
> thread. The ntfs filesystem tests now fail with HARDLINK FAIL, but I
> presume that's a separate issue.
>
> Tested-by: Glenn Washburn <development@efficientek.com>
>
> Glenn
>
> >
> > Signed-off-by: Vladimir Serbinenko <phcoder@gmail.com>
> > ---
> >  grub-core/fs/ntfs.c | 2 +-
> >  1 file changed, 1 insertion(+), 1 deletion(-)
> >
> > diff --git a/grub-core/fs/ntfs.c b/grub-core/fs/ntfs.c
> > index b3117bf92..393a763ee 100644
> > --- a/grub-core/fs/ntfs.c
> > +++ b/grub-core/fs/ntfs.c
> > @@ -175,7 +175,7 @@ validate_attribute (grub_uint8_t *attr, void *end)
> >          * the minimum size.
> >          */
> >         min_size +=3D (attr[curr] & 0x7) + ((attr[curr] >> 4) & 0x7);
> > -       curr +=3D min_size;
> > +       curr =3D min_size;
> >         min_size++;
> >         if (min_size > attr_size)
> >           goto fail;
>

--000000000000730f18063465225e
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto">Yes this matches with the first layer of the onion I also=
 found.</div><div dir=3D"auto"><br></div><div dir=3D"auto">The hard link fa=
il issue seems to stem from attempting to use validate_attribute on attribu=
te lists instead of attributes, I=E2=80=99m working on a fix for that but i=
t=E2=80=99s taking some time as it creates new fuzzer identified flaws once=
 changed.</div><div dir=3D"auto"><br></div><div dir=3D"auto">Thanks</div><d=
iv dir=3D"auto">Andrew</div><div><br><div class=3D"gmail_quote gmail_quote_=
container"><div dir=3D"ltr" class=3D"gmail_attr">On Mon, May 5, 2025 at 10:=
22=E2=80=AFAM Glenn Washburn &lt;<a href=3D"mailto:development@efficientek.=
com">development@efficientek.com</a>&gt; wrote:<br></div><blockquote class=
=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padd=
ing-left:1ex">On Sat,=C2=A0 3 May 2025 08:02:07 +0000<br>
Vladimir Serbinenko &lt;<a href=3D"mailto:phcoder@gmail.com" target=3D"_bla=
nk">phcoder@gmail.com</a>&gt; wrote:<br>
<br>
&gt; Without this fix GRUB doesn&#39;t see most of the files<br>
&gt; on NTFS partition.<br>
<br>
I can confirm that this fixes the testing issue I mentioned in another<br>
thread. The ntfs filesystem tests now fail with HARDLINK FAIL, but I<br>
presume that&#39;s a separate issue.<br>
<br>
Tested-by: Glenn Washburn &lt;<a href=3D"mailto:development@efficientek.com=
" target=3D"_blank">development@efficientek.com</a>&gt;<br>
<br>
Glenn<br>
<br>
&gt; <br>
&gt; Signed-off-by: Vladimir Serbinenko &lt;<a href=3D"mailto:phcoder@gmail=
.com" target=3D"_blank">phcoder@gmail.com</a>&gt;<br>
&gt; ---<br>
&gt;=C2=A0 grub-core/fs/ntfs.c | 2 +-<br>
&gt;=C2=A0 1 file changed, 1 insertion(+), 1 deletion(-)<br>
&gt; <br>
&gt; diff --git a/grub-core/fs/ntfs.c b/grub-core/fs/ntfs.c<br>
&gt; index b3117bf92..393a763ee 100644<br>
&gt; --- a/grub-core/fs/ntfs.c<br>
&gt; +++ b/grub-core/fs/ntfs.c<br>
&gt; @@ -175,7 +175,7 @@ validate_attribute (grub_uint8_t *attr, void *end)=
<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 * the minimum size.<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 */<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0min_size +=3D (attr[curr] &amp; 0x7) =
+ ((attr[curr] &gt;&gt; 4) &amp; 0x7);<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0curr +=3D min_size;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0curr =3D min_size;<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0min_size++;<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (min_size &gt; attr_size)<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0goto fail;<br>
</blockquote></div></div>

--000000000000730f18063465225e--


--===============5587845705930868845==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============5587845705930868845==--

