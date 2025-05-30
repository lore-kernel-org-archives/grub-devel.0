Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 7D2A1C5B549
	for <grub-devel@archiver.kernel.org>; Fri, 30 May 2025 12:12:20 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uKyad-0001Ve-Ac; Fri, 30 May 2025 08:12:00 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1uKyaX-0001S2-9j
 for grub-devel@gnu.org; Fri, 30 May 2025 08:11:53 -0400
Received: from mail-ed1-x533.google.com ([2a00:1450:4864:20::533])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1uKyaU-0005IG-P5
 for grub-devel@gnu.org; Fri, 30 May 2025 08:11:52 -0400
Received: by mail-ed1-x533.google.com with SMTP id
 4fb4d7f45d1cf-6021b8b2c5fso3627329a12.2
 for <grub-devel@gnu.org>; Fri, 30 May 2025 05:11:49 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1748607108; x=1749211908; darn=gnu.org;
 h=cc:to:subject:message-id:date:from:mime-version:from:to:cc:subject
 :date:message-id:reply-to;
 bh=gFi5VyG5F0zf8F3izjI791mxfvqALVokeh6wqcTjZV4=;
 b=h/YxX8r27em/11J1eXBlFa5x5zHEowOlDLGSfbQ2cZFpXyR7G+USqNq7cLOp/vamM9
 IRiboDDXoCvZCuwYia//ZHPr097EdkxLfLcMM7Pfv7kKiyk42RpHkgAh8louWdGIrSiO
 Y+NUInUlfVitfSbjldfWSh6Tyolv4P5yTzPbDmECsNDoR2q45wvJw9SgF9/au3d4G/8w
 x9LY+0LNuELF3HvlP68jZC/q/GUZL7AWzzOSe1o/D0iRXypNF/CZwcFyR80TBHxzm86A
 TjHpqVTJ3+NdGBkYabQGxEkSuuQZa+bxFPeGY0Rj19xpWiM/G0Q1djF3nyM2v8TH368b
 gaHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1748607108; x=1749211908;
 h=cc:to:subject:message-id:date:from:mime-version:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to;
 bh=gFi5VyG5F0zf8F3izjI791mxfvqALVokeh6wqcTjZV4=;
 b=dXJT9ZxeQDqR77ojhqPJ2i90lI4BQ8QOiJldah5dTEkX6tuuZGWEIDHk0UI/jXjaL4
 zBoFunXexunh+kwwbWl6hwFpqGXDeX0rH8LieMLkpzZBsNWTuWZMMsidHO/ayiE74msF
 0EbqA+SrfGylrfKzAtwyz8grpX7x2dH6VoR8FNmGXlLOO7MWiwiUMSnuWPB5QNzBUxgi
 egj9IVkr++ZAV+d30fZSnIxSnFoOFYcOfkk2xg9nPC5iKE2toy6wEDi0dA25SKL+jPuW
 l0tOga8p/Sk8d+r11zbk4sgkL/bJCFS0rMwBVX1adh4K0/71M6aghwZqsr0O/NRwGEQs
 dmvQ==
X-Gm-Message-State: AOJu0YxgVslxfgc6C9kzVWMwbGMlGkEWLgHR/J1oRBKNrULAPvmVAkTD
 n30PClC4dE1A4uvgxfES6hL4t5F4GzbE/oVFkR3Iy1jP7rbZ+M7TJBGLRG9BbhfXLjR+7OsMrw5
 kKHuA6ksdIH/vflHqSrgtit7B38oustIEEA==
X-Gm-Gg: ASbGncsBn3UaATY9D+3+MwKQBhl8hkd0riRCdJs7uwXGRfWjHSLLBm68rSZ6HoNtnU7
 N7fZEKPVtLZvdFbS2wRgpVMZuVSj2Agjvbscq3RCpzJvLcXrxkdnjXwdD5Rtm7tD0HfmxxKCr+N
 E2Eq1BI3VUAq3WDVh1ujTZaMZjoIh6wAcGxqo=
