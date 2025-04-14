Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id D8340C3601E
	for <grub-devel@archiver.kernel.org>; Mon, 14 Apr 2025 07:27:36 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1u4EDr-0004YZ-Ll; Mon, 14 Apr 2025 03:27:18 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1u4EDX-0004XZ-MP
 for grub-devel@gnu.org; Mon, 14 Apr 2025 03:26:56 -0400
Received: from mail-lj1-x22d.google.com ([2a00:1450:4864:20::22d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1u4EDU-00027d-Eo
 for grub-devel@gnu.org; Mon, 14 Apr 2025 03:26:54 -0400
Received: by mail-lj1-x22d.google.com with SMTP id
 38308e7fff4ca-3104ddb8051so21476931fa.1
 for <grub-devel@gnu.org>; Mon, 14 Apr 2025 00:26:49 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1744615607; x=1745220407; darn=gnu.org;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:from:to:cc:subject:date:message-id:reply-to;
 bh=ZKoEMmUdxMQ8YUR6v725oIY7uGFLmwm6eZqrHSkSulU=;
 b=kFmOnBs2j0UOfQ6logrOMsZvGJf6x8HzgHi8PMN4hmHD4lUxnuI5jZRewOvKym58hL
 9HnFA0qcDscha4N0mZ2PyFWBfGjRcPC5XXV0mAgURjpiFmCEl88vXiEv7LS3jhAJysuq
 M89qeyYR+whI9PLDVFjOxKioCvFapKngXl+07LfgsJONl1xoKhy7bOdPDN78TVXxcyCj
 agMA9fIW3cq+1ucf/rG7yFUO7MQsIqV1ihaP2Drck3rr4WKtsQyMCS5bBZUIAH7T32+i
 AUdYJE+9+nJbJ43wFlNPj4BTn8vs4MaFA5JrPjYc+Wml1u8qMhSBQ5D6kVFJn5HaRPkC
 KbJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1744615607; x=1745220407;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=ZKoEMmUdxMQ8YUR6v725oIY7uGFLmwm6eZqrHSkSulU=;
 b=NL10uQDAArRFVkkf2xEa0p5/8yC5pRrXZwy6osA+Jj/qd2jCYS4OF6aT2bH5o3ZG7B
 SdHhIg47gzsaLVZxI4+DOZUhb6LS7FVVpujuuS1vQKxgQDS82zBZVCEgq5A3iR7bgt9e
 GPTwsDvx8ZpfK5+uTA0DKbuuIzDRbYVo8trdXtNGlYeAaU/BYTl/aVXy9kGNTtk5T2Lj
 bTU7goGeb3tpRMMPCMxlvK6VDLSXD/bKift85cwoA0mP68D6gMUhrte2QxCwgbBKWipg
 q2E3mvchrQx34RSTIiZbByVeeOXyrJWknOWK7vUjQ8xSAUYY2KjFoYoVWKICoM1t0wTu
 fwvQ==
X-Gm-Message-State: AOJu0YzJcSmmC8wljgn7WHdEEPmg+dudX4kXBAnsbDSWHyTyRvr0yalw
 fH1U+s3yv3RLbUG0M6WB1J5/ahacZ8Ycnlj4MTUWo2/DjeO54UezMdABla1VTFPeGCwd6aujht6
 L0yKIyOYBSpjKgC0WTGdNKXixTCZSfQ==
X-Gm-Gg: ASbGnctDbhIhocgLm+RKZ8AgyJ+FHcVeS5c8CWPP7eUhdfWod8l7eayMRZX11+ILIHu
 qmMGjTHEuTffK5Lh6yrE8LS/2IABDWjrky8fkE6y0jQs3RLVtRXsxuyQwhAr3VkA5hWRFvOsoW/
 S8gGOnBDAV7MKu3UKc4tF8IuI=
X-Google-Smtp-Source: AGHT+IG50kEsO3kl/Dj2Twnds6xB8NpiR8Pns5Xb4uvDSts+VosNHu/c9NlRo+sqqopzZgx04aK/zCiuNnOwxyZhOsU=
X-Received: by 2002:a05:651c:1448:b0:30c:5190:b264 with SMTP id
 38308e7fff4ca-310499fb271mr37116721fa.20.1744615607017; Mon, 14 Apr 2025
 00:26:47 -0700 (PDT)
MIME-Version: 1.0
References: <20250414012106.54782-1-TonyWWang-oc@zhaoxin.com>
In-Reply-To: <20250414012106.54782-1-TonyWWang-oc@zhaoxin.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Mon, 14 Apr 2025 10:26:36 +0300
X-Gm-Features: ATxdqUF6JQCkgq19fzHu6F__e0SIw9RXptrDZoplVsexVo-3dWESJAZa8wlz3kM
Message-ID: <CAEaD8JONWYutzG03Y5od+sMGMe=5FjdrtHw1d-v0ZKRs-urA4A@mail.gmail.com>
Subject: Re: [PATCH] i386: Reduce the time of set VESA mode by clearing FB
 directly for Zhaoxin/Glenfly card
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: CobeChen@zhaoxin.com, TimGuo@zhaoxin.com, LeoLiu-oc@zhaoxin.com, 
 SherryZhang@zhaoxin.com, JoanneBao@glenfly.com, JasonHe@zhaoxin.com
Received-SPF: pass client-ip=2a00:1450:4864:20::22d;
 envelope-from=phcoder@gmail.com; helo=mail-lj1-x22d.google.com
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
Content-Type: multipart/mixed; boundary="===============0550840424326345732=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============0550840424326345732==
Content-Type: multipart/alternative; boundary="00000000000086a9180632b7f940"

--00000000000086a9180632b7f940
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Le lun. 14 avr. 2025, 05:38, Tony W Wang-oc <TonyWWang-oc@zhaoxin.com> a
=C3=A9crit :

> While calling VBIOS to set VESA mode, BIOS/GRUB can indicate VBIOS to cle=
ar
> frame buffer, it can also indicate VBIOS to skip this and do the clearing
> itself by access linear frame buffer directly.
>
> Zhaoxin/Glenfly VBIOS is running at real mode and can only access the fir=
st
> 1M memory, which means it can't access linear frame buffer directly. So t=
he
> first way will take more time.
>
Can you add this explanation to the comment above or inside the if?
Otherwise Reviewed-By: Vladimir Serbinenko <phcoder@gmail.com>

--00000000000086a9180632b7f940
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto"><div><div><br></div><div><br></div><br><div class=3D"gmai=
l_quote gmail_quote_container"><div dir=3D"ltr" class=3D"gmail_attr">Le lun=
. 14 avr. 2025, 05:38, Tony W Wang-oc &lt;<a href=3D"mailto:TonyWWang-oc@zh=
aoxin.com">TonyWWang-oc@zhaoxin.com</a>&gt; a =C3=A9crit=C2=A0:<br></div><b=
lockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px =
#ccc solid;padding-left:1ex">While calling VBIOS to set VESA mode, BIOS/GRU=
B can indicate VBIOS to clear<br>
frame buffer, it can also indicate VBIOS to skip this and do the clearing<b=
r>
itself by access linear frame buffer directly.<br>
<br>
Zhaoxin/Glenfly VBIOS is running at real mode and can only access the first=
<br>
1M memory, which means it can&#39;t access linear frame buffer directly. So=
 the<br>
first way will take more time.<br></blockquote></div></div><div dir=3D"auto=
">Can you add this explanation to the comment above or inside the if? Other=
wise Reviewed-By: Vladimir Serbinenko &lt;<a href=3D"mailto:phcoder@gmail.c=
om">phcoder@gmail.com</a>&gt;</div></div>

--00000000000086a9180632b7f940--


--===============0550840424326345732==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============0550840424326345732==--

