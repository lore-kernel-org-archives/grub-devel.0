Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id C5E50C87FD2
	for <grub-devel@archiver.kernel.org>; Fri,  1 Aug 2025 07:13:26 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uhjwc-0002n8-1N; Fri, 01 Aug 2025 03:12:46 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1uhjwZ-0002jA-5g
 for grub-devel@gnu.org; Fri, 01 Aug 2025 03:12:44 -0400
Received: from mail-lj1-x230.google.com ([2a00:1450:4864:20::230])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1uhjwU-0000lH-44
 for grub-devel@gnu.org; Fri, 01 Aug 2025 03:12:42 -0400
Received: by mail-lj1-x230.google.com with SMTP id
 38308e7fff4ca-33243562752so3685921fa.3
 for <grub-devel@gnu.org>; Fri, 01 Aug 2025 00:12:36 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1754032355; x=1754637155; darn=gnu.org;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :from:to:cc:subject:date:message-id:reply-to;
 bh=cp7ZlUFpTOLuK20DEg24hPOoHghtsY5j2LEPHZ5AsCA=;
 b=VLc2IA6TRjNFGCzc3Owm4QwYe0vgROJWkW5447NCfXf6hQBecFMONFq10VeXuYC5XH
 bf2ifBjzcMPPXgq6nlaE+LtKb6uxH1Sj4pBkpVGdK4gm1Q8ItWLsQaxkJz8okfsX3mxs
 IpOXSwDOZHG0oadCirRnF8i/6ZLHFtPcKOSLOc01OJbN0wr9WXiIXkxW5P8f0Jo10//I
 xKfDnI9Dfx24SOtyhR8imAg0/1wbmM8SNx71PIr5PthsqSaBO6p6b6LXHmbLN8yP9++x
 Q7qkFZdG2zwM7PRWaxtXpqX2y4zuIelHJj0HJ9Pq8E9yYX6euEN7K/uIikcAioFBFeIf
 MPEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1754032355; x=1754637155;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=cp7ZlUFpTOLuK20DEg24hPOoHghtsY5j2LEPHZ5AsCA=;
 b=hHQ44ua7M1vwljA1rNfE/3nXj4TUSO1y7GmCbUVGe//wueatgb6x8x27qWe6JLpoYa
 GJ9MjXWlwnoouF3qRBiPRxu1JB6WSr0YYhO3bWS8biGcZaYemCw/5pL610rlVra5A+Lj
 zxK4FCiYsUc6dmWRJTazWFWCvK8pcMXH3HJdy919i/LenkXCyX16o/2o5tWxqssI8uq8
 4RuX/Dl5+JZdJ+HgOb6oXnaQhfRcK1w6BvW6qm9eqzcmQzWrr2bi6R7luQz/emlZ8zuH
 7OBPkDjNoXPVMlzIgAVbRyLcldQlOzg6G2uQo2jvYrldx0CJsEN6wK9qpj15cV0VgJzp
 237Q==
X-Gm-Message-State: AOJu0YxfGww/JfqsaAimZzB43KA5gPDrEKny4jRLogHKhR9EuydEJqz3
 ydcai6Gjz2UeXUYTvUuz3/7aQFQU3ExLHzJBllpMKIrO5mzVUo+ZQHOG/igZ5QJL0AEUjBBBt4g
 sAyCwgN61lOGlTIXpVOSyQuoR+X9Y30ak3Pgc
X-Gm-Gg: ASbGnctq+iMVL4J7JqOqa9YZIsOCTsJBqaNI28AxEy5MhaaGqFlqdq6Ot/vCwAbZX1V
 Z1yPC6JFcMYSJ4U6VourAKCrdgq34h5v4bpvpkjVQt3k85uw9THq2y5Toi3DuE0Izysun5qV8xF
 2g1DzesOCbalZfXWBrv7Q+McD1frFMjpCaNlhtwxqcziL97K4kyqr/s2mAMn955dNlshTJHK8zb
 A+SxzA=
