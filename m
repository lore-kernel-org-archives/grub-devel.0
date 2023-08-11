Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 53E22C001B0
	for <grub-devel@archiver.kernel.org>; Fri, 11 Aug 2023 01:02:10 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qUGX5-0003oX-Ew; Thu, 10 Aug 2023 21:01:39 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1qUGX1-0003nt-If
 for grub-devel@gnu.org; Thu, 10 Aug 2023 21:01:35 -0400
Received: from mail-vk1-xa33.google.com ([2607:f8b0:4864:20::a33])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1qUGWz-0001M7-Nj
 for grub-devel@gnu.org; Thu, 10 Aug 2023 21:01:35 -0400
Received: by mail-vk1-xa33.google.com with SMTP id
 71dfb90a1353d-4871e54ee84so594704e0c.2
 for <grub-devel@gnu.org>; Thu, 10 Aug 2023 18:01:32 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20221208; t=1691715692; x=1692320492;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :from:to:cc:subject:date:message-id:reply-to;
 bh=Spx1Igh3K6M8zum2dgOhyR6j/bA10xXg6ZIENkN/K6k=;
 b=ILHlI6TAnQUdgFLhuyjd4RVY1M3HrIR3wd6SCsIX1CePOO3P9I1jU5Q4f9w2bRk7Uk
 wJiYy+9fsFkIpuh/dFJokx51GBhQPzF1asizLY+aOSv8aTFCYC+bJBU5XSZMPM8yuD9B
 SPp9MZKQ0zzcC5MwGnF8OvjbTV/RcvGeZKMMMJwRtKDEZS+lfHP8CwrPz0J/huHOM439
 KHR+az2hsp0uLNson3+/XZ0eIAA3pOvxDgphzlHVsTjJ3JE0JHw/s3o7isHMZO8Iow6c
 axNjMMqLec0RW5Unf1KhTaaad7ibPGEeC6Y5xPNZYpel2EtDPSvR9hCLQjUvAzgh86k9
 vFJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20221208; t=1691715692; x=1692320492;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=Spx1Igh3K6M8zum2dgOhyR6j/bA10xXg6ZIENkN/K6k=;
 b=Ia5Mo700bcC+zecK1g+StZP/qHyqkfO+epCNxSKU4/RB3mdu8So0Y9xuyM1YhNaWCJ
 hpGmdabvtzhFMtZftp/TDdspQG5hRSeBsgIFwltAQykgF098jokbC/R5UPLd/ITRn6Vv
 /i9ESsBCBYUVxkx8ceTnSy03Vo8felIanKMh+Z6QyWq3/d3qZohegWQsYi6cfUMYz340
 J8RGOroLH5R/xufZALCpvrIAAPaC3j+ds5y1v1CHh16mJuCxvqC8ZGJIHo19Rc4s9vTt
 F2Hg4OdI/lAy+7CtlaptrO12Zp9mu23yQ0Yw2sipEIs0soKvK7lxmjpEM2cnS4XuXc4H
 UV+A==
X-Gm-Message-State: AOJu0Yyu2tLAXkWqrFJFhx/vuMghFlnlhS1g/yqqVNUdbUqOXm6MOINx
 sTsz+vKtZQfmwm0QzqVxyqbQovuRg8QJlK0vPZdyQxhoH02RWg==
X-Google-Smtp-Source: AGHT+IGbsNpVh+xE7vLrCg2oTm1X9oQi/xmC/wz87LxPavyLGtMnEa5JTW8le+xKP1mIJ7OzzAtNChbiaboo+692eZM=
X-Received: by 2002:a1f:4510:0:b0:486:42c1:5f57 with SMTP id
 s16-20020a1f4510000000b0048642c15f57mr745738vka.5.1691715690228; Thu, 10 Aug
 2023 18:01:30 -0700 (PDT)
MIME-Version: 1.0
References: <EF2F8A39-3376-4E14-BBEF-08ACBD437659@texair.net>
In-Reply-To: <EF2F8A39-3376-4E14-BBEF-08ACBD437659@texair.net>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Fri, 11 Aug 2023 03:01:18 +0200
Message-ID: <CAEaD8JO83QQ5yttk9Udt9foDZ20CKi3cstAnSW270YD=4YDgmg@mail.gmail.com>
Subject: Re: GRUB unexpected trap in Itanium
To: The development of GNU GRUB <grub-devel@gnu.org>
Received-SPF: pass client-ip=2607:f8b0:4864:20::a33;
 envelope-from=phcoder@gmail.com; helo=mail-vk1-xa33.google.com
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
Content-Type: multipart/mixed; boundary="===============6122836983984521491=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============6122836983984521491==
Content-Type: multipart/alternative; boundary="000000000000c6f30606029b408c"

--000000000000c6f30606029b408c
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Le ven. 11 ao=C3=BBt 2023, 02:17, Pedro Miguel Justo <pmsjt@texair.net> a =
=C3=A9crit :

