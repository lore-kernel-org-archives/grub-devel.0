Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 3E742CE7A89
	for <grub-devel@archiver.kernel.org>; Sat, 23 Sep 2023 12:11:40 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qk1Tj-0007oF-B4; Sat, 23 Sep 2023 08:11:19 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1qk1Th-0007n6-VX
 for grub-devel@gnu.org; Sat, 23 Sep 2023 08:11:17 -0400
Received: from mail-vk1-xa32.google.com ([2607:f8b0:4864:20::a32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1qk1Tg-0000Qv-4r
 for grub-devel@gnu.org; Sat, 23 Sep 2023 08:11:17 -0400
Received: by mail-vk1-xa32.google.com with SMTP id
 71dfb90a1353d-49351972caeso1212319e0c.1
 for <grub-devel@gnu.org>; Sat, 23 Sep 2023 05:11:15 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1695471074; x=1696075874; darn=gnu.org;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :from:to:cc:subject:date:message-id:reply-to;
 bh=gA5kQV0Ytp36kmze4YSsfbZJ0eOhTyY0AEsl37B9QN4=;
 b=ksD+Mn0BZf8MYO9hHTz5D4jLHZXidZJ8+QivbBzjlD+NvWKvNeT6KA/JmdIkHxQQEH
 UjurxDGy9czHIBOhYq8qkIYonsM3cAws4n+PrIOmQbqBLS+b79HxRXeTJvd1jMR68fiH
 lKnguqJL7jABSb8eOWLrq5xL96nXpWl0hQFPQjWxG7EzeDaquuPFSKoPuFfuICb9edsM
 E3FTXkSvjXZGDSgxNhbaI3RTQchcDJp5GYduco941/fT0fM32+xHdIgiTuXet3y+oX1L
 CJwLB358BQACwsoVxXLCS0qPVBEyqsUaPN2K5kPFT34mcCdTCRbFqGv/rcyAHi5sIgqH
 dLpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1695471074; x=1696075874;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=gA5kQV0Ytp36kmze4YSsfbZJ0eOhTyY0AEsl37B9QN4=;
 b=fTgNwI9fYiukdbpo+N4vWoCr1qw0C0eYXugo6Y5NrMJRlU4Ox/NAxsmgr3XIC2svjC
 zHi3hQTU20p1+io8CZvGWtlw55P60SB8ZlJTzczwGci9QANmZh37slqkdxbwdcXoDQr+
 8usqchQfAjjBRvUY5azRLTbX1YL3TqEmvjWPVr+5Pkeop2qtaPA1EocojYfEXChHrGeT
 eKi/IDPoSeRTJxkXZsmBvz7f1A0djjCKrFDzTYgMTrEuDGo/JxJiMkIOBh+4GER553Ok
 dpbN7alZnHkGlRJBmzZeT0OUzEsD0YL4H1K1M/abIsdFLbPv1MT06hqKvb9qvldv9+R7
 P+MQ==
X-Gm-Message-State: AOJu0YxpEQbiNne76kmXh8XhfVN8dmxQpvwlJLUIFWA1X3rbAxzCsWqn
 EBUs5DSgM7PuctgUVpfB6VVodvu5Bb4B8rFp/ArWV2iUH2nbaw==
X-Google-Smtp-Source: AGHT+IHIAIUDuViZSoLNpQb6acwT/zzlfhoTl0yHN6mxp9X2vwdBD3cArizUoPgEMQa0sqYBEU/uWKQt8IjQxm0gtyY=
X-Received: by 2002:a1f:49c5:0:b0:48d:3933:f545 with SMTP id
 w188-20020a1f49c5000000b0048d3933f545mr566154vka.12.1695471074254; Sat, 23
 Sep 2023 05:11:14 -0700 (PDT)
MIME-Version: 1.0
References: <20230526113552.555635-1-osteffen@redhat.com>
 <20230526113552.555635-3-osteffen@redhat.com>
 <85b914645481aaa4f2aa7a57a1d62468ee53d667.camel@physik.fu-berlin.de>
 <CA+bRGFoULdFycPnkWOJ_Ye=dJ8stHEfgy0wtiBzZ0GMohKccLA@mail.gmail.com>
 <20230811153125.zaqel24evn2n7uez@tomti.i.net-space.pl>
 <289a65b30aa855ab3131d186149063391248ed0a.camel@physik.fu-berlin.de>
 <19827704-4CB4-4A5C-A84E-5EB035112AE2@texair.net>
 <CAEaD8JNEv-osZt4hig31KLy6aU7iuF_cv6LnGLtjDrUW-Kz4JA@mail.gmail.com>
 <CAEaD8JOWL9gyWt6qs36pDFioi3uE86YQhp=etjiR47qgJk6X1g@mail.gmail.com>
 <83564757-F050-4FEE-A994-7021DD40FF36@texair.net>
 <E0BA4DC3-CE2B-402F-80EF-BA0722ACC5B0@texair.net>
 <CAEaD8JOeQeAP7vB7gPTxnyJRhO4TJXWoxSXsO4Qh0Mp4xxKuCw@mail.gmail.com>
 <8bdc0ea1e712accc8a8c17bcf7c712771c337434.camel@physik.fu-berlin.de>
In-Reply-To: <8bdc0ea1e712accc8a8c17bcf7c712771c337434.camel@physik.fu-berlin.de>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Sat, 23 Sep 2023 14:11:03 +0200
Message-ID: <CAEaD8JPwJVAE6GCfL=UOmTF1DqV9RvmP1md3THodzygTUQ54QQ@mail.gmail.com>
Subject: Re: [PATCH v9 02/11] Unify GUID types
To: The development of GNU GRUB <grub-devel@gnu.org>
Received-SPF: pass client-ip=2607:f8b0:4864:20::a32;
 envelope-from=phcoder@gmail.com; helo=mail-vk1-xa32.google.com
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
Content-Type: multipart/mixed; boundary="===============4871964090424644524=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============4871964090424644524==
Content-Type: multipart/alternative; boundary="0000000000001ba3c70606059fa5"

--0000000000001ba3c70606059fa5
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Yes, sorry for delay. My laptop is bricked now. I got parts for external
reflashing and will attempt to recover it today

Le sam. 23 sept. 2023, 10:11, John Paul Adrian Glaubitz <
glaubitz@physik.fu-berlin.de> a =C3=A9crit :

> Hi Vladimir!
>
> On Mon, 2023-08-14 at 13:56 +0200, Vladimir 'phcoder' Serbinenko wrote:
> > I uploaded the entire branch (patches) to my GitHub copy:
> https://github.com/phcoder/GRUB/tree/rb1
>
> Any chance this could be reworked and merged before the 2.12 release?
>
> Adrian
>
> --
>  .''`.  John Paul Adrian Glaubitz
> : :' :  Debian Developer
> `. `'   Physicist
>   `-    GPG: 62FF 8A75 84E0 2956 9546  0006 7426 3B37 F5B5 F913
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--0000000000001ba3c70606059fa5
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto">Yes, sorry for delay. My laptop is bricked now. I got par=
ts for external reflashing and will attempt to recover it today</div><br><d=
iv class=3D"gmail_quote"><div dir=3D"ltr" class=3D"gmail_attr">Le sam. 23 s=
ept. 2023, 10:11, John Paul Adrian Glaubitz &lt;<a href=3D"mailto:glaubitz@=
physik.fu-berlin.de">glaubitz@physik.fu-berlin.de</a>&gt; a =C3=A9crit=C2=
=A0:<br></div><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;=
border-left:1px #ccc solid;padding-left:1ex">Hi Vladimir!<br>
<br>
On Mon, 2023-08-14 at 13:56 +0200, Vladimir &#39;phcoder&#39; Serbinenko wr=
ote:<br>
&gt; I uploaded the entire branch (patches) to my GitHub copy:=C2=A0<a href=
=3D"https://github.com/phcoder/GRUB/tree/rb1" rel=3D"noreferrer noreferrer"=
 target=3D"_blank">https://github.com/phcoder/GRUB/tree/rb1</a><br>
<br>
Any chance this could be reworked and merged before the 2.12 release?<br>
<br>
Adrian<br>
<br>
-- <br>
=C2=A0.&#39;&#39;`.=C2=A0 John Paul Adrian Glaubitz<br>
: :&#39; :=C2=A0 Debian Developer<br>
`. `&#39;=C2=A0 =C2=A0Physicist<br>
=C2=A0 `-=C2=A0 =C2=A0 GPG: 62FF 8A75 84E0 2956 9546=C2=A0 0006 7426 3B37 F=
5B5 F913<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank" rel=3D"noreferrer">=
Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer noreferrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/g=
rub-devel</a><br>
</blockquote></div>

--0000000000001ba3c70606059fa5--


--===============4871964090424644524==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============4871964090424644524==--