X-Google-Smtp-Source: AGHT+IFbu+PhJ0BiFnaHqu+b0WmTCLt0bhZxUZZmL0yNNrLoXYgVPw4ro4RPiD+yQKTdUZoxYm7Za9TwEL2nXFS0t3Y=
X-Received: by 2002:a2e:9a0a:0:b0:32b:a85f:c0b8 with SMTP id
 38308e7fff4ca-33224a796ddmr38463101fa.9.1754032354794; Fri, 01 Aug 2025
 00:12:34 -0700 (PDT)
MIME-Version: 1.0
References: <b24eb5f19d0b36d2594d146117166bb5@hamtam.de>
In-Reply-To: <b24eb5f19d0b36d2594d146117166bb5@hamtam.de>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Fri, 1 Aug 2025 10:12:23 +0300
X-Gm-Features: Ac12FXxZV6VHivtY7FTLl5gsOaoM8-boEP8MlVq9EqSeFRKkRRITYUvAIGsmyro
Message-ID: <CAEaD8JONgV4vf3OCjWvAOOYgTr1OqVcZqkKuVX6j7Syf33C_JA@mail.gmail.com>
Subject: Re: Status of [RFC] Add xHCI support
To: The development of GNU GRUB <grub-devel@gnu.org>
Received-SPF: pass client-ip=2a00:1450:4864:20::230;
 envelope-from=phcoder@gmail.com; helo=mail-lj1-x230.google.com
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
Content-Type: multipart/mixed; boundary="===============3291380149976891486=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============3291380149976891486==
Content-Type: multipart/alternative; boundary="0000000000006ea138063b487b0d"

--0000000000006ea138063b487b0d
Content-Type: text/plain; charset="UTF-8"

Right now we're focused on an upcoming release and what comes in it. This
work is excellent and very much needed but will come in after release. If I
forget about it, feel free to drop me a line in personal message

Regards
Vladimir 'phcoder' Serbinenko

On Thu, 31 Jul 2025, 17:33 Martin Thomas, <mtgrubdev@hamtam.de> wrote:

> Hello dear Grub developers,
>
> My colleague Waldemar created an RFC to get XHCI support into the
> upstream Grub:
> https://lists.gnu.org/archive/html/grub-devel/2025-05/msg00102.html
>
> It would be nice if we could get a response to this RFC.
> We are happy to make any necessary adjustments, so we are very
> interested in receiving a response.
>
> Best regards
>
> Martin
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--0000000000006ea138063b487b0d
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto"><div>Right=C2=A0now we&#39;re focused on an upcoming rele=
ase and what comes in it. This work is excellent and very much needed but w=
ill come in after release. If I forget about it, feel free to drop me a lin=
e in personal message=C2=A0</div><div><br></div><div data-smartmail=3D"gmai=
l_signature">Regards<br>Vladimir &#39;phcoder&#39; Serbinenko<br></div></di=
v><br><div class=3D"gmail_quote gmail_quote_container"><div dir=3D"ltr" cla=
ss=3D"gmail_attr">On Thu, 31 Jul 2025, 17:33 Martin Thomas, &lt;<a href=3D"=
mailto:mtgrubdev@hamtam.de">mtgrubdev@hamtam.de</a>&gt; wrote:<br></div><bl=
ockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #=
ccc solid;padding-left:1ex">Hello dear Grub developers,<br>
<br>
My colleague Waldemar created an RFC to get XHCI support into the <br>
upstream Grub:<br>
<a href=3D"https://lists.gnu.org/archive/html/grub-devel/2025-05/msg00102.h=
tml" rel=3D"noreferrer noreferrer" target=3D"_blank">https://lists.gnu.org/=
archive/html/grub-devel/2025-05/msg00102.html</a><br>
<br>
It would be nice if we could get a response to this RFC.<br>
We are happy to make any necessary adjustments, so we are very <br>
interested in receiving a response.<br>
<br>
Best regards<br>
<br>
Martin<br>
<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank" rel=3D"noreferrer">=
Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer noreferrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/g=
rub-devel</a><br>
</blockquote></div>

--0000000000006ea138063b487b0d--


--===============3291380149976891486==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============3291380149976891486==--

