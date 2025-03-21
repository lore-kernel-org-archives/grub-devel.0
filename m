Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id E2B16C36007
	for <grub-devel@archiver.kernel.org>; Fri, 21 Mar 2025 20:52:24 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tvjLW-0004jG-PS; Fri, 21 Mar 2025 16:52:02 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1tvjLS-0004iy-W4
 for grub-devel@gnu.org; Fri, 21 Mar 2025 16:52:00 -0400
Received: from mail-lj1-x236.google.com ([2a00:1450:4864:20::236])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1tvjLM-00055P-J0
 for grub-devel@gnu.org; Fri, 21 Mar 2025 16:51:58 -0400
Received: by mail-lj1-x236.google.com with SMTP id
 38308e7fff4ca-30762598511so27152431fa.0
 for <grub-devel@gnu.org>; Fri, 21 Mar 2025 13:51:51 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1742590309; x=1743195109; darn=gnu.org;
 h=to:subject:message-id:date:from:mime-version:from:to:cc:subject
 :date:message-id:reply-to;
 bh=ZBiMfyqlAlfZzOfHqBfc6obCnLa75cm5aSDgkaThtcI=;
 b=QX1Q3FZfyQOp+su6HvmKt3GLzFvcXXPRQK5SiB65p2H/QaQd7VMcJNSx6gzPaz+xCZ
 S7ueOJc6Jl0735jbT2AQsZkyYgbFqGNI06p9YGu7ETDH8lKPK2LAri17GBTbACUmUSHI
 CTpSUA4S1o12WxCj23glZuopt9R/EQCj/eYwmUpDwntB3h/lv++lYcBVG9+P4xMZRtJC
 w9X1PDe+AZK0BYh6qbcPo8zzrXtQ6cRIbK+nU2Mfj29PUtQXWgKGXzrCKjaig0TitSbG
 P31qVEdjwowpRchRzTzBirUljzvq9tHeTT8JvoEda4f40B1CmjtvFOUU0OBSzEcaq+Sl
 FWfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1742590309; x=1743195109;
 h=to:subject:message-id:date:from:mime-version:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to;
 bh=ZBiMfyqlAlfZzOfHqBfc6obCnLa75cm5aSDgkaThtcI=;
 b=Yw6GXiplboGHlfx00y0rnQuHzMUP9olvsc2FNZwg83oAOy0tnpxzTuBNVTXdmzOUIV
 JQfgGawmknSjBRk2S5GxSYXKHMxQdo6l0p47CHpNuX0jR3raRaWPdqDqf0SmVclEQ/bQ
 WqOs4Eu42WWUzJT5G6XQVaQahE7QA4VPKqqkme2MFVCsD8kqzTLMy/6Wdn6tege3dN80
 C86jqLOnzK+McQpHJOz762wRSL5DKAMjZlmBl3pY8CrirljcbrjBDyoF85i91aCIL47s
 oH4q2MDHjYce0l22n26NZX4bZcvtdWI0bMudZTqx6nKJ7nJlUsafAKq9HWSQ9Dh8IIWg
 ePXQ==
X-Gm-Message-State: AOJu0Yzd5Z77jjL0CUegjMNHIYv9YdTGE/+4l4/WWZIP8jVQKRvEnHFB
 P967g2pBKsrb7tr6REi6IY01q496gCe5oh2XqH80Atm+88NkDu14tgkrVe/EQBgACj6DPr6B9Fs
 6aO4cb2iM3Q3l0hwFjwFVhVOEKw1BVm6D
X-Gm-Gg: ASbGnctwaM0/LhI5XwBHJkl7CWwbobYUIV50VMrJhaPHCD/u8svJxMQnEYxHGHSYUUt
 P4XgJDo5VQtz1SXGxmt0YkIq9rwmIJzMNy8okI5j14Kvzbaqkf71ZwzM5TJdP/U4+/a5oNLUMNv
 kk57mgZR8GmRh9Ho3Y07LgDMxE
X-Google-Smtp-Source: AGHT+IEYm1wFimzcfXNgw3LMQfuvfh/MW+e1qx5QGy33usMjLBMLiYvfMtVZqsMu50bezHe7TaSLZz8ZmHRzkqlP404=
X-Received: by 2002:a2e:90d9:0:b0:30b:b184:a8ef with SMTP id
 38308e7fff4ca-30d7e234ef9mr14687261fa.14.1742590308468; Fri, 21 Mar 2025
 13:51:48 -0700 (PDT)
