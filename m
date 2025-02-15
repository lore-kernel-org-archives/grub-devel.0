Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id BD84CC021A0
	for <grub-devel@archiver.kernel.org>; Sat, 15 Feb 2025 14:52:44 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tjJWa-0003Oz-AF; Sat, 15 Feb 2025 09:52:08 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <guillaume.rattin.pro@gmail.com>)
 id 1tjGsT-0002Yb-1O
 for grub-devel@gnu.org; Sat, 15 Feb 2025 07:02:33 -0500
Received: from mail-lf1-x130.google.com ([2a00:1450:4864:20::130])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <guillaume.rattin.pro@gmail.com>)
 id 1tjGsQ-0007L7-RM
 for grub-devel@gnu.org; Sat, 15 Feb 2025 07:02:32 -0500
Received: by mail-lf1-x130.google.com with SMTP id
 2adb3069b0e04-543e4bbcd86so2961579e87.1
 for <grub-devel@gnu.org>; Sat, 15 Feb 2025 04:02:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1739620947; x=1740225747; darn=gnu.org;
 h=to:subject:message-id:date:from:mime-version:from:to:cc:subject
 :date:message-id:reply-to;
 bh=WlHneSlutsIZs0B6yye+tGom6t0CqJi8qsVRRVDjkdk=;
 b=b0eJ4DIpQRQfcZ17bpc/oQVJutH6t7g+fWA2sGjabs+hY5ZEx/SB/jixlLhbeU5Pt6
 VNTCYlZKpCZTsJCnN/Usx5cFjx84W8yFY5MqEz9Db9BjQn6pUgNbFvMngQj4Yf1kEedI
 ItozkhcLs6PHycjzNqUGTlNBwiVEaBe5WAab+ws4lmhm2kUQ/dXCKlZdW6jojK0nIZ1K
 WWSrBhY+7Vd7AdnGyXLIJZl0eWoMf3gmRt41GLbxM4YeUIeSmUqIGm5Cd0skRJ9QFaM3
 W9BkofLWp6tp5AjvOxZV14wuaAw58tdH9+Hr8XsEzcr4hECSU2YfJAbFdLmhPSSWLl1Y
 fbGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1739620947; x=1740225747;
 h=to:subject:message-id:date:from:mime-version:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to;
 bh=WlHneSlutsIZs0B6yye+tGom6t0CqJi8qsVRRVDjkdk=;
 b=q0P3GuCqpdrwgYl6AUmzxtDhV42aqs/6BHc/pPH4JZsmlpBoNIg/7Z4VrWJ5j14tFt
 FLP9LS4h+dkFIRR2pdQPzx445ytqgXtM3NNWaSTnZTgAvsJr8hWfX/LmuBiqFsowei4n
 fCenn9i8nowSDaEXqeoBHpot69C77cYJNmtFr529gSW3C7JjrRShCmjZdG/vZ+TWDeZ9
 SrfjGNY8VSJ7pp4lQR4qSP8KsP1mFclsFGyQRfV5StUv4TqLbiykjjeD7qF1SancPyE8
 2qocYqTd44Mbrm1bPFVq22eLWaiqEqGpK3vlW9KFqS0u666SV+M2tyItvSrLCnWgjUgB
 1XsA==
X-Gm-Message-State: AOJu0Yxv1XIwmwWeJ7TMjupWZwG+IIu+pbl/aUdEFKk2QRkBjjrcC92+
 6H5gUXje1MdusFD97Cl/eVhYaOJAJxTeM0mcjd2onMbJ08Xk7HkLvgdkJSL1hgzMybun0iXk1tS
 ig6Jyd1tN2k7SvBcAGzlj3NMJIHMilW5A
X-Gm-Gg: ASbGncuhnthUU2xnVmhmedLsY8tMG0uDdoFF8kD4A25ehk0AyYckaNgfloa6X+tRrnx
 ZjIg5N9lZoifzNH1zr1O1VKxlWzFR1wZuy6Lb6sYYpCgNBXifkPPjsKVaPGm1T57c1ZcGdlrhYs
 e+hJ8ePIcLajFhhhJSXQuTCaNP2+4=
X-Google-Smtp-Source: AGHT+IE4eG16NMdTpHWGg92B5ggHKoKFfWBZ0/pMhD3cyR0drQS6ogrs4I9A8t/RYsfLPBeaTBfyMzRdsLL8hIKAxCc=
X-Received: by 2002:a05:6512:3da2:b0:545:d27:e367 with SMTP id
 2adb3069b0e04-5452fe82dbdmr759219e87.42.1739620947144; Sat, 15 Feb 2025
 04:02:27 -0800 (PST)
MIME-Version: 1.0
From: Guillaume Rattin <guillaume.rattin.pro@gmail.com>
Date: Sat, 15 Feb 2025 13:02:15 +0100
X-Gm-Features: AWEUYZnADZ2q_8i0znH49ER04E_re7rlIjhNIQ22m30DYWkYdwtjp_JzHuIF2kY
Message-ID: <CAGnWTNsJVOKE=RKqip4De8vQNDfZTDkXPj8HTyECa+ekJ1tdgA@mail.gmail.com>
Subject: i386-pc version of Grub with setup_var
To: grub-devel@gnu.org
Received-SPF: pass client-ip=2a00:1450:4864:20::130;
 envelope-from=guillaume.rattin.pro@gmail.com; helo=mail-lf1-x130.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 HTML_MESSAGE=0.001, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Sat, 15 Feb 2025 09:52:07 -0500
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
Content-Type: multipart/mixed; boundary="===============1143361408321701288=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============1143361408321701288==
Content-Type: multipart/alternative; boundary="00000000000099381a062e2d109b"

--00000000000099381a062e2d109b
Content-Type: text/plain; charset="UTF-8"

Hello,

I am searching for an i386-pc version of Grub with the setup_var command,
do you know where I could find it?
Many thanks for your help,

Best regards,
Guillaume R.

--00000000000099381a062e2d109b
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div>Hello, <br></div><div><br></div><div>I am searching f=
or an=20
i386-pc version

of Grub with the setup_var command, do you know where I could find it? <br>=
</div><div>Many thanks for your help, <br></div><div><br></div><div>Best re=
gards, <br></div><div>Guillaume R.=C2=A0</div></div>

--00000000000099381a062e2d109b--


--===============1143361408321701288==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============1143361408321701288==--

