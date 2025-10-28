Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id EBBB1CCF9E0
	for <grub-devel@archiver.kernel.org>; Tue, 28 Oct 2025 17:55:45 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vDnuA-0000sG-9w; Tue, 28 Oct 2025 13:54:46 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1vDnu5-0000rG-FM
 for grub-devel@gnu.org; Tue, 28 Oct 2025 13:54:41 -0400
Received: from mail-ej1-x630.google.com ([2a00:1450:4864:20::630])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1vDnu0-0007KG-ME
 for grub-devel@gnu.org; Tue, 28 Oct 2025 13:54:40 -0400
Received: by mail-ej1-x630.google.com with SMTP id
 a640c23a62f3a-b3c2c748bc8so819404266b.2
 for <grub-devel@gnu.org>; Tue, 28 Oct 2025 10:54:33 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1761674068; x=1762278868; darn=gnu.org;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :from:to:cc:subject:date:message-id:reply-to;
 bh=CAncA/YgoF5GIlBV4cEzCd8liV01wnenqpqWCdAvIIE=;
 b=W78isTmdxryq7ZZcz20Sc23f10+lcnWjGYnvtFZuetIdmXnC1Jrdd3WW+PFJSPC3tW
 5Ob1O7IsRxLBqB839ql2fz/5jTpmkebVg9T5pggjki/R3YAYxt8vpGXX0Pw83xvo6XWD
 Atg4bD7M2GtcCtyRuYrIEX0u/4SySEQ4oN0XbvNJAvQx7AzAx/kJnuPCh2GUHxao61BK
 aRHwxSLsJFO1PU2m9OWyQ8+++buGq0jrJ9Xk/5mRfZEqw0CmrqqvdKurhmpvhgC1nLfJ
 gZq3wqJP/IzcTqxZ45LfLDkBu6pxyJlHMQ7kFHHCea/6lYxVPhNTPfT5A+jvA0t/J1Lz
 esvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1761674068; x=1762278868;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=CAncA/YgoF5GIlBV4cEzCd8liV01wnenqpqWCdAvIIE=;
 b=rurPqn+dfHO6Qfws3Y0bCcAH5TiSS3bn6s/Pptj9aM0sTR+A61zPe8vzqgAgd4q4Vc
 Xtg2CmBE6bn7rV4FsxfZfOlxX78s878Ri+uR9vGppAc+Z+uwJaSwXtZysHVk/TWtx8Su
 cOWQGptROnEmNzYjiIek7UXhPE1Wf2TBSL3JIFwVB36m+/XhwIsIEGwhRqS33HiWWTFW
 xECkHJ94Ybg5bz4UmeCVgJW+7jv+Ccd4maqjkr9lV5G4EM8JYPdTo4XnMsMOULRQO1WC
 J6pDszDw5B8v0FFnZBtxEVW7/OjVoNWNhAvB2IjRFoSTopAB+CjsM1mefdRabAlK+X8q
 4PBw==
X-Gm-Message-State: AOJu0Ywp63GaNzYMnQMy7Y3E9lCSBOphhz8cxR/6Kuh24p6GRBm+XzZF
 DYjt3g1cTvrw5u4f1cevgbE3JUobLVhXORdxkGKmu/2J6yOCVK3rDoxMxfx3oTJ2/yQH6YXZxGQ
 +GG6aoa2y7qjMC3P8DauVpWjj6WBqsDNNSw==
X-Gm-Gg: ASbGncvvHsw4pjNRoZv013//J7tmQDqMcLB9fl1FRx+s2/CX3EAiq3ZuTMW+YlDBqCC
 F4c1tYUa1VNl68t3fTWyDaIN1HUWSKHm8eOhpvXgP9hb3bLfNgJ/SDRCoYtC/Rjdnp6ZFamp9ZU
 bTCDiBic35GZ7jh7PSb/d1rXT5xFMYstU03iPQETD3ZjNVAhenUt4sl4lpo6X2gP6FGdSJEYrS5
 r5vGibjJUkcZ8vCurXxSJtBhP2BlElerDFrJdSRwMcYhp7U6hosgUgLplhOHDjd4rRq4jEiAYcA
 +LpHRP7DrhmslNmq9VUf3p3Qx2c2cA==