> Hello!
>
> It seems as a recent change has caused a regression on Itanium (ia64),
> rendering the platform unbootable. GRUB will crash very early with:
>
>
> ```
> Welcome to GRUB!
>
> 7 0 0x00006B 0x000000000000001E unexpected trap
> 7 0 0x000066 0x000000000000001E trap taken, number in ext PE
> 7 0 0x00003C 0x0000000000005A00 trap taken, offset in ext PE
> ```
>
> I have bisected the issue and it resulted into the following change:
>
> ```
> 06edd40db76bb78457ac26156ed5f7b62381bbe8 is the first bad commit
> commit 06edd40db76bb78457ac26156ed5f7b62381bbe8
> Author: Oliver Steffen <osteffen@redhat.com>
> Date:   Fri May 26 13:35:43 2023 +0200
>
>     guid: Unify GUID types
>
>     There are 3 implementations of a GUID in GRUB. Replace them with
>     a common one, placed in types.h.
>
>     It uses the "packed" flavor of the GUID structs, the alignment
> attribute
>     is dropped, since it is not required.
>
>     Signed-off-by: Oliver Steffen <osteffen@redhat.com>
>     Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
> ```
>
> The issue is most likely related with an unaligned memory access exceptio=
n
> resulting from may global GUID variables being changed from
> `grub_efi_guid_t` (which are decorated with `__attribute__ ((aligned(8)))=
`)
> to the new and unified `grub_guid_t` type (now decorated with
> `__attribute__ ((packed))`).
>
> Do you concur?
>
That makes perfect sense. Thank you for the analysis. When passing GUID to
EFI we need it to be aligned. I propose to partially revert the commit and
keep efi_guid either completely separate or to include common guid type as
the only structure in it.

>
> Pedro
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--000000000000c6f30606029b408c
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto"><div><br><br><div class=3D"gmail_quote"><div dir=3D"ltr" =
class=3D"gmail_attr">Le ven. 11 ao=C3=BBt 2023, 02:17, Pedro Miguel Justo &=
lt;<a href=3D"mailto:pmsjt@texair.net">pmsjt@texair.net</a>&gt; a =C3=A9cri=
t=C2=A0:<br></div><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .=
8ex;border-left:1px #ccc solid;padding-left:1ex">Hello!<br>
<br>
It seems as a recent change has caused a regression on Itanium (ia64), rend=
ering the platform unbootable. GRUB will crash very early with:<br>
<br>
<br>
```<br>
Welcome to GRUB!<br>
<br>
7 0 0x00006B 0x000000000000001E unexpected trap<br>
7 0 0x000066 0x000000000000001E trap taken, number in ext PE<br>
7 0 0x00003C 0x0000000000005A00 trap taken, offset in ext PE<br>
```<br>
<br>
I have bisected the issue and it resulted into the following change:<br>
<br>
```<br>
06edd40db76bb78457ac26156ed5f7b62381bbe8 is the first bad commit<br>
commit 06edd40db76bb78457ac26156ed5f7b62381bbe8<br>
Author: Oliver Steffen &lt;<a href=3D"mailto:osteffen@redhat.com" target=3D=
"_blank" rel=3D"noreferrer">osteffen@redhat.com</a>&gt;<br>
Date:=C2=A0 =C2=A0Fri May 26 13:35:43 2023 +0200<br>
<br>
=C2=A0 =C2=A0 guid: Unify GUID types<br>
<br>
=C2=A0 =C2=A0 There are 3 implementations of a GUID in GRUB. Replace them w=
ith<br>
=C2=A0 =C2=A0 a common one, placed in types.h.<br>
<br>
=C2=A0 =C2=A0 It uses the &quot;packed&quot; flavor of the GUID structs, th=
e alignment attribute<br>
=C2=A0 =C2=A0 is dropped, since it is not required.<br>
<br>
=C2=A0 =C2=A0 Signed-off-by: Oliver Steffen &lt;<a href=3D"mailto:osteffen@=
redhat.com" target=3D"_blank" rel=3D"noreferrer">osteffen@redhat.com</a>&gt=
;<br>
=C2=A0 =C2=A0 Reviewed-by: Daniel Kiper &lt;<a href=3D"mailto:daniel.kiper@=
oracle.com" target=3D"_blank" rel=3D"noreferrer">daniel.kiper@oracle.com</a=
>&gt;<br>
```<br>
<br>
The issue is most likely related with an unaligned memory access exception =
resulting from may global GUID variables being changed from `grub_efi_guid_=
t` (which are decorated with `__attribute__ ((aligned(8)))`) to the new and=
 unified `grub_guid_t` type (now decorated with `__attribute__ ((packed))`)=
.<br>
<br>
Do you concur?<br></blockquote></div></div><div dir=3D"auto">That makes per=
fect sense. Thank you for the analysis. When passing GUID to EFI we need it=
 to be aligned. I propose to partially revert the commit and keep efi_guid =
either completely separate or to include common guid type as the only struc=
ture in it.</div><div dir=3D"auto"><div class=3D"gmail_quote"><blockquote c=
lass=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;=
padding-left:1ex">
<br>
Pedro<br>
<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank" rel=3D"noreferrer">=
Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer noreferrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/g=
rub-devel</a><br>
</blockquote></div></div></div>

--000000000000c6f30606029b408c--


--===============6122836983984521491==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============6122836983984521491==--

