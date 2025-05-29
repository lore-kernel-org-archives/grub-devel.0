Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 73320C54FB3
	for <grub-devel@archiver.kernel.org>; Thu, 29 May 2025 19:14:23 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uKihe-0002q3-K0; Thu, 29 May 2025 15:14:10 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <abouabdellatif.9@gmail.com>)
 id 1uKhXw-0002Ig-8q
 for grub-devel@gnu.org; Thu, 29 May 2025 14:00:04 -0400
Received: from mail-pj1-x1034.google.com ([2607:f8b0:4864:20::1034])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <abouabdellatif.9@gmail.com>)
 id 1uKhXu-0007Qt-29
 for grub-devel@gnu.org; Thu, 29 May 2025 14:00:03 -0400
Received: by mail-pj1-x1034.google.com with SMTP id
 98e67ed59e1d1-311bd8ce7e4so939428a91.3
 for <grub-devel@gnu.org>; Thu, 29 May 2025 11:00:01 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1748541600; x=1749146400; darn=gnu.org;
 h=to:subject:message-id:date:from:mime-version:from:to:cc:subject
 :date:message-id:reply-to;
 bh=at4lEPmCz2CDuumEZxvxkdGP1DXEJ7u++mA6t4mZarQ=;
 b=KG6zExnTAKK3h0shJbI85eaEizfgpthFRVoL7bSYl2wK/tGVpYmhSl6G6wsJyAUhrn
 120IZt9+7kS2NTv1iwu99X20ssyBPIoayAxYM8b4vBeXc3n5EkESYHl/SZ20CG4Fx2A/
 oJ5YF6gyrPWQHJ84pZ8xa87TcVIyPEYB8zArCBsq+YyfddjxubkbaLoROrw4PlQ92n8z
 idoNB9Td7m+ImvGsuNgs8pgCE0YSkzqprfRwumfno9z72DG3kuWA/BvDShkAZQaT0LaC
 SGerwfoBPW3i3iHeqtjlJDPMMFgy7Nlz5FiQ1WtjJIBjDWgUTcvrBYzgzhQTTVynQgGI
 slbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1748541600; x=1749146400;
 h=to:subject:message-id:date:from:mime-version:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to;
 bh=at4lEPmCz2CDuumEZxvxkdGP1DXEJ7u++mA6t4mZarQ=;
 b=WD+C52s4C/eYL9R2m+86NtMonbyvW/nYO46MdQX6IS5494wezK004J2RzAmIcRYYEs
 UUFf1LFsiJwP7IZigO18GWnMLUwmb7EkCE3HrJXVfA8EfjPQB4z6xLHj548mkWujW1l1
 W48lGaOqxnI0LVy8cKgfIkK6bTwc9q2kffn7/7fdjRhcB1qlQX3aBN/J32CuYtex4NNV
 3T7147X2CWZEZMOiSlIOaX02d8fm/jX63l7JrsJNyyVJg1pbChp9hnoQDROfL+lrPkC1
 Ru/4V1fu7vc5WtMsW3R67mv7MHJ045r60HSTR2wJkIVSr9ONWPCKb7blr7A3yBPIaGuK
 +EMA==
X-Gm-Message-State: AOJu0YxFWshVyvw8YQEfa4d5GaMcfVjQrHgpTyJCTt+W33FXrj6ZMblM
 2c1+AyM7BW1ptpI+GwUxjQkdVoxJ4APd0IdxAebcPEKd8g3Wdnc6u0dHaBSI4pRUE42uawOceZO
 efG7ERhirNlPMX9/otYJqK5RlgIUW6qw+yjEz
X-Gm-Gg: ASbGncscvNEhGQE6AbVSmmqlwMMglQdza79v6m/GFJyOUhoUUeeGv6Qy1ev/TeK4I48
 uXLxL0L0C+QhWLCxqZfgTnJxDB98e0nJXxVFbZhBVnm/UpA39b3yUltagWfgOTv8lTwYK2pGDH2
 1q05Fq4W4wcfa1anT33aWVuk3CaLZlWuLp
