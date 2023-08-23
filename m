Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 82886EE49A0
	for <grub-devel@archiver.kernel.org>; Wed, 23 Aug 2023 12:28:02 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qYmxf-00022g-SC; Wed, 23 Aug 2023 08:27:47 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1qYmxV-0001yD-4Y
 for grub-devel@gnu.org; Wed, 23 Aug 2023 08:27:38 -0400
Received: from mail-wm1-x335.google.com ([2a00:1450:4864:20::335])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1qYmxT-0001jm-7i
 for grub-devel@gnu.org; Wed, 23 Aug 2023 08:27:36 -0400
Received: by mail-wm1-x335.google.com with SMTP id
 5b1f17b1804b1-40097f233fdso1662385e9.1
 for <grub-devel@gnu.org>; Wed, 23 Aug 2023 05:27:34 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20221208; t=1692793653; x=1693398453;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :from:to:cc:subject:date:message-id:reply-to;
 bh=2PTxy2IEH5XrvjmDTDbMCBPS+16uKyINkSgBOZ+ZWYU=;
 b=EwL+UckY8Na1jY8ATNVx59Ck/vEQtKsB+YK/7OhzZmwpnRtj0Wv/CAQu9GWBWu9foY
 dV/EhMRCokH9TbmWO+XwTRZZR39dmfpbhyX0uywGXwCH38no5frsZfq+yzwbuGpZKOhE
 +HHHMBPgCdrHddw4YC/J5Rmn1/V5KuJHn3cTH7XIv5gGrnQqxwtAjI8abKvwLvnMyAnf
 15EAIX1GRXvUMblgqePE1izA4KQ3PrEj3h7KRI5x5CZ19WMkh/CYXLvFIH5nOKzZlZx5
 liU9N/0wOXGZCOSkp/bxQ7wjpDajllqBqjLHAC+Lcn4wPITVQtT0fM3xstIBnL2DyHw1
 A3Hw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20221208; t=1692793653; x=1693398453;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=2PTxy2IEH5XrvjmDTDbMCBPS+16uKyINkSgBOZ+ZWYU=;
 b=bDjuZpQPPiYgNk6ebO1cGlGeDyijIGEkWTWesKXzQ7fV1FJ5e8eodARe7U5vUlwKjr
 wA6cht2BfK0QvaWFi1w1S+FLLt5fe+RooktWLh3kf3yAhz3Mmpi2e/cLespCAsUdtk5Q
 tjRG7+Dt2ewO8UrewTDKnZ9eM11H0SLfniqYG85y6Ss80xAxyoyjH0n/08bmtgqoD386
 DGRaURKbTMxR//pc2ca9J/y7J2/RtEraL7FdkNNuKJXVPVRLKfj5l/nCfnZybRTSbZGt
 K43nK9yvaLiKzM7fGdXidGgoK1tEZANTbZywFNcjHIWr0YizqPgEWY79c/XSUEWuBNhV
 BAJg==
X-Gm-Message-State: AOJu0Yx3ABlOwGlECZHyncAzL2VDfXnqeLHfvXqbQOXGxMH0Cona5SS9
 oqyQM4nvdA31IQWoDIyUJ4czRCaSwCnbNKcVP0DsT5i2gTE=
X-Google-Smtp-Source: AGHT+IGz6Td3AVCauYT17OA74kctwzgVagJtU300v6HM/pUfEsiwA5FrrfZ5NP6vcjiFQfNxQBaFX946FK6fHebv1Z0=
X-Received: by 2002:a05:600c:3781:b0:3fb:af9a:bf30 with SMTP id
 o1-20020a05600c378100b003fbaf9abf30mr9727816wmr.2.1692793652669; Wed, 23 Aug
 2023 05:27:32 -0700 (PDT)
MIME-Version: 1.0
References: <20230822213924.183321-1-vitaly.kuzmichev@rtsoft.de>
 <20230822213924.183321-17-vitaly.kuzmichev@rtsoft.de>
 <CAEaD8JO+DgyjvCv_LWv-6VN=GoE3my=OtM6SW47hUsMFUhL-Sw@mail.gmail.com>
 <3e284aa88595084de3c0d9b80025f2aba3011dd8.camel@rtsoft.de>
In-Reply-To: <3e284aa88595084de3c0d9b80025f2aba3011dd8.camel@rtsoft.de>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Wed, 23 Aug 2023 14:27:21 +0200
Message-ID: <CAEaD8JP_uHq-jqeHfYB=9LjWhObXhFcexNqige6U=-6bRnbUzw@mail.gmail.com>
Subject: Re: [PATCH v5 16/16] fs/ntfs: Simplify to use
 grub_utf16_to_utf8_alloc()
