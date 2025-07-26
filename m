Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 353DDC87FCA
	for <grub-devel@archiver.kernel.org>; Sat, 26 Jul 2025 13:02:30 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1ufeX6-0007tE-JD; Sat, 26 Jul 2025 09:01:48 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1ufeUB-0005dc-6e
 for grub-devel@gnu.org; Sat, 26 Jul 2025 08:58:47 -0400
Received: from mail-ej1-x635.google.com ([2a00:1450:4864:20::635])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1ufeU9-0006CT-Bj
 for grub-devel@gnu.org; Sat, 26 Jul 2025 08:58:46 -0400
Received: by mail-ej1-x635.google.com with SMTP id
 a640c23a62f3a-ae6fa02d8feso446856966b.0
 for <grub-devel@gnu.org>; Sat, 26 Jul 2025 05:58:44 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1753534723; x=1754139523; darn=gnu.org;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:from:to:cc:subject:date:message-id:reply-to;
 bh=ObEWxODKbZu5eooJQ1RlJTxCGHK9R+5SJ/op7aLolj0=;
 b=QJrPk5ovPOCwWLQIlUiI4bBt4181kXLhZGYgjgRe/xW5BtTSQX9vsP3DIrqj5tPvp0
 AmA8u1e06SHXmT33zc2bhT1f0qDcrRVvv0UeTlVz3uZvdNngHc9HeQNE+Ykl+pI+VP+s
 2gGgJvB+hKWPL+2lSNoc/T48GM+Yy564BVt3LyDAEc8TrOOlCXnP0Fywf/roagZYemWz
 bzgf14m+Wp6sQ6Flmyo+k2EESI/B6ixHnrjRd0lUP7GmnTytdu+NyQz+L8/kJ5qbyZJm
 CAvwzG4Ac2oUoJTt9Vl+uGxzSYrFGlsbwd74uy5PZkOfNgaNoMiGoTRgSp0Olwlpcm5l
 TpOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1753534723; x=1754139523;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=ObEWxODKbZu5eooJQ1RlJTxCGHK9R+5SJ/op7aLolj0=;
 b=qxgsJTDODPTl4H/W6jyB6dN6ubvAcvFC0TC2AK5zR1OoMnt7ih9A4+q0HdS8QK66P5
 AS3TTR4OQ6ZMarHRaEcSZoL4WnU+A9URjCc2L0JF4jjklSUziqobicb1F72ltlFR9cOj
 +FhFd2Q/WhkhUJMnkIL86rDRwvxFqflVkMcQNJUjoNoyZQyFPMcmVarh2SkvgjpvdtWR
 Oer9+yXFtdatWIrbqWZ6LUl7ThHKM2SRyIdaDN6E3q1EHagmra/JzDb88C0i/yrmLijn
 dsRZpA4djl4Myb7M/+8Fu6WPjuRd1p0DLxibRroHWt2kWDDehuJ7k8+kZV7f4DhVKeSJ
 L6Gg==
X-Gm-Message-State: AOJu0YxzDxclSLwfHLtZcjFo3Yn5ymyDC0vNUU3n0hqjjSYhM8PKbunZ
 bq/YPojtxtpOzEg4ChbvzKl+0Yf/R6EjAeozldVJq44mhcp07f/gL3AuxkM9DX/LIrSCNZ+nrpF
 QLzG6uvd/timL3wsH7JH9ys9NNXvw0x3SwA==
X-Gm-Gg: ASbGncsCaU2xvcnBKx6IiOCN6adRoG/Evbd2AJaaAJSUfCPLzmD7Q/1Ae2P86YIbmP4
 bhcfqLpWl/09D57P9KAC3BRu/zCn6ec0hXKtU4+66qgzu81FCwnrgw8JfYF1TxcwiW/wgmfLoy8
 zP03ZHmv4gMLaWg7YLb9YV8C1eFUUH7iS0s4mLjEdjbC98AMZFdXKgf2b2hV4+MQhr3WPZpsSuK
 e6nyiI=