X-Google-Smtp-Source: AGHT+IHf7dNrFoLUbw6f2f0XCJBkBB5kqo3gaHp5yX7+rxdr5Vh0PbkeBFV++RLj+mnnJelQiz1tnoc+SemQn+S8cWg=
X-Received: by 2002:a17:90b:3f10:b0:311:e8cc:4256 with SMTP id
 98e67ed59e1d1-31241a7fe52mr617137a91.22.1748541599852; Thu, 29 May 2025
 10:59:59 -0700 (PDT)
MIME-Version: 1.0
From: abouelabbes abdellatif <abouabdellatif.9@gmail.com>
Date: Thu, 29 May 2025 18:59:47 +0100
X-Gm-Features: AX0GCFuEuO8lg3sFufuMGLH57meF2RTGVZnNbUOHFw8keIVUw0vJvhfthXLwrVQ
Message-ID: <CAMKe+6ptzoCwwZub4Qqq=SRa5vdJGLzPcd=aV7J1x11+HVahTg@mail.gmail.com>
Subject: Interest in GRUB Development and Learning Internals
To: grub-devel@gnu.org
Received-SPF: pass client-ip=2607:f8b0:4864:20::1034;
 envelope-from=abouabdellatif.9@gmail.com; helo=mail-pj1-x1034.google.com
X-Spam_score_int: -15
X-Spam_score: -1.6
X-Spam_bar: -
X-Spam_report: (-1.6 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001, HTML_MESSAGE=0.001,
 HTML_OBFUSCATE_05_10=0.26, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Thu, 29 May 2025 15:14:08 -0400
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
Content-Type: multipart/mixed; boundary="===============7202562336446843477=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============7202562336446843477==
Content-Type: multipart/alternative; boundary="000000000000ef2af506364a1009"

--000000000000ef2af506364a1009
Content-Type: text/plain; charset="UTF-8"

Dear GRUB Development Team,

My name is Abdellatif Abouelabbes, and I am currently studying and
experimenting with operating system development. As part of this learning
process, I have been exploring the GRUB bootloader and how it interacts
with the Multiboot2 specification.

I am very interested in understanding the internals of GRUB 2 and possibly
contributing to the project in the future. I would appreciate any guidance
on how to get started with building GRUB from source, understanding its
modular architecture, and participating in development discussions.

Thank you for maintaining such an important and powerful open-source
project. I look forward to learning from this community and contributing
where I can.

Best regards,
Abdellatif Abouelabbes
Azli, Marrakech, Morocco
Email: abouabdellatif.9@gmail.com
GitHub: https://github.com/abdellatif71

--000000000000ef2af506364a1009
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">Dear GRUB Development Team,<br><br>My name is Abdellatif A=
bouelabbes, and I am currently studying and experimenting with operating sy=
stem development. As part of this learning process, I have been exploring t=
he GRUB bootloader and how it interacts with the Multiboot2 specification.<=
br><br>I am very interested in understanding the internals of GRUB 2 and po=
ssibly contributing to the project in the future. I would appreciate any gu=
idance on how to get started with building GRUB from source, understanding =
its modular architecture, and participating in development discussions.<br>=
<br>Thank you for maintaining such an important and powerful open-source pr=
oject. I look forward to learning from this community and contributing wher=
e I can.<br><br>Best regards, =C2=A0<br>Abdellatif Abouelabbes =C2=A0<br>Az=
li, Marrakech, Morocco =C2=A0<br>Email: <a href=3D"mailto:abouabdellatif.9@=
gmail.com">abouabdellatif.9@gmail.com</a> =C2=A0<br>GitHub: <a href=3D"http=
s://github.com/abdellatif71">https://github.com/abdellatif71</a>=C2=A0=C2=
=A0<br></div>

--000000000000ef2af506364a1009--


--===============7202562336446843477==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============7202562336446843477==--