To: The development of GNU GRUB <grub-devel@gnu.org>
Received-SPF: pass client-ip=2a00:1450:4864:20::335;
 envelope-from=phcoder@gmail.com; helo=mail-wm1-x335.google.com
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
Content-Type: multipart/mixed; boundary="===============0858009694431053741=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============0858009694431053741==
Content-Type: multipart/alternative; boundary="0000000000005872310603963c1c"

--0000000000005872310603963c1c
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Le mer. 23 ao=C3=BBt 2023, 14:20, Vitaly Kuzmichev <vitaly.kuzmichev@rtsoft=
.de>
a =C3=A9crit :

> Hi Vladimir,
>
> On Tue, 2023-08-22 at 23:48 +0200, Vladimir 'phcoder' Serbinenko wrote:
> > Would it be easier to change all call sites to use
> > utf16_to_utf8_alloc?
>
> Please note that grub_utf16_to_utf8_alloc and grub_utf16_to_utf8 are
> both inline. There are 3 invocations of get_utf8 function in ntfs
> module. All 3 places would expand with grub_utf16_to_utf8_alloc and
> grub_utf16_to_utf8 code, causing increase of .mod file size.
>
Good point. Agreed

>
>
> With Best Regards,
> Vitaly.
>
> >
> > Le mar. 22 ao=C3=BBt 2023, 23:40, Vitaly Kuzmichev
> > <vitaly.kuzmichev@rtsoft.de> a =C3=A9crit :
> > > Transform get_utf8() function to use grub_utf16_to_utf8_alloc()
> > > helper function to convert strings from UTF-16 to UTF-8.
> > >
> > > Signed-off-by: Vitaly Kuzmichev <vitaly.kuzmichev@rtsoft.de>
> > > ---
> > >  grub-core/fs/ntfs.c | 18 +-----------------
> > >  1 file changed, 1 insertion(+), 17 deletions(-)
> > >
> > > diff --git a/grub-core/fs/ntfs.c b/grub-core/fs/ntfs.c
> > > index 1bee35e87..9258ea835 100644
> > > --- a/grub-core/fs/ntfs.c
> > > +++ b/grub-core/fs/ntfs.c
> > > @@ -552,23 +552,7 @@ free_file (struct grub_ntfs_file *mft)
> > >  static char *
> > >  get_utf8 (grub_uint8_t *in, grub_size_t len)
> > >  {
> > > -  grub_uint8_t *buf;
> > > -  grub_uint16_t *tmp;
> > > -  grub_size_t i;
> > > -
> > > -  buf =3D grub_calloc (len, GRUB_MAX_UTF8_PER_UTF16 + 1);
> > > -  tmp =3D grub_calloc (len, sizeof (tmp[0]));
> > > -  if (!buf || !tmp)
> > > -    {
> > > -      grub_free (buf);
> > > -      grub_free (tmp);
> > > -      return NULL;
> > > -    }
> > > -  for (i =3D 0; i < len; i++)
> > > -    tmp[i] =3D grub_le_to_cpu16 (grub_get_unaligned16 (in + 2 * i));
> > > -  *grub_utf16_to_utf8 (buf, tmp, len, UTF16_CPU) =3D '\0';
> > > -  grub_free (tmp);
> > > -  return (char *) buf;
> > > +  return (char *) grub_utf16_to_utf8_alloc (in, len, UTF16_LE);
> > >  }
> > >
> > >  static int
> > > _______________________________________________
> > > Grub-devel mailing list
> > > Grub-devel@gnu.org
> > > https://lists.gnu.org/mailman/listinfo/grub-devel
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--0000000000005872310603963c1c
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto"><div><br><br><div class=3D"gmail_quote"><div dir=3D"ltr" =
class=3D"gmail_attr">Le mer. 23 ao=C3=BBt 2023, 14:20, Vitaly Kuzmichev &lt=
;<a href=3D"mailto:vitaly.kuzmichev@rtsoft.de">vitaly.kuzmichev@rtsoft.de</=
a>&gt; a =C3=A9crit=C2=A0:<br></div><blockquote class=3D"gmail_quote" style=
=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">Hi Vladi=
mir,<br>
<br>
On Tue, 2023-08-22 at 23:48 +0200, Vladimir &#39;phcoder&#39; Serbinenko wr=
ote:<br>
&gt; Would it be easier to change all call sites to use<br>
&gt; utf16_to_utf8_alloc?<br>
<br>
Please note that grub_utf16_to_utf8_alloc and grub_utf16_to_utf8 are<br>
both inline. There are 3 invocations of get_utf8 function in ntfs<br>
module. All 3 places would expand with grub_utf16_to_utf8_alloc and<br>
grub_utf16_to_utf8 code, causing increase of .mod file size.<br></blockquot=
e></div></div><div dir=3D"auto">Good point. Agreed</div><div dir=3D"auto"><=
div class=3D"gmail_quote"><blockquote class=3D"gmail_quote" style=3D"margin=
:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">
<br>
<br>
With Best Regards,<br>
Vitaly.<br>
<br>
&gt; <br>
&gt; Le mar. 22 ao=C3=BBt 2023, 23:40, Vitaly Kuzmichev<br>
&gt; &lt;<a href=3D"mailto:vitaly.kuzmichev@rtsoft.de" target=3D"_blank" re=
l=3D"noreferrer">vitaly.kuzmichev@rtsoft.de</a>&gt; a =C3=A9crit=C2=A0:<br>
&gt; &gt; Transform get_utf8() function to use grub_utf16_to_utf8_alloc()<b=
r>
&gt; &gt; helper function to convert strings from UTF-16 to UTF-8.<br>
&gt; &gt; <br>
&gt; &gt; Signed-off-by: Vitaly Kuzmichev &lt;<a href=3D"mailto:vitaly.kuzm=
ichev@rtsoft.de" target=3D"_blank" rel=3D"noreferrer">vitaly.kuzmichev@rtso=
ft.de</a>&gt;<br>
&gt; &gt; ---<br>
&gt; &gt; =C2=A0grub-core/fs/ntfs.c | 18 +-----------------<br>
&gt; &gt; =C2=A01 file changed, 1 insertion(+), 17 deletions(-)<br>
&gt; &gt; <br>
&gt; &gt; diff --git a/grub-core/fs/ntfs.c b/grub-core/fs/ntfs.c<br>
&gt; &gt; index 1bee35e87..9258ea835 100644<br>
&gt; &gt; --- a/grub-core/fs/ntfs.c<br>
&gt; &gt; +++ b/grub-core/fs/ntfs.c<br>
&gt; &gt; @@ -552,23 +552,7 @@ free_file (struct grub_ntfs_file *mft)<br>
&gt; &gt; =C2=A0static char *<br>
&gt; &gt; =C2=A0get_utf8 (grub_uint8_t *in, grub_size_t len)<br>
&gt; &gt; =C2=A0{<br>
&gt; &gt; -=C2=A0 grub_uint8_t *buf;<br>
&gt; &gt; -=C2=A0 grub_uint16_t *tmp;<br>
&gt; &gt; -=C2=A0 grub_size_t i;<br>
&gt; &gt; -<br>
&gt; &gt; -=C2=A0 buf =3D grub_calloc (len, GRUB_MAX_UTF8_PER_UTF16 + 1);<b=
r>
&gt; &gt; -=C2=A0 tmp =3D grub_calloc (len, sizeof (tmp[0]));<br>
&gt; &gt; -=C2=A0 if (!buf || !tmp)<br>
&gt; &gt; -=C2=A0 =C2=A0 {<br>
&gt; &gt; -=C2=A0 =C2=A0 =C2=A0 grub_free (buf);<br>
&gt; &gt; -=C2=A0 =C2=A0 =C2=A0 grub_free (tmp);<br>
&gt; &gt; -=C2=A0 =C2=A0 =C2=A0 return NULL;<br>
&gt; &gt; -=C2=A0 =C2=A0 }<br>
&gt; &gt; -=C2=A0 for (i =3D 0; i &lt; len; i++)<br>
&gt; &gt; -=C2=A0 =C2=A0 tmp[i] =3D grub_le_to_cpu16 (grub_get_unaligned16 =
(in + 2 * i));<br>
&gt; &gt; -=C2=A0 *grub_utf16_to_utf8 (buf, tmp, len, UTF16_CPU) =3D &#39;\=
0&#39;;<br>
&gt; &gt; -=C2=A0 grub_free (tmp);<br>
&gt; &gt; -=C2=A0 return (char *) buf;<br>
&gt; &gt; +=C2=A0 return (char *) grub_utf16_to_utf8_alloc (in, len, UTF16_=
LE);<br>
&gt; &gt; =C2=A0}<br>
&gt; &gt; <br>
&gt; &gt; =C2=A0static int<br>
&gt; &gt; _______________________________________________<br>
&gt; &gt; Grub-devel mailing list<br>
&gt; &gt; <a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank" rel=3D"no=
referrer">Grub-devel@gnu.org</a><br>
&gt; &gt; <a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=
=3D"noreferrer noreferrer" target=3D"_blank">https://lists.gnu.org/mailman/=
listinfo/grub-devel</a><br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank" rel=3D"noreferrer">=
Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer noreferrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/g=
rub-devel</a><br>
</blockquote></div></div></div>

--0000000000005872310603963c1c--


--===============0858009694431053741==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============0858009694431053741==--