MIME-Version: 1.0
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Fri, 21 Mar 2025 23:51:39 +0300
X-Gm-Features: AQ5f1JrayeWKW5HXCM-fMvxI6b2L3n-hs7vtQ554lpazDzwjqwqtvP2T--NJnv0
Message-ID: <CAEaD8JPf2yn4CHVz6gogKqr7sbS+rgoDT8AHQ2wkq7oLG-RU3A@mail.gmail.com>
Subject: [RFC] Rust in GRUB
To: The development of GRUB 2 <grub-devel@gnu.org>
Received-SPF: pass client-ip=2a00:1450:4864:20::236;
 envelope-from=phcoder@gmail.com; helo=mail-lj1-x236.google.com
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
Content-Type: multipart/mixed; boundary="===============5458316230248945557=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============5458316230248945557==
Content-Type: multipart/alternative; boundary="00000000000053554e0630e06cf6"

--00000000000053554e0630e06cf6
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hello, I was playing with adding Rust embedded in GRUB. I=E2=80=99ve pushed=
 results
to 2 repos:
Module goes to https://github.com/phcoder/grub-rust-hello/tree/master
Changes in GRUB are found at https://github.com/phcoder/GRUB/tree/rust
Notes on implementation:
Only i386-pc is implemented right now but it=E2=80=99s not a technical limi=
t, just
others are not implemented yet.
I changed GRUB to use ET_DYN (.so) binaries as modules instead of ET_REL
(.o).
I disabled mregparm=3D3. -Z regparm=3D3 in Rust generally works but the cal=
ls
to memcpy() still uses regparm=3D0 calling convention. Perhaps it=E2=80=99s=
 a bug on
Rust side, perhaps we need an adapter on our side.
It=E2=80=99s compiled with panic=3Dabort. Unwinding panics require
rust_eh_personality that isn=E2=80=99t implemented yet.
src/lib.rs is an example of hello world and grub_lib.rs is a grub-rust
adapter. Ideally they should be in separate crates
Every module now pulls in rust runtime. Idk how to switch to a shared
runtime
Consider it more an experiment and request for comments than a working
product. I would be interested to hear any comments. Especially it=E2=80=99=
s
interesting to hear from Rust folks as to how to make it more idiomatic
Rust.

--00000000000053554e0630e06cf6
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto">Hello, I was playing with adding Rust embedded in GRUB. I=
=E2=80=99ve pushed results to 2 repos:<div dir=3D"auto">Module goes to <a h=
ref=3D"https://github.com/phcoder/grub-rust-hello/tree/master" target=3D"_b=
lank" rel=3D"noreferrer">https://github.com/phcoder/grub-rust-hello/tree/ma=
ster</a></div><div dir=3D"auto">Changes in GRUB are found at <a href=3D"htt=
ps://github.com/phcoder/GRUB/tree/rust" target=3D"_blank" rel=3D"noreferrer=
">https://github.com/phcoder/GRUB/tree/rust</a></div><div dir=3D"auto">Note=
s on implementation:</div><div dir=3D"auto">Only i386-pc is implemented rig=
ht now but it=E2=80=99s not a technical limit, just others are not implemen=
ted yet.=C2=A0</div><div dir=3D"auto">I changed GRUB to use ET_DYN (.so) bi=
naries as modules instead of ET_REL (.o).</div><div dir=3D"auto">I disabled=
 mregparm=3D3. -Z regparm=3D3 in Rust generally works but the calls to memc=
py() still uses regparm=3D0 calling convention. Perhaps it=E2=80=99s a bug =
on Rust side, perhaps we need an adapter on our side.</div><div dir=3D"auto=
">It=E2=80=99s compiled with panic=3Dabort. Unwinding panics require rust_e=
h_personality that isn=E2=80=99t implemented yet.</div><div dir=3D"auto">sr=
c/<a href=3D"http://lib.rs" target=3D"_blank" rel=3D"noreferrer">lib.rs</a>=
 is an example of hello world and <a href=3D"http://grub_lib.rs" target=3D"=
_blank" rel=3D"noreferrer">grub_lib.rs</a> is a grub-rust adapter. Ideally =
they should be in separate crates</div><div dir=3D"auto">Every module now p=
ulls in rust runtime. Idk how to switch to a shared runtime</div><div dir=
=3D"auto">Consider it more an experiment and request for comments than a wo=
rking product. I would be interested to hear any comments. Especially it=E2=
=80=99s interesting to hear from Rust folks as to how to make it more idiom=
atic Rust.</div><div dir=3D"auto"><br></div></div>

--00000000000053554e0630e06cf6--


--===============5458316230248945557==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============5458316230248945557==--

