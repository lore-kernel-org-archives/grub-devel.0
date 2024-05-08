Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 759DAC25B4F
	for <grub-devel@archiver.kernel.org>; Wed,  8 May 2024 19:27:23 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1s4mvv-0002N7-FK; Wed, 08 May 2024 15:26:32 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <kyle.bader94@gmail.com>)
 id 1s4mG4-0003vC-Ij
 for grub-devel@gnu.org; Wed, 08 May 2024 14:43:17 -0400
Received: from mail-vk1-xa2d.google.com ([2607:f8b0:4864:20::a2d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <kyle.bader94@gmail.com>)
 id 1s4mG2-0007hI-QD
 for grub-devel@gnu.org; Wed, 08 May 2024 14:43:16 -0400
Received: by mail-vk1-xa2d.google.com with SMTP id
 71dfb90a1353d-4df2630c49dso12854e0c.3
 for <grub-devel@gnu.org>; Wed, 08 May 2024 11:43:13 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1715193792; x=1715798592; darn=gnu.org;
 h=to:subject:message-id:date:from:mime-version:from:to:cc:subject
 :date:message-id:reply-to;
 bh=2vUu2jMBfKg/r0P3msSWMJMh4ZGeCY1wPJRDrR7kLf4=;
 b=TZrqfALLXEbCDD4z3U5g125wGWWp32HI6TWzxPBpcTMLjFPhe0c3mTweY/c6uOVk5I
 FbCthIqsLycVn9foBtlW7uf0QVPoDioyWudIpY3iDrfjPhnn+Z49HIUrGQ7rVBxY4wjf
 y9NS5/BjHljvucjm3o7Fi6M34W1EUq0cLZYuLdn86wCDac25EAwwHAHSmX1DvQeDuNg9
 v174kMVViTduBrv034FzAiRFfdGUCZkyffJ03xj78DcIYyUVgj1pyOypDFEAg1MxApbY
 SzAsP+a5Z48GbG52mJyWld83kJF/NwN77anw4pOmeeXIm2KPSRu4CwGGhM4/95d8i9C1
 CUOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1715193792; x=1715798592;
 h=to:subject:message-id:date:from:mime-version:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to;
 bh=2vUu2jMBfKg/r0P3msSWMJMh4ZGeCY1wPJRDrR7kLf4=;
 b=hrEB47W5uJMcxK2fKPbC7C5/h/1GYxb+6oof8GjXJ3Htnhac46dOAY6/FSvi4MoWaE
 bfOk0GyX1OUmADlLC4IJZwRfWTW7DRTpyL2NiD1d8IU6nG8hxaPs7ZpQIPjNWXTXJSeB
 OSz5SG8s3kBG4xBBOa/D6vbPNHSyry8Wi89cGVOhzontzZE6xAj7GUDjmHS09ajS1Oqd
 jCgr5LN3DgdfgKLNYhkBEnZk8sfCDgXnswqWXbpIIGDSoekOgzqwf+JKRbV6chCKr8rn
 T9CIe5SffkiMew54sAUfuUTQU4oyIMBw3bfMWorWFzv0GtKMyMdxNWXEtncvaLeV06Yd
 qLEg==
X-Gm-Message-State: AOJu0YweiITkaoB4EVATbMW7kaJfM6xIJ6V4j2RBfOC4xQgCz/AZmXK+
 egwWy0E60jJ/f4fgHlLA+hpK+1gADcr9r6lrbv8QV6HY8du0nlG/tskSMrmEm2GkSmgzk+0Uh8O
 H07gkVOUVuNi4THzC8gmZr+Fpa+9YhQ==
X-Google-Smtp-Source: AGHT+IEqh+YPBegsJU38HZnyAusXP+0ZYz8Ds7T5j7tQicpd2WN7WOS90SmZkyFFCoZeChcmSH9K2DgVtZHR+bFYh50=
X-Received: by 2002:a05:6122:8d6:b0:4df:2137:e929 with SMTP id
 71dfb90a1353d-4df693986e1mr3032716e0c.15.1715193791804; Wed, 08 May 2024
 11:43:11 -0700 (PDT)
MIME-Version: 1.0
From: Kyle Bader <kyle.bader94@gmail.com>
Date: Wed, 8 May 2024 12:43:00 -0600
Message-ID: <CABkPzvhVe_FBE4-K9khe8v9OWgbKCV9sh+pKzdqbRhKQnOpbvw@mail.gmail.com>
Subject: Rotation WIP status
To: grub-devel@gnu.org
Received-SPF: pass client-ip=2607:f8b0:4864:20::a2d;
 envelope-from=kyle.bader94@gmail.com; helo=mail-vk1-xa2d.google.com
X-Spam_score_int: -17
X-Spam_score: -1.8
X-Spam_bar: -
X-Spam_report: (-1.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001, HTML_MESSAGE=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Wed, 08 May 2024 15:26:27 -0400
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
Content-Type: multipart/mixed; boundary="===============4457098938922983704=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============4457098938922983704==
Content-Type: multipart/alternative; boundary="000000000000ae7eae0617f5accc"

--000000000000ae7eae0617f5accc
Content-Type: text/plain; charset="UTF-8"

Good afternoon grub devs,

I see phcoder has a branch for the framebuffer rotation, with latest commit
labeled WIP. The branch is quite dated now so I'm willing to assume work
has stalled on this branch? I'm just wondering if there are any plans to
implement this feature into future releases? I had a quick look at it last
night and this branch seems to compile fine even after merging to latest
master, and changing the output terminal to gfxterm does appear to rotate
the terminal, although the font glyphs aren't being rendered properly. I'd
really like to see this feature implemented and am willing the work so long
as I'm not stepping on any toes. With that being said, does anyone have any
insight into this branch? Is there any particular reason or technical
hurdle preventing its implementation?

Thanks in advanced,
Kyle Bader

--000000000000ae7eae0617f5accc
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto">Good afternoon grub devs,<div dir=3D"auto"><br></div><div=
 dir=3D"auto">I see phcoder has a branch for the framebuffer rotation, with=
 latest commit labeled WIP. The branch is quite dated now so I&#39;m willin=
g to assume work has stalled on this branch? I&#39;m just wondering if ther=
e are any plans to implement this feature into future releases? I had a qui=
ck look at it last night and this branch seems to compile fine even after m=
erging to latest master, and changing the output terminal to gfxterm does a=
ppear to rotate the terminal, although the font glyphs aren&#39;t being ren=
dered properly. I&#39;d really like to see this feature implemented and am =
willing the work so long as I&#39;m not stepping on any toes. With that bei=
ng said, does anyone have any insight into this branch? Is there any partic=
ular reason or technical hurdle preventing its implementation?</div><div di=
r=3D"auto"><br></div><div dir=3D"auto">Thanks in advanced,</div><div dir=3D=
"auto">Kyle Bader</div></div>

--000000000000ae7eae0617f5accc--


--===============4457098938922983704==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============4457098938922983704==--