X-Google-Smtp-Source: AGHT+IGPBeBpF35l6l4Mv+cL9pjPP0K9Gs2knhkdXpMJVQyNS/AK0KlAC0TgXWdtWnYnkgeydhMSlzP+LF/gOQavF3c=
X-Received: by 2002:a17:906:f587:b0:ad2:2a5d:b1ab with SMTP id
 a640c23a62f3a-adb3259a339mr277364566b.59.1748607107352; Fri, 30 May 2025
 05:11:47 -0700 (PDT)
MIME-Version: 1.0
From: Andrew Hamilton <adhamilt@gmail.com>
Date: Fri, 30 May 2025 07:11:36 -0500
X-Gm-Features: AX0GCFtfifjwau41YkiyEkt5apa9RUoFvX9zOzytbmjyf4nGgzVj6eai5nG7TSM
Message-ID: <CA+04=DZbc5gzgWoxaThyEDHRN4Ef6wxAvROdre+sWw9-2q_NdA@mail.gmail.com>
Subject: GNULIB GCC 15 Compiler Fix Question
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Daniel Kiper <daniel.kiper@oracle.com>,
 Vladimir Serbinenko <phcoder@gmail.com>
Received-SPF: pass client-ip=2a00:1450:4864:20::533;
 envelope-from=adhamilt@gmail.com; helo=mail-ed1-x533.google.com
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
Content-Type: multipart/mixed; boundary="===============3080192220154242302=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============3080192220154242302==
Content-Type: multipart/alternative; boundary="0000000000007c4de2063659512c"

--0000000000007c4de2063659512c
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hello,

I was going to tackle this issue where GRUB fails to compile on GCC 15 due
to a new warning triggered in GNULIB
https://savannah.gnu.org/bugs/?66470

GNULIB has recently updated (
https://gitweb.git.savannah.gnu.org/gitweb/?p=3Dgnulib.git;a=3Dblobdiff;f=
=3Dlib/base64.c;h=3D8a0edd4a6e5ceae5350ae824cc49c2ef906495e9;hp=3D6b1b0c2bd=
ab0bd7c4d3a4c45e5e9725a0a4552a5;hb=3D25df6dc4253480a343dde3376ce6fd99c316a5=
32;hpb=3D600d157a2e9cf1cb25f893debd4d59c90857e4b9
 ) to address this issue, would it be preferred that I cherry pick the
small change to GNULIB as a patch applied during bootstrap or should I work
to pull in the latest GNULIB?

Thanks,
Andrew

--0000000000007c4de2063659512c
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hello,<div dir=3D"auto"><br></div><div dir=3D"auto">I was going to tackle t=
his issue where GRUB fails to compile on GCC 15 due to a new warning trigge=
red in GNULIB</div><div dir=3D"auto"><div><a href=3D"https://savannah.gnu.o=
rg/bugs/?66470">https://savannah.gnu.org/bugs/?66470</a></div><br></div><di=
v dir=3D"auto">GNULIB has recently updated ( <div><a href=3D"https://gitweb=
.git.savannah.gnu.org/gitweb/?p=3Dgnulib.git;a=3Dblobdiff;f=3Dlib/base64.c;=
h=3D8a0edd4a6e5ceae5350ae824cc49c2ef906495e9;hp=3D6b1b0c2bdab0bd7c4d3a4c45e=
5e9725a0a4552a5;hb=3D25df6dc4253480a343dde3376ce6fd99c316a532;hpb=3D600d157=
a2e9cf1cb25f893debd4d59c90857e4b9">https://gitweb.git.savannah.gnu.org/gitw=
eb/?p=3Dgnulib.git;a=3Dblobdiff;f=3Dlib/base64.c;h=3D8a0edd4a6e5ceae5350ae8=
24cc49c2ef906495e9;hp=3D6b1b0c2bdab0bd7c4d3a4c45e5e9725a0a4552a5;hb=3D25df6=
dc4253480a343dde3376ce6fd99c316a532;hpb=3D600d157a2e9cf1cb25f893debd4d59c90=
857e4b9</a></div>=C2=A0) to address this issue, would it be preferred that =
I cherry pick the small change to GNULIB as a patch applied during bootstra=
p or should I work to pull in the latest GNULIB?</div><div dir=3D"auto"><br=
></div><div dir=3D"auto">Thanks,</div><div dir=3D"auto">Andrew</div>

--0000000000007c4de2063659512c--


--===============3080192220154242302==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============3080192220154242302==--

