Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 8F753CF34AE
	for <grub-devel@archiver.kernel.org>; Thu,  3 Oct 2024 14:05:16 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1swMRv-0001Q6-Lf; Thu, 03 Oct 2024 10:04:59 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1swMRu-0001Pm-7b
 for grub-devel@gnu.org; Thu, 03 Oct 2024 10:04:58 -0400
Received: from mail-oi1-x22b.google.com ([2607:f8b0:4864:20::22b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1swMRs-0003Ut-5i
 for grub-devel@gnu.org; Thu, 03 Oct 2024 10:04:57 -0400
Received: by mail-oi1-x22b.google.com with SMTP id
 5614622812f47-3e3bda8b6fbso233386b6e.0
 for <grub-devel@gnu.org>; Thu, 03 Oct 2024 07:04:55 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1727964294; x=1728569094; darn=gnu.org;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :from:to:cc:subject:date:message-id:reply-to;
 bh=njRQrYCWlqO9rqUZsZiZE7jmQRtp9M4VvuNicu/bL4s=;
 b=Pp/qDfNZQLiPsPCqkC+Y9Lb4QnRyjq5tySZrsW96jDNx5ZBkIBsqEAJkXYfB1/5C5R
 tUAUNIdsQGwinx2M8hXyMPcKZ6VU2N8+zdFjf7SGYCIdYnQSIShK3OXUv9qO0GiTR5UF
 PGhixq5QUXO+EeGXL73zM5rPGo0Dam8HMY710lo7Ik1rcxzpzKmjbNi9CITZ59VGs9Gp
 6nj5fEv7KjSASw/lf2p3gi7XT5WmFlUI0C7IxQkoHEYyhFmIAVUWLmLuH30+EVCGTyIg
 61+4ePiMlRQ+n9H0R6ZAZqi+MKTVok2u6ZC6sRPnumDCVTyEp56Cx8qNBxDWHo9l9ExY
 AH+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1727964294; x=1728569094;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=njRQrYCWlqO9rqUZsZiZE7jmQRtp9M4VvuNicu/bL4s=;
 b=Win20fxGj/ICdBqt/8EZpJzLtqhuoUyNgemI616YqyYPOqTTf7gKVYgoJEwF9dCpGu
 Q/p/XGuAL5ljjWtVk8gIaK9WduVaXChe+1X5rBGa6JHsIyl18f6Qwxx86PYHrRI/rE17
 3K9JPFuLx308iMdc/lGGJhtk8NmZAgUlH+qez2mW+4dun1+2dFK3YZG6PXp8cBV2sLTs
 IpE2TX5naW3WyfOMe7c7rTogIG1ZJ5NtUH+bwL5Qi/GWZF55FQOoP0WPfdwpbKiPgRBb
 fszVUGIrhQhnE3xVmk29TPBP2xn7eiqMzeyGbI/t4qFmm0fqLFTfyM9q/MmBwkjh/lqV
 goRw==
X-Gm-Message-State: AOJu0YyTH3aGNv1R2r8UjJuAhodKEoDrLeFvncYUjx9U8+Qq150UMPPh
 VHKGM9CzaOvT86wX0eGdOdz40J3tTAeplxzSdJzoMRAM9cQMISzg8ahzCPgFrqfQeZfG9r/IkT5
 wFG1Kf124soZfnZmoprrvt+79UjeQ6g==
X-Google-Smtp-Source: AGHT+IH9LxXVQTByF+pffawwBWSH+MhzwE2BSOEGs4CUPEFFit3R1DjMASmilI6H3ZjlRv5VrLV3nLdvnFUhZUvoZrQ=
X-Received: by 2002:a05:6870:65a1:b0:277:a36f:fb4 with SMTP id
 586e51a60fabf-287889b20d0mr4753743fac.10.1727964294260; Thu, 03 Oct 2024
 07:04:54 -0700 (PDT)
MIME-Version: 1.0
References: <20240901033108.144171-1-adhamilt@gmail.com>
In-Reply-To: <20240901033108.144171-1-adhamilt@gmail.com>
From: Andrew Hamilton <adhamilt@gmail.com>
Date: Thu, 3 Oct 2024 09:04:42 -0500
Message-ID: <CA+04=DbUmKGMgWk+9Xp0S93dwRoA7+mBNjQi3H7iBD-w4NRo+w@mail.gmail.com>
Subject: Re: [PATCH v2 0/2] Delete Net Routes for Deleted Interfaces
To: grub-devel@gnu.org
Received-SPF: pass client-ip=2607:f8b0:4864:20::22b;
 envelope-from=adhamilt@gmail.com; helo=mail-oi1-x22b.google.com
X-Spam_score_int: -8
X-Spam_score: -0.9
X-Spam_bar: /
X-Spam_report: (-0.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 HTML_MESSAGE=0.001, NUMERIC_HTTP_ADDR=1.242, RCVD_IN_DNSWL_NONE=-0.0001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
Content-Type: multipart/mixed; boundary="===============2758078588051129283=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============2758078588051129283==
Content-Type: multipart/alternative; boundary="000000000000f1b6140623930984"

--000000000000f1b6140623930984
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Any feedback on this? I can regenerate and resend the patch if there are
any conflicts with other updates.

Thanks,
Andrew

On Sat, Aug 31, 2024 at 10:31=E2=80=AFPM Andrew Hamilton <adhamilt@gmail.co=
m> wrote:

> Correct incorrect handling of routes being maintained when an
> associated interface is deleted. Previously the route(s) for an interface
> being removed were not deleted. This resulted in displaying corrupted
> output to the console in the following sequence:
> net_add_addr
> if0 emu0 192.168.100.2
> net_ls_routes if0:local 192.168.100.0/24 if0
> net_del_addr if0
> net_ls_routes if0:local 192.168.100.0/24 ???
> ...
> net_ls_routes
> if0:local 192.168.100.0/24 ?7?
> The fields including the question marks above will contain pseudo-random
> data from the heap which may change over time. In some cases this may
> have resulted in crashes as well after a route was deleted and attempted
> to be used in actual network routing operations.
> With this update, routes mapped to a deleted interface will be deleted.
>
> In addition, a test was added for testing the network commands. This
> test will still run without the net.c change but it will fail.
> With the net.c change, this test will pass on grub-emu and be
> skipped for other platforms.
>
> Changes since v1:
>  (Ref:
> https://lists.gnu.org/archive/html/grub-devel/2024-08/msg00138.html)
> - Add net_test
> - Resubmit net.c change due to incorrect patch submission before.
>
> Andrew Hamilton (2):
>   Add a test for the grub-emu environment to test various network
>     commands such as adding addresses, updating routes, etc.
>   Correct incorrect handling of routes being maintained when an
>     associated interface is deleted. Previously the route(s) for an
>     interface being removed were not deleted. This resulted in
>     displaying corrupted output to the console in the following
>     sequence: net_add_addr if0 emu0 192.168.100.2 net_ls_routes
>     if0:local 192.168.100.0/24 if0 net_del_addr if0 net_ls_routes
>     if0:local 192.168.100.0/24 ??? ... net_ls_routes if0:local
>     192.168.100.0/24 ?7? The fields including the question marks above
>     will contain pseudo-random data from the heap which may change over
>     time. In some cases this may have resulted in crashes as well after
>     a route was deleted and attempted to be used in actual network
>     routing operations. With this update, routes mapped to a deleted
>     interface will be deleted.
>
>  Makefile.util.def   |   6 ++
>  grub-core/net/net.c |  17 ++++
>  tests/net_test.in   | 187 ++++++++++++++++++++++++++++++++++++++++++++
>  3 files changed, 210 insertions(+)
>  create mode 100644 tests/net_test.in
>
> --
> 2.39.2
>
>

--000000000000f1b6140623930984
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto">Any feedback on this? I can regenerate and resend the pat=
ch if there are any conflicts with other updates.</div><div dir=3D"auto"><b=
r></div><div dir=3D"auto">Thanks,</div><div dir=3D"auto">Andrew</div><div><=
br><div class=3D"gmail_quote"><div dir=3D"ltr" class=3D"gmail_attr">On Sat,=
 Aug 31, 2024 at 10:31=E2=80=AFPM Andrew Hamilton &lt;<a href=3D"mailto:adh=
amilt@gmail.com">adhamilt@gmail.com</a>&gt; wrote:<br></div><blockquote cla=
ss=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;pa=
dding-left:1ex">Correct incorrect handling of routes being maintained when =
an<br>
associated interface is deleted. Previously the route(s) for an interface<b=
r>
being removed were not deleted. This resulted in displaying corrupted<br>
output to the console in the following sequence:<br>
net_add_addr<br>
if0 emu0 192.168.100.2<br>
net_ls_routes if0:local <a href=3D"http://192.168.100.0/24" rel=3D"noreferr=
er" target=3D"_blank">192.168.100.0/24</a> if0<br>
net_del_addr if0<br>
net_ls_routes if0:local <a href=3D"http://192.168.100.0/24" rel=3D"noreferr=
er" target=3D"_blank">192.168.100.0/24</a> ???<br>
...<br>
net_ls_routes<br>
if0:local <a href=3D"http://192.168.100.0/24" rel=3D"noreferrer" target=3D"=
_blank">192.168.100.0/24</a> ?7?<br>
The fields including the question marks above will contain pseudo-random<br=
>
data from the heap which may change over time. In some cases this may<br>
have resulted in crashes as well after a route was deleted and attempted<br=
>
to be used in actual network routing operations.<br>
With this update, routes mapped to a deleted interface will be deleted.<br>
<br>
In addition, a test was added for testing the network commands. This<br>
test will still run without the net.c change but it will fail.<br>
With the net.c change, this test will pass on grub-emu and be<br>
skipped for other platforms.<br>
<br>
Changes since v1:<br>
=C2=A0(Ref:<br>
<a href=3D"https://lists.gnu.org/archive/html/grub-devel/2024-08/msg00138.h=
tml" rel=3D"noreferrer" target=3D"_blank">https://lists.gnu.org/archive/htm=
l/grub-devel/2024-08/msg00138.html</a>)<br>
- Add net_test<br>
- Resubmit net.c change due to incorrect patch submission before.<br>
<br>
Andrew Hamilton (2):<br>
=C2=A0 Add a test for the grub-emu environment to test various network<br>
=C2=A0 =C2=A0 commands such as adding addresses, updating routes, etc.<br>
=C2=A0 Correct incorrect handling of routes being maintained when an<br>
=C2=A0 =C2=A0 associated interface is deleted. Previously the route(s) for =
an<br>
=C2=A0 =C2=A0 interface being removed were not deleted. This resulted in<br=
>
=C2=A0 =C2=A0 displaying corrupted output to the console in the following<b=
r>
=C2=A0 =C2=A0 sequence: net_add_addr if0 emu0 192.168.100.2 net_ls_routes<b=
r>
=C2=A0 =C2=A0 if0:local <a href=3D"http://192.168.100.0/24" rel=3D"noreferr=
er" target=3D"_blank">192.168.100.0/24</a> if0 net_del_addr if0 net_ls_rout=
es<br>
=C2=A0 =C2=A0 if0:local <a href=3D"http://192.168.100.0/24" rel=3D"noreferr=
er" target=3D"_blank">192.168.100.0/24</a> ??? ... net_ls_routes if0:local<=
br>
=C2=A0 =C2=A0 <a href=3D"http://192.168.100.0/24" rel=3D"noreferrer" target=
=3D"_blank">192.168.100.0/24</a> ?7? The fields including the question mark=
s above<br>
=C2=A0 =C2=A0 will contain pseudo-random data from the heap which may chang=
e over<br>
=C2=A0 =C2=A0 time. In some cases this may have resulted in crashes as well=
 after<br>
=C2=A0 =C2=A0 a route was deleted and attempted to be used in actual networ=
k<br>
=C2=A0 =C2=A0 routing operations. With this update, routes mapped to a dele=
ted<br>
=C2=A0 =C2=A0 interface will be deleted.<br>
<br>
=C2=A0Makefile.util.def=C2=A0 =C2=A0|=C2=A0 =C2=A06 ++<br>
=C2=A0grub-core/net/net.c |=C2=A0 17 ++++<br>
=C2=A0tests/<a href=3D"http://net_test.in" rel=3D"noreferrer" target=3D"_bl=
ank">net_test.in</a>=C2=A0 =C2=A0| 187 ++++++++++++++++++++++++++++++++++++=
++++++++<br>
=C2=A03 files changed, 210 insertions(+)<br>
=C2=A0create mode 100644 tests/<a href=3D"http://net_test.in" rel=3D"norefe=
rrer" target=3D"_blank">net_test.in</a><br>
<br>
-- <br>
2.39.2<br>
<br>
</blockquote></div></div>

--000000000000f1b6140623930984--


--===============2758078588051129283==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============2758078588051129283==--