X-Google-Smtp-Source: AGHT+IHD0YlLlpQCh3TWWstN8FZ5iK4KCY8iHdyE9pDzD5EOtWpjdEET95FeLNYZhq62WDevvOPMvcINGoumh5zaV+Q=
X-Received: by 2002:a17:906:ef0c:b0:ae6:f087:953 with SMTP id
 a640c23a62f3a-af61c2b411dmr683962566b.12.1753534722261; Sat, 26 Jul 2025
 05:58:42 -0700 (PDT)
MIME-Version: 1.0
References: <20250601155222.21934-1-adhamilt@gmail.com>
In-Reply-To: <20250601155222.21934-1-adhamilt@gmail.com>
From: Andrew Hamilton <adhamilt@gmail.com>
Date: Sat, 26 Jul 2025 07:58:31 -0500
X-Gm-Features: Ac12FXymjAaec_p09Q4-TRJjhr1qF0iCTcq8mCAM08S-E0KBOMjzDJousBu0XgA
Message-ID: <CA+04=DYQa7BK9HUcrAc6__NO_M3+G4PsHvionex93EmETVpnqw@mail.gmail.com>
Subject: Re: [PATCH 0/1] One More NTFS Fuzzing Fix
To: grub-devel@gnu.org
Cc: daniel.kiper@oracle.com
Received-SPF: pass client-ip=2a00:1450:4864:20::635;
 envelope-from=adhamilt@gmail.com; helo=mail-ej1-x635.google.com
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
Content-Type: multipart/mixed; boundary="===============8825294528496240667=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============8825294528496240667==
Content-Type: multipart/alternative; boundary="00000000000038c4f9063ad49e94"

--00000000000038c4f9063ad49e94
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hello,

Just re-raising this for consideration.

Thank you,
Andrew

On Sun, Jun 1, 2025 at 10:52=E2=80=AFAM Andrew Hamilton <adhamilt@gmail.com=
> wrote:

> I took one last pass at my attempts at ad-hoc fuzzing of NTFS
> with the goal of improving coverage and letting the fuzzer run
> for a while. After rebuilding afl++ to allow larger file inputs
> that are more representative of real NTFS file systems, it was
> uncovered that my last fix to address NTFS test regressions
> left a possible access violation in find_attr.
>
> This fixes the last remaining fuzzing issue uncovered.
>
> Confirmed that NTFS test cases still pass.
>
> Andrew Hamilton (1):
>   fs/ntfs.c: Correct possible access violation on next_attribute
>
>  grub-core/fs/ntfs.c | 7 ++++++-
>  1 file changed, 6 insertions(+), 1 deletion(-)
>
> --
> 2.39.5
>
>

--00000000000038c4f9063ad49e94
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">Hello,<div><br></div><div>Just re-raising this for conside=
ration.</div><div><br></div><div>Thank you,</div><div>Andrew</div></div><br=
><div class=3D"gmail_quote gmail_quote_container"><div dir=3D"ltr" class=3D=
"gmail_attr">On Sun, Jun 1, 2025 at 10:52=E2=80=AFAM Andrew Hamilton &lt;<a=
 href=3D"mailto:adhamilt@gmail.com">adhamilt@gmail.com</a>&gt; wrote:<br></=
div><blockquote class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;bor=
der-left:1px solid rgb(204,204,204);padding-left:1ex">I took one last pass =
at my attempts at ad-hoc fuzzing of NTFS<br>
with the goal of improving coverage and letting the fuzzer run<br>
for a while. After rebuilding afl++ to allow larger file inputs<br>
that are more representative of real NTFS file systems, it was<br>
uncovered that my last fix to address NTFS test regressions<br>
left a possible access violation in find_attr.<br>
<br>
This fixes the last remaining fuzzing issue uncovered.<br>
<br>
Confirmed that NTFS test cases still pass.<br>
<br>
Andrew Hamilton (1):<br>
=C2=A0 fs/ntfs.c: Correct possible access violation on next_attribute<br>
<br>
=C2=A0grub-core/fs/ntfs.c | 7 ++++++-<br>
=C2=A01 file changed, 6 insertions(+), 1 deletion(-)<br>
<br>
-- <br>
2.39.5<br>
<br>
</blockquote></div>

--00000000000038c4f9063ad49e94--


--===============8825294528496240667==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============8825294528496240667==--

