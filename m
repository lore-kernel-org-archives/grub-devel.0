Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id EFECFC3ABB2
	for <grub-devel@archiver.kernel.org>; Wed, 28 May 2025 15:20:52 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uKIZE-0003W7-Ak; Wed, 28 May 2025 11:19:44 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1uKIZC-0003Vr-Sc
 for grub-devel@gnu.org; Wed, 28 May 2025 11:19:42 -0400
Received: from mail-lj1-x22b.google.com ([2a00:1450:4864:20::22b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1uKIZ7-0006uH-T2
 for grub-devel@gnu.org; Wed, 28 May 2025 11:19:42 -0400
Received: by mail-lj1-x22b.google.com with SMTP id
 38308e7fff4ca-32a658c4cc4so29103731fa.2
 for <grub-devel@gnu.org>; Wed, 28 May 2025 08:19:35 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1748445573; x=1749050373; darn=gnu.org;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :from:to:cc:subject:date:message-id:reply-to;
 bh=TE+7qLZQFa0Iz/nR+fyjcu7L5kq65Vk8cdEai7pvOBw=;
 b=NoU8Q0i5M7jZCNjmdMiFyMx5OWO5UO9eSjHaIttGl4lS4pTQiMhA0r1iEWKQY5kO9S
 pR7X6GEWmQpMbdD9sKynwYbNKSzX+MHHcgCw8qVspb6gkLqNMJIbcnyzzu3CzfNO9qif
 JpMzhy0xkksv4mPBLZgz0tyd6jyPXw4gXK64QFVgU/vqxlYxazIdNr4oxalYtblgpGuW
 GGDufgdT6ESmA3c6/fWxTHbV1OkEduRBn5wubCqvaYAIEzyKx5wrO5pVPgZUQHjRg6F0
 nYszddGFuT6BBR7TanUAFA5M/50Kp6qHMqHTZpWoT7Pc4CP4K/pLrVQY+LJAviaY3zy3
 jI+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1748445573; x=1749050373;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=TE+7qLZQFa0Iz/nR+fyjcu7L5kq65Vk8cdEai7pvOBw=;
 b=HUm5z/jNQVjd9qNa7dlCGQES5HRrTAKuvkh+SylLXqO/go3jhfcQSPKTJiD4g1RZ9R
 gFrNHs/5kOAVl+REMWzmf/yzxZMBNtlJtaFBDY95YFsAsUD4WDQDuXr8JJg/uWQ2m0iF
 ebF1HJ1kWVqpkcL0C6KpehmK4Yr/mqjFpysMZS0TSh7NRePUTEkKTIURYSgLQpfS6gwI
 zrplXW4+h0Wwu41IE1u1YFWOAkdaxspsrApADQZixu8vGtUB1QPrAm8ctqUBDW0X2iwF
 bB6P5AVTWp5sfeVrYtzVBP6E+sCEoRLVCMz74htkUrS2lP9olzLbop/EHA+jp/8wTEfc
 8kOQ==
X-Gm-Message-State: AOJu0YzSQnjf/neqPovG8JxhxU5tjmuVKvKIlZRpJImTPrc4Vq2MQWwt
 uBApcWpqmI4qqrN9w2d3W6/UWr+oPlmFHvndu1ZRY8QS6E1rFZVbrH9N8F655TblGVfpjiiG5Fr
 VsWADipPItqLCFJmRqdLc4f7dQ8DegeZRdA==
X-Gm-Gg: ASbGncvOkESfNVuW97OtROwXa87qiRzkkohmQOwsM5gK4oTrJZbMbYP07LU0UTdJkt2
 tQYbthTFtae46mh7XwhnB3VoxAHK2az8A1lvl1iwSfehYlsazgx5tomA026jhehT89JiSonxV6n
 ge0rXgxlusA9vb++Jb44ftmA8t8uAQUGK+lbGKMrPqvCSY
X-Google-Smtp-Source: AGHT+IHu+FNzhg5KvV5qYifLbsSBbdmQ1Hsgh02gy0utYgfEBsm8l6nLt+z8mGFun2quujn5eCXYYTLGxE2Q/nhENjQ=
X-Received: by 2002:a2e:a54a:0:b0:30a:2a8a:e4b5 with SMTP id
 38308e7fff4ca-3295bada9c2mr47341981fa.27.1748445572293; Wed, 28 May 2025
 08:19:32 -0700 (PDT)
MIME-Version: 1.0
References: <20250423214615.23d46d47@kf-m2g5>
In-Reply-To: <20250423214615.23d46d47@kf-m2g5>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Wed, 28 May 2025 18:19:20 +0300
X-Gm-Features: AX0GCFtc_-_2uV0pn4tjrjuE8W-CV40G_IocjFTY5l7MAHTWarYUBh0bpmtImpA
Message-ID: <CAEaD8JNHJa+BGGWu48BQOTE3DNR+m+N2pYStBQMhM+YR2PmftA@mail.gmail.com>
Subject: Re: [PATCH 0/1] Add Xen command line parsing
To: The development of GNU GRUB <grub-devel@gnu.org>
Received-SPF: pass client-ip=2a00:1450:4864:20::22b;
 envelope-from=phcoder@gmail.com; helo=mail-lj1-x22b.google.com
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
Content-Type: multipart/mixed; boundary="===============6139994227795287658=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============6139994227795287658==
Content-Type: multipart/alternative; boundary="0000000000003eea2b063633b530"

--0000000000003eea2b063633b530
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

I'm unsure about exporting all random parameters to env namespace. PHP went
down this road and result was bunch of bad vulnerabilities. Maybe instead
of blindly exporting it have some kind of export or query command? Or at
least add some prefix to exported vars to identify them as such?

Regards
Vladimir 'phcoder' Serbinenko

Le jeu. 24 avr. 2025, 05:47, Aaron Rainbolt <arraybolt3@gmail.com> a =C3=A9=
crit :

> The purpose of this patch is to allow the Xen hypervisor to pass extra
> data to GRUB in the form of a kernel command line, allowing the host to
> customize the boot process of the guest. The command line from Xen is
> parsed, and any variables within that start with the string
> `xen_grub_env_` are exposed as environment variables. The grub.cfg
> script can then use those environment variables as it sees fit.
>
> The main reason for doing this is to allow implementing boot modes in
> Qubes OS while also using in-VM kernels. For more context on Qubes boot
> modes, see [1]. In order for this to work with in-VM kernels, it is
> necessary for dom0 to pass kernel parameters to the guest without
> modifying the guest's grub.cfg manually. This patch allows this to be
> done, by allowing dom0 to pass kernel parameters to GRUB, which then
> provides them to grub.cfg as an environment variable. The grub.cfg
> script within the VM can then append those variables to the kernel
> command line.
>
> This is a significantly more robust version of the Xen command line
> parsing draft sent previously [2]. The patch has been tested with both
> PV and PVH virtual machines, using an otherwise unpatched GRUB source
> tree, building the patch on top of the tip of git master at the time
> of this writing (commit 4abac0a). My testing environment is a fully
> updated Arch Linux system with Xen built from the stable-4.20 branch.
>
> Some changes from the initial draft sent previously:
>
> * Only parameters starting with `xen_grub_env_` are exposed as
>   environment variables. This solves two of the previous patch's issues
>   - dom0 can no longer clobber arbitrary variables within grub.cfg (as
>   it cannot define variables with names that don't start with
>   `xen_grub_env`), and API breakage won't occur if in the future more
>   features are added to GRUB that use the Xen-provided kernel command
>   line.
> * Testing has been done as described above.
>
> [1] https://github.com/QubesOS/qubes-linux-pvgrub2/pull/16
> [2] https://lists.gnu.org/archive/html/grub-devel/2025-04/msg00050.html
>
> Aaron Rainbolt (1):
>   Add Xen command line parsing
>
>  grub-core/Makefile.core.def   |   2 +
>  grub-core/kern/i386/xen/pvh.c |  16 ++
>  grub-core/kern/main.c         |  12 ++
>  grub-core/kern/xen/cmdline.c  | 270 ++++++++++++++++++++++++++++++++++
>  include/grub/xen.h            |   2 +
>  5 files changed, 302 insertions(+)
>  create mode 100644 grub-core/kern/xen/cmdline.c
>
> --
> 2.49.0
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--0000000000003eea2b063633b530
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto"><div>I&#39;m unsure about exporting all random parameters=
 to env namespace. PHP went down this road and result was bunch of bad vuln=
erabilities. Maybe instead of blindly exporting it have some kind of export=
 or query command? Or at least add some prefix to exported vars to identify=
 them as such?</div><div><br></div><div data-smartmail=3D"gmail_signature">=
Regards<br>Vladimir &#39;phcoder&#39; Serbinenko<br></div></div><br><div cl=
ass=3D"gmail_quote gmail_quote_container"><div dir=3D"ltr" class=3D"gmail_a=
ttr">Le jeu. 24 avr. 2025, 05:47, Aaron Rainbolt &lt;<a href=3D"mailto:arra=
ybolt3@gmail.com">arraybolt3@gmail.com</a>&gt; a =C3=A9crit=C2=A0:<br></div=
><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1=
px #ccc solid;padding-left:1ex">The purpose of this patch is to allow the X=
en hypervisor to pass extra<br>
data to GRUB in the form of a kernel command line, allowing the host to<br>
customize the boot process of the guest. The command line from Xen is<br>
parsed, and any variables within that start with the string<br>
`xen_grub_env_` are exposed as environment variables. The grub.cfg<br>
script can then use those environment variables as it sees fit.<br>
<br>
The main reason for doing this is to allow implementing boot modes in<br>
Qubes OS while also using in-VM kernels. For more context on Qubes boot<br>
modes, see [1]. In order for this to work with in-VM kernels, it is<br>
necessary for dom0 to pass kernel parameters to the guest without<br>
modifying the guest&#39;s grub.cfg manually. This patch allows this to be<b=
r>
done, by allowing dom0 to pass kernel parameters to GRUB, which then<br>
provides them to grub.cfg as an environment variable. The grub.cfg<br>
script within the VM can then append those variables to the kernel<br>
command line.<br>
<br>
This is a significantly more robust version of the Xen command line<br>
parsing draft sent previously [2]. The patch has been tested with both<br>
PV and PVH virtual machines, using an otherwise unpatched GRUB source<br>
tree, building the patch on top of the tip of git master at the time<br>
of this writing (commit 4abac0a). My testing environment is a fully<br>
updated Arch Linux system with Xen built from the stable-4.20 branch.<br>
<br>
Some changes from the initial draft sent previously:<br>
<br>
* Only parameters starting with `xen_grub_env_` are exposed as<br>
=C2=A0 environment variables. This solves two of the previous patch&#39;s i=
ssues<br>
=C2=A0 - dom0 can no longer clobber arbitrary variables within grub.cfg (as=
<br>
=C2=A0 it cannot define variables with names that don&#39;t start with<br>
=C2=A0 `xen_grub_env`), and API breakage won&#39;t occur if in the future m=
ore<br>
=C2=A0 features are added to GRUB that use the Xen-provided kernel command<=
br>
=C2=A0 line.<br>
* Testing has been done as described above.<br>
<br>
[1] <a href=3D"https://github.com/QubesOS/qubes-linux-pvgrub2/pull/16" rel=
=3D"noreferrer noreferrer" target=3D"_blank">https://github.com/QubesOS/qub=
es-linux-pvgrub2/pull/16</a><br>
[2] <a href=3D"https://lists.gnu.org/archive/html/grub-devel/2025-04/msg000=
50.html" rel=3D"noreferrer noreferrer" target=3D"_blank">https://lists.gnu.=
org/archive/html/grub-devel/2025-04/msg00050.html</a><br>
<br>
Aaron Rainbolt (1):<br>
=C2=A0 Add Xen command line parsing<br>
<br>
=C2=A0grub-core/Makefile.core.def=C2=A0 =C2=A0|=C2=A0 =C2=A02 +<br>
=C2=A0grub-core/kern/i386/xen/pvh.c |=C2=A0 16 ++<br>
=C2=A0grub-core/kern/main.c=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0|=C2=A0 12 ++<=
br>
=C2=A0grub-core/kern/xen/cmdline.c=C2=A0 | 270 ++++++++++++++++++++++++++++=
++++++<br>
=C2=A0include/grub/xen.h=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 |=C2=A0 =
=C2=A02 +<br>
=C2=A05 files changed, 302 insertions(+)<br>
=C2=A0create mode 100644 grub-core/kern/xen/cmdline.c<br>
<br>
-- <br>
2.49.0<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank" rel=3D"noreferrer">=
Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer noreferrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/g=
rub-devel</a><br>
</blockquote></div>

--0000000000003eea2b063633b530--


--===============6139994227795287658==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============6139994227795287658==--