X-Google-Smtp-Source: AGHT+IG1vRjCzrEEx27HTYJJ8OK04F/ZqHHxL55a3P/2hNq8ydYDhu3dS4FXTts/+efKT3tuo0uCXOw0F68xTJKsHFI=
X-Received: by 2002:a17:907:7244:b0:b3e:babd:f257 with SMTP id
 a640c23a62f3a-b6dba3fd57dmr498106766b.10.1761674067838; Tue, 28 Oct 2025
 10:54:27 -0700 (PDT)
MIME-Version: 1.0
References: <TYPPR04MB9044440BAAA70AECA4D67A4EC5FDA@TYPPR04MB9044.apcprd04.prod.outlook.com>
In-Reply-To: <TYPPR04MB9044440BAAA70AECA4D67A4EC5FDA@TYPPR04MB9044.apcprd04.prod.outlook.com>
From: Andrew Hamilton <adhamilt@gmail.com>
Date: Tue, 28 Oct 2025 12:54:16 -0500
X-Gm-Features: AWmQ_blZhlO-EqR0-2jH06DO7Rb3UAA7PLF57BAQ5dkpvEYRDPxc8AZSbB5m7T4
Message-ID: <CA+04=DbvaKQ07kvqv+TQnYfOKz9L-AmmrnJhZGVPm6CkTe=pOA@mail.gmail.com>
Subject: Re: Inquiry about availability of GRUB 2.14 source code
To: The development of GNU GRUB <grub-devel@gnu.org>, sian.qian@sks-tech.com
Received-SPF: pass client-ip=2a00:1450:4864:20::630;
 envelope-from=adhamilt@gmail.com; helo=mail-ej1-x630.google.com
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
Content-Type: multipart/mixed; boundary="===============3600514510986340702=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============3600514510986340702==
Content-Type: multipart/alternative; boundary="000000000000060b5a06423bb55d"

--000000000000060b5a06423bb55d
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hello,

Maybe you saw this message if you=E2=80=99re subscribed to the mailing list=
, but
GRUB 2.14 release candidate 1 is now available:
https://lists.gnu.org/archive/html/grub-devel/2025-10/msg00385.html

To build GRUB from source you need some dependencies, there are listed in
here
https://cgit.git.savannah.gnu.org/cgit/grub.git/tree/INSTALL

To build from the release candidate archive, the high level steps are
described here but there is more detail in the above install file:
https://www.gnu.org/software/grub/manual/grub/html_node/Obtaining-and-Build=
ing-GRUB.html#Obtaining-and-Building-GRUB

Hopefully this helps.

Thanks,
Andrew

On Tue, Oct 28, 2025 at 7:59=E2=80=AFAM Sian Qian =E9=92=B1=E8=AF=97=E5=AE=
=89 <sian.qian@sks-tech.com>
wrote:

> Hello GRUB developers,
> I read from the mailing list that the GRUB 2.14 release is currently bein=
g
> planned. I want to explore some of the new features mentioned for 2.14 an=
d
> would like to know whether the corresponding source code is already
> available in any public branch or repository.
> If so, could you please advise how to access and compile it or identify
> which branch contains the current 2.14 development work?
> Or should I wait until it is officially released?
> Thank you for your time and help.
> Best regards,
> Sian Qian
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--000000000000060b5a06423bb55d
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div><div dir=3D"auto">Hello,</div><div dir=3D"auto"><br></div><div dir=3D"=
auto">Maybe you saw this message if you=E2=80=99re subscribed to the mailin=
g list, but GRUB 2.14 release candidate 1 is now available:</div><div dir=
=3D"auto"><div dir=3D"auto"><a href=3D"https://lists.gnu.org/archive/html/g=
rub-devel/2025-10/msg00385.html" target=3D"_blank">https://lists.gnu.org/ar=
chive/html/grub-devel/2025-10/msg00385.html</a></div><br></div><div dir=3D"=
auto">To build GRUB from source you need some dependencies, there are liste=
d in here</div><div dir=3D"auto"><div><a href=3D"https://cgit.git.savannah.=
gnu.org/cgit/grub.git/tree/INSTALL" target=3D"_blank">https://cgit.git.sava=
nnah.gnu.org/cgit/grub.git/tree/INSTALL</a></div><br></div><div dir=3D"auto=
">To build from the release candidate archive, the high level steps are des=
cribed here but there is more detail in the above install file:</div><div d=
ir=3D"auto"><div><a href=3D"https://www.gnu.org/software/grub/manual/grub/h=
tml_node/Obtaining-and-Building-GRUB.html#Obtaining-and-Building-GRUB" targ=
et=3D"_blank">https://www.gnu.org/software/grub/manual/grub/html_node/Obtai=
ning-and-Building-GRUB.html#Obtaining-and-Building-GRUB</a></div><br></div>=
<div dir=3D"auto">Hopefully this helps.</div><div dir=3D"auto"><br></div><d=
iv dir=3D"auto">Thanks,</div><div dir=3D"auto">Andrew</div></div><div><div =
dir=3D"auto"><br></div><div><div class=3D"gmail_quote"><div dir=3D"ltr" cla=
ss=3D"gmail_attr">On Tue, Oct 28, 2025 at 7:59=E2=80=AFAM Sian Qian =E9=92=
=B1=E8=AF=97=E5=AE=89 &lt;<a href=3D"mailto:sian.qian@sks-tech.com" target=
=3D"_blank">sian.qian@sks-tech.com</a>&gt; wrote:<br></div><blockquote clas=
s=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-left-width:1px;b=
order-left-style:solid;padding-left:1ex;border-left-color:rgb(204,204,204)"=
>




<div dir=3D"ltr">
<div style=3D"margin-top:1em;margin-bottom:1em;font-family:Aptos,Aptos_Embe=
ddedFont,Aptos_MSFontService,Calibri,Helvetica,sans-serif;font-size:12pt;co=
lor:rgb(0,0,0)">
Hello GRUB developers,</div>
<div style=3D"margin-top:1em;margin-bottom:1em;font-family:Aptos,Aptos_Embe=
ddedFont,Aptos_MSFontService,Calibri,Helvetica,sans-serif;font-size:12pt;co=
lor:rgb(0,0,0)">
I read from the mailing list that the GRUB 2.14 release is currently being =
planned. I want to explore some of the new features mentioned for 2.14 and =
would like to know whether the corresponding source code is already availab=
le in any public branch or repository.</div>
<div style=3D"margin-top:1em;margin-bottom:1em;font-family:Aptos,Aptos_Embe=
ddedFont,Aptos_MSFontService,Calibri,Helvetica,sans-serif;font-size:12pt;co=
lor:rgb(0,0,0)">
If so, could you please advise how to access and compile it or identify whi=
ch branch contains the current 2.14 development work?<br>
Or should I wait until it is officially released?</div>
<div style=3D"margin-top:1em;margin-bottom:1em;font-family:Aptos,Aptos_Embe=
ddedFont,Aptos_MSFontService,Calibri,Helvetica,sans-serif;font-size:12pt;co=
lor:rgb(0,0,0)">
Thank you for your time and help.</div>
<div style=3D"margin-top:1em;margin-bottom:1em;font-family:Aptos,Aptos_Embe=
ddedFont,Aptos_MSFontService,Calibri,Helvetica,sans-serif;font-size:12pt;co=
lor:rgb(0,0,0)">
Best regards,<br>
Sian Qian</div>
<div style=3D"font-family:Aptos,Aptos_EmbeddedFont,Aptos_MSFontService,Cali=
bri,Helvetica,sans-serif;font-size:12pt;color:rgb(0,0,0)">
<br>
</div>
</div>

_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-devel@gnu.org<=
/a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/grub-devel</=
a><br>
</blockquote></div></div>
</div>

--000000000000060b5a06423bb55d--


--===============3600514510986340702==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============3600514510986340702==--

