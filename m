Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 1D39AEE49A0
	for <grub-devel@archiver.kernel.org>; Wed, 23 Aug 2023 12:40:11 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qYn9O-0000su-Q1; Wed, 23 Aug 2023 08:39:54 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1qYn9J-0000sY-5r
 for grub-devel@gnu.org; Wed, 23 Aug 2023 08:39:49 -0400
Received: from mail-wm1-x32e.google.com ([2a00:1450:4864:20::32e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1qYn9H-0004JJ-73
 for grub-devel@gnu.org; Wed, 23 Aug 2023 08:39:48 -0400
Received: by mail-wm1-x32e.google.com with SMTP id
 5b1f17b1804b1-40097f233fdso1744535e9.1
 for <grub-devel@gnu.org>; Wed, 23 Aug 2023 05:39:46 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20221208; t=1692794385; x=1693399185;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :from:to:cc:subject:date:message-id:reply-to;
 bh=wHPOfPouIg1+/XYUz8EQYJO7MjwnLsMOmYAGgrg2q1I=;
 b=f8y049yRy7Hl68fVwTdgt7YpCuvLSEWF4Mqko6qAXA8VkzF1koLtnYX966blOAZlaq
 nopm7xvq4eCTAs8z1v1nXd6qA0/6RI0LLk/2F2hfj+6FEfFiw0lhAOgNnoiRiW5jHMij
 s8g0+Mk5gnt7hHcpma78hHWK+Ddp1nLB4B/zHNly/rAQpFIvsf5Px6vHMhJpXEWF7awR
 1d2vM7IUlnkKsVEkxY3Y6LxBI2Op6obkWvknbFF4s1IB234BCmD6GpovaCdY6rZmom1F
 FKE06icefVyuHsZnTucVSR11fDuLljXzkUN4fLUNtT81Qp/HHHYobLXJFS73par/VKv6
 8VWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20221208; t=1692794385; x=1693399185;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=wHPOfPouIg1+/XYUz8EQYJO7MjwnLsMOmYAGgrg2q1I=;
 b=fq2zeF4x9HjT7tbAIR+pbQhlwPUxDPtWyvxQiwIMqAL5/DdHDjEAeF68f3dM7Rb43E
 FCNSArbdT/eFwnlKrEw5gNYfBrFnd/woonB1NJYhX/70SNvXobgjoegaI1EEP4mrkgDR
 igNzflH+lnbugEtuLjpJ7+/aK5Zpfob3Q1UgcOHchdvx9GdL3AG0+3cHKTQDZ9HvwSRG
 R/m5dIDMwLIYzKLRoi6SNq7jtd89Qu/iAZwITfEqwPIzz+lmH9+f15nNGHAZAAwfjcMe
 ooEoELtF5Pj2oGi3Q6NFZOzTly+lINskE9nvPdmx5R2HTatkHJpWiLvD505XtVarH7z6
 tvmQ==
X-Gm-Message-State: AOJu0YyweKiqhdC7XWOZz9lubHeYMiCxVhz+oSx5XcibtM9PiO7SnbZ3
 SiabZAns42TpV1NHIyrlP7FvFFCMea98rBGhBcKGLuFTRv4=
X-Google-Smtp-Source: AGHT+IG32InFSsYyuyGOgG1qyHHQNErZ5rXt/z167RySMIlUUWBEX2Q7wfCaCVJFH6BYsFeRskHMGpEPVWmetB82XJY=
X-Received: by 2002:a7b:cbcd:0:b0:3fe:4341:a5aa with SMTP id
 n13-20020a7bcbcd000000b003fe4341a5aamr9700614wmi.8.1692794384671; Wed, 23 Aug
 2023 05:39:44 -0700 (PDT)
MIME-Version: 1.0
References: <20230822213924.183321-1-vitaly.kuzmichev@rtsoft.de>
 <20230822213924.183321-16-vitaly.kuzmichev@rtsoft.de>
 <CAEaD8JNc+ijcXPhqrUFMjpm971yXZRwCP-Ygvgh7H8EjkBxZkQ@mail.gmail.com>
 <9e347446c549a9eab2751dae54f93cc8525ce146.camel@rtsoft.de>
In-Reply-To: <9e347446c549a9eab2751dae54f93cc8525ce146.camel@rtsoft.de>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Wed, 23 Aug 2023 14:39:33 +0200
Message-ID: <CAEaD8JOSXpuJPrKb7KW0714Ydme15W9SEsQZYNxMEk6mYp3K+Q@mail.gmail.com>
Subject: Re: [PATCH v5 15/16] fs/iso9660: Simplify to use
 grub_utf16_to_utf8_alloc()
To: The development of GNU GRUB <grub-devel@gnu.org>
Received-SPF: pass client-ip=2a00:1450:4864:20::32e;
 envelope-from=phcoder@gmail.com; helo=mail-wm1-x32e.google.com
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
Content-Type: multipart/mixed; boundary="===============3400989179205970820=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============3400989179205970820==
Content-Type: multipart/alternative; boundary="000000000000f9eafb06039667a0"

--000000000000f9eafb06039667a0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Le mer. 23 ao=C3=BBt 2023, 14:34, Vitaly Kuzmichev <vitaly.kuzmichev@rtsoft=
.de>
a =C3=A9crit :

> Hi Vladimir,
>
> On Tue, 2023-08-22 at 23:49 +0200, Vladimir 'phcoder' Serbinenko wrote:
> > Maybe change all call sites and eliminate this function altogether?
>
>
> Same problem here as in ntfs module. We have 2 invocations of
> grub_iso9660_convert_string in the module, so this would increase
> module size by double the size of grub_utf16_to_utf8_alloc and
> grub_utf16_to_utf8 functions.
>
BTW did you check this claim? AFAIR inline unlike always_inline will still
create a function and call it if there are several call sites and function
is large

>
> >
> > Le mar. 22 ao=C3=BBt 2023, 23:41, Vitaly Kuzmichev
> > <vitaly.kuzmichev@rtsoft.de> a =C3=A9crit :
> > > Transform grub_iso9660_convert_string() function to use
> > > grub_utf16_to_utf8_alloc() helper function to convert file names
> > > and
> > > volume name from UTF-16 to UTF-8.
> > >
> > > Signed-off-by: Vitaly Kuzmichev <vitaly.kuzmichev@rtsoft.de>
> > > ---
> > >  grub-core/fs/iso9660.c | 15 +--------------
> > >  1 file changed, 1 insertion(+), 14 deletions(-)
> > >
> > > diff --git a/grub-core/fs/iso9660.c b/grub-core/fs/iso9660.c
> > > index 5eb6c1a0a..d2ea397ee 100644
> > > --- a/grub-core/fs/iso9660.c
> > > +++ b/grub-core/fs/iso9660.c
> > > @@ -376,20 +376,7 @@ grub_iso9660_susp_iterate (grub_fshelp_node_t
> > > node, grub_off_t off,
> > >  static char *
> > >  grub_iso9660_convert_string (grub_uint8_t *us, int len)
> > >  {
> > > -  char *p;
> > > -  int i;
> > > -  grub_uint16_t t[MAX_NAMELEN / 2 + 1];
> > > -
> > > -  p =3D grub_calloc (len, GRUB_MAX_UTF8_PER_UTF16 + 1);
> > > -  if (! p)
> > > -    return NULL;
> > > -
> > > -  for (i=3D0; i<len; i++)
> > > -    t[i] =3D grub_be_to_cpu16 (grub_get_unaligned16 (us + 2 * i));
> > > -
> > > -  *grub_utf16_to_utf8 ((grub_uint8_t *) p, t, len, UTF16_CPU) =3D
> > > '\0';
> > > -
> > > -  return p;
> > > +  return (char *) grub_utf16_to_utf8_alloc (us, len, UTF16_BE);
> > >  }
> > >
> > >  static grub_err_t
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

--000000000000f9eafb06039667a0
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto"><div><br><br><div class=3D"gmail_quote"><div dir=3D"ltr" =
class=3D"gmail_attr">Le mer. 23 ao=C3=BBt 2023, 14:34, Vitaly Kuzmichev &lt=
;<a href=3D"mailto:vitaly.kuzmichev@rtsoft.de">vitaly.kuzmichev@rtsoft.de</=
a>&gt; a =C3=A9crit=C2=A0:<br></div><blockquote class=3D"gmail_quote" style=
=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">Hi Vladi=
mir,<br>
<br>
On Tue, 2023-08-22 at 23:49 +0200, Vladimir &#39;phcoder&#39; Serbinenko wr=
ote:<br>
&gt; Maybe change all call sites and eliminate this function altogether?<br=
>
<br>
<br>
Same problem here as in ntfs module. We have 2 invocations of<br>
grub_iso9660_convert_string in the module, so this would increase<br>
module size by double the size of grub_utf16_to_utf8_alloc and<br>
grub_utf16_to_utf8 functions.<br></blockquote></div></div><div dir=3D"auto"=
>BTW did you check this claim? AFAIR inline unlike always_inline will still=
 create a function and call it if there are several call sites and function=
 is large</div><div dir=3D"auto"><div class=3D"gmail_quote"><blockquote cla=
ss=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;pa=
dding-left:1ex">
<br>
&gt; <br>
&gt; Le mar. 22 ao=C3=BBt 2023, 23:41, Vitaly Kuzmichev<br>
&gt; &lt;<a href=3D"mailto:vitaly.kuzmichev@rtsoft.de" target=3D"_blank" re=
l=3D"noreferrer">vitaly.kuzmichev@rtsoft.de</a>&gt; a =C3=A9crit=C2=A0:<br>
&gt; &gt; Transform grub_iso9660_convert_string() function to use<br>
&gt; &gt; grub_utf16_to_utf8_alloc() helper function to convert file names<=
br>
&gt; &gt; and<br>
&gt; &gt; volume name from UTF-16 to UTF-8.<br>
&gt; &gt; <br>
&gt; &gt; Signed-off-by: Vitaly Kuzmichev &lt;<a href=3D"mailto:vitaly.kuzm=
ichev@rtsoft.de" target=3D"_blank" rel=3D"noreferrer">vitaly.kuzmichev@rtso=
ft.de</a>&gt;<br>
&gt; &gt; ---<br>
&gt; &gt; =C2=A0grub-core/fs/iso9660.c | 15 +--------------<br>
&gt; &gt; =C2=A01 file changed, 1 insertion(+), 14 deletions(-)<br>
&gt; &gt; <br>
&gt; &gt; diff --git a/grub-core/fs/iso9660.c b/grub-core/fs/iso9660.c<br>
&gt; &gt; index 5eb6c1a0a..d2ea397ee 100644<br>
&gt; &gt; --- a/grub-core/fs/iso9660.c<br>
&gt; &gt; +++ b/grub-core/fs/iso9660.c<br>
&gt; &gt; @@ -376,20 +376,7 @@ grub_iso9660_susp_iterate (grub_fshelp_node_=
t<br>
&gt; &gt; node, grub_off_t off,<br>
&gt; &gt; =C2=A0static char *<br>
&gt; &gt; =C2=A0grub_iso9660_convert_string (grub_uint8_t *us, int len)<br>
&gt; &gt; =C2=A0{<br>
&gt; &gt; -=C2=A0 char *p;<br>
&gt; &gt; -=C2=A0 int i;<br>
&gt; &gt; -=C2=A0 grub_uint16_t t[MAX_NAMELEN / 2 + 1];<br>
&gt; &gt; -<br>
&gt; &gt; -=C2=A0 p =3D grub_calloc (len, GRUB_MAX_UTF8_PER_UTF16 + 1);<br>
&gt; &gt; -=C2=A0 if (! p)<br>
&gt; &gt; -=C2=A0 =C2=A0 return NULL;<br>
&gt; &gt; -<br>
&gt; &gt; -=C2=A0 for (i=3D0; i&lt;len; i++)<br>
&gt; &gt; -=C2=A0 =C2=A0 t[i] =3D grub_be_to_cpu16 (grub_get_unaligned16 (u=
s + 2 * i));<br>
&gt; &gt; -<br>
&gt; &gt; -=C2=A0 *grub_utf16_to_utf8 ((grub_uint8_t *) p, t, len, UTF16_CP=
U) =3D<br>
&gt; &gt; &#39;\0&#39;;<br>
&gt; &gt; -<br>
&gt; &gt; -=C2=A0 return p;<br>
&gt; &gt; +=C2=A0 return (char *) grub_utf16_to_utf8_alloc (us, len, UTF16_=
BE);<br>
&gt; &gt; =C2=A0}<br>
&gt; &gt; <br>
&gt; &gt; =C2=A0static grub_err_t<br>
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

--000000000000f9eafb06039667a0--


--===============3400989179205970820==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============3400989179205970820==--

