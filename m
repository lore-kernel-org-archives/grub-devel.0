Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 4A492CAC5B0
	for <grub-devel@archiver.kernel.org>; Sat, 27 Sep 2025 14:29:04 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1v2Vu3-0006QS-0M; Sat, 27 Sep 2025 10:28:01 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1v2Vtz-0006Oa-Am
 for grub-devel@gnu.org; Sat, 27 Sep 2025 10:27:55 -0400
Received: from mail-ej1-x629.google.com ([2a00:1450:4864:20::629])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1v2Vtq-0000QA-JN
 for grub-devel@gnu.org; Sat, 27 Sep 2025 10:27:55 -0400
Received: by mail-ej1-x629.google.com with SMTP id
 a640c23a62f3a-b2e66a300cbso612149466b.3
 for <grub-devel@gnu.org>; Sat, 27 Sep 2025 07:27:45 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1758983261; x=1759588061; darn=gnu.org;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:from:to:cc:subject:date:message-id:reply-to;
 bh=vGRMzESl3GSyfETUpXT8l3fND/WxvwC4DNvvv+15FdY=;
 b=ZyHAm4lLCptG8UTrHQyTp7z4KD5dlDrLyuQJN1Ng7Gv40vz0RwJIFc1IWn3Ub22baf
 +760XTNlmzo6GTMeoE+YrvD4z5IuKATP+FSb6zUD9/kuuU3ZZxPjn5r93VpNudOglo1Q
 Dv+jT3gZ/fZ0ByC7xjviZoRKr19q6MwM2GH3PyBP/VPcpcxvKceRYhyjwCcNFu8PsOvK
 AY8hxs0qSdF7HBq/wXAfxnJwdie8GUwRfysRgg4lhKzx1b0VFdTA7sqEFavXEQl5W+7v
 GhB2ULN1iONo/8Abd8GK0OfwJA0rf7iw3XEnaEegLtOEkazyU+69Cm1CxKRILvI95byH
 qpPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1758983261; x=1759588061;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=vGRMzESl3GSyfETUpXT8l3fND/WxvwC4DNvvv+15FdY=;
 b=hEcqxcsHNG5te1IycUGDq9v17qWK/iM3xCi19lKF5Dvsnq8MwVX7LcINY/5vZ7wCBh
 9WYIrVdgpyE82Qe0bePAtOI1ehGIKc7Azuln6YBiQ+PbQkm3G2DBQ8MI9SySReJKIiOT
 hJnaf2Jziz9oaLWY3GI6ECnMxgzv/RzRplAux3jvu5riLwjoaiR0R6z0oTY19RtzanSm
 GhjZe5JfZZqP2xUY9rlO+cx/uPjTIRuHgBApnja7XdgyKo27AqEEnnMyLQP34e/l5ngq
 p4PTvRy3vuX9eaWNadXOTJqSUBcBCV3poasgV6atS6MRPQXieJMXxDh7auI1OMKiWqaI
 YDUg==
X-Gm-Message-State: AOJu0YxEVmNg/XxuWcPRdRlIZSVZa7PkqdcopwdBF43uTcXjpeSCm2om
 0jKFrnksr1IMRq2wXdfoMFRtRUEfUtnNBfl4NYyoCMdpCfiHyRcqYjF9LhtvDEAmBquXOknIykT
 wP0bbeZuAn+Blyw9AxbvbO49rU3OXGY+Rn5pEuFY=
X-Gm-Gg: ASbGnct+Mghk7GvXL859xWwbzsQIsGmNmyT9BIV0UxPuR3atSV0I31PDkv2PEP/ZNgu
 nBDBtHwK7KlzjEV/66tHxlBGB00Rv6paOv8glDG7uwwAP50sIyeYQ5HsxJ5R4JK3rwZi1XOAIU0
 2OaZavS9dHCFkoibK3gQYtaR5HIDe2wIcod1ThuqJ5BL2Q/7NkvoAShfCK+8Bit1CR9+akR7rZF
 P1PcfpmiemLPggTVok04xMD/7f6Xo/LZyPg
X-Google-Smtp-Source: AGHT+IFzjIgskQDGn2n6GqGDS3BbLQAc1pF4wFIAgO7jjxvR7dZi7lX3Ie2AA4X2V4QAfhmIXsabTkh0a4gIfJgIeUY=
X-Received: by 2002:a17:907:c26:b0:b04:83af:b4ba with SMTP id
 a640c23a62f3a-b34be1065cdmr1096616966b.52.1758983260969; Sat, 27 Sep 2025
 07:27:40 -0700 (PDT)
MIME-Version: 1.0
References: <199836120a6.b1d3450915249.7581598761505860708@zohomail.com>
In-Reply-To: <199836120a6.b1d3450915249.7581598761505860708@zohomail.com>
From: Andrew Hamilton <adhamilt@gmail.com>
Date: Sat, 27 Sep 2025 09:27:29 -0500
X-Gm-Features: AS18NWBKGqCArqwwHL4IeFWVETCAYkiF7GP4TGmyjTvs3OSM5ASXln-_v83pS5k
Message-ID: <CA+04=DanA8CLdcOLduyswY3G1BfGuJAbQtkTdOnotq6AueQwww@mail.gmail.com>
Subject: Re: Bug: "insmod all_video" should be equivalent to "insmod efi_gop"
 on UEFI
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: bug-grub <bug-grub@gnu.org>, debian-kernel <debian-kernel@lists.debian.org>,
 Askar Safin <safinaskar@zohomail.com>, Ben Hutchings <benh@debian.org>,
 bluca <bluca@debian.org>, Cyril Brulebois <kibi@debian.org>
Received-SPF: pass client-ip=2a00:1450:4864:20::629;
 envelope-from=adhamilt@gmail.com; helo=mail-ej1-x629.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 HTML_MESSAGE=0.001, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=unavailable autolearn_force=no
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
Content-Type: multipart/mixed; boundary="===============7594583855765261182=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============7594583855765261182==
Content-Type: multipart/alternative; boundary="0000000000006fa1b3063fc93421"

--0000000000006fa1b3063fc93421
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hello,



On Fri, Sep 26, 2025 at 12:33=E2=80=AFAM Askar Safin via Grub-devel <
grub-devel@gnu.org> wrote:
>
> Hi, GRUB people.
>
> (debian-kernel is in "To" for reasons explained below.)
>
> Currently GRUB has a bug: on UEFI "insmod all_video" seems to enable
wrong video driver and/or
> multiple video drivers at once instead of enabling "efi_gop" and nothing
else.
>
> This causes video artifacts when we run GRUB inside of Qemu and chainload
EFI shell.
> EFI shell becomes unusable.
>
> Also this sometimes affects Linux kernel: makes it unusable in early boot
stages (more details below).
>
> This problem is urgent for reasons explained below.
>
> See full bug report, including full reproduction steps, here:
https://gitlab.com/qemu-project/qemu/-/issues/2562 .
> In this report Qemu people gave detailed answers why this bug happens.

Thank you for the detailed reproduction steps / script in the Qemu report,
that was very helpful to understand and recreate it.


>
> Qemu people rejected my report. They said the problem is in GRUB and/or
its configuration.
>
> I reported this to GRUB: https://savannah.gnu.org/bugs/index.php?66200 ,
> but I got no answer for a year.
> Does anybody read bug tracker at all?

I personally do check it and try to fix all the ones I have the time to and
that align to the project priorities, in my personal time.. I think some of
the people on the mailing list have been swamped with other priorities for
the project.


>
> So, I kindly ask GRUB people to make "insmod all_video" equivalent
> to "insmod efi_gop" in UEFI mode. I. e. in UEFI mode no drivers should be
> enabled except for efi_gop. (The same applies to use case, when we
> build GRUB image using "grub-mkimage ... all_video".)
>
> It is possible to workaround at configuration side, i. e. not to invoke
> "insmod all_video" in grub.cfg in UEFI mode and not to pass "all_video"
> to "grub-mkimage -O x86_64-efi ...".
>
> I tested that this workaround indeed works.
>
> But I still believe that this problem should be fixed at core GRUB side,
i. e.
> I think that calling "insmod all_video" should not cause problems on its
own.
>
> It seems that "insmod all_video" enables "video_bochs", which causes the
problem.
> (I tested that "insmod video_bochs; insmod efi_gop" is buggy and just
"insmod efi_gop"
> works. Bochs is output used by Qemu by default.)
>
> So I ask GRUB devs: do you agree that this should be fixed in GRUB itself=
?

I wonder, is there any valid use case for the bochs driver to be built in
efi configuration? I assume efi must provide that gop interface?

 That seems like a possibly simple fix=E2=80=A6 to remove bochs for efi so =
it isn=E2=80=99t
loaded by all video.

>
> If not, then I will submit instead PR to Debian to fix the bug at
configuration side.
> (Debian is distro I use.)
>
> Also: if I run current Debian sid inside of Qemu, then this bug affects
not only EFI shell,
> but also Linux kernel. When GRUB transitions to Linux, image is damaged
at first
> (i. e. Linux is unusable), but then image becomes normal when Linux
switches to
> native driver. This problem can be fixed by replacing "all_video" with
"efi_gop", too.
>
> Now let me explain why this is urgent. Debian tries to enable
CONFIG_DRM_SIMPLEDRM=3Dy
> for its kernels:
https://salsa.debian.org/kernel-team/linux/-/merge_requests/1453 .
> Unfortunately, Ben Hutchings (CC'd) says that Linux output is broken:
>
https://salsa.debian.org/kernel-team/linux/-/merge_requests/1453#note_60533=
4
.
> Assuming that he sees this in Qemu (in UEFI mode), this seems to be
exactly that bug I'm speaking about.
>
> So, this problem prevents Debian from enabling CONFIG_DRM_SIMPLEDRM=3Dy
> (it is already enabled by Fedora).
>
> Finally, here is patch: https://paste.debian.net/1398161/ ,
> which fixes this bug at configuration side for Debian's GRUB.
> It is not designed to be applied right now, I send it just to
> allow Debian people to proceed right now without waiting
> for GRUB people first.
>
> --
> Askar Safin
> https://types.pl/@safinaskar
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel

Please let me know your thoughts.

Thanks,
Andrew

--0000000000006fa1b3063fc93421
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div>Hello,</div><div><br>
<br>
<br>
On Fri, Sep 26, 2025 at 12:33=E2=80=AFAM Askar Safin via Grub-devel &lt;<a =
href=3D"mailto:grub-devel@gnu.org" target=3D"_blank">grub-devel@gnu.org</a>=
&gt; wrote:<br>
&gt;<br>
&gt; Hi, GRUB people.<br>
&gt;<br>
&gt; (debian-kernel is in &quot;To&quot; for reasons explained below.)<br>
&gt;<br>
&gt; Currently GRUB has a bug: on UEFI &quot;insmod all_video&quot; seems t=
o enable wrong video driver and/or<br>
&gt; multiple video drivers at once instead of enabling &quot;efi_gop&quot;=
 and nothing else.<br>
&gt;<br>
&gt; This causes video artifacts when we run GRUB inside of Qemu and chainl=
oad EFI shell.<br>
&gt; EFI shell becomes unusable.<br>
&gt;<br>
&gt; Also this sometimes affects Linux kernel: makes it unusable in early b=
oot stages (more details below).<br>
&gt;<br>
&gt; This problem is urgent for reasons explained below.<br>
&gt;<br>
&gt; See full bug report, including full reproduction steps, here: <a href=
=3D"https://gitlab.com/qemu-project/qemu/-/issues/2562" rel=3D"noreferrer" =
target=3D"_blank">https://gitlab.com/qemu-project/qemu/-/issues/2562</a> .<=
br>
&gt; In this report Qemu people gave detailed answers why this bug happens.=
<br>
<br></div><div>
Thank you for the detailed reproduction steps / script in the Qemu report, =
that was very helpful to understand and recreate it.</div><div><br>
<br>
&gt;<br>
&gt; Qemu people rejected my report. They said the problem is in GRUB and/o=
r its configuration.<br>
&gt;<br>
&gt; I reported this to GRUB: <a href=3D"https://savannah.gnu.org/bugs/inde=
x.php?66200" rel=3D"noreferrer" target=3D"_blank">https://savannah.gnu.org/=
bugs/index.php?66200</a> ,<br>
&gt; but I got no answer for a year.<br>
&gt; Does anybody read bug tracker at all?<br>
<br></div><div dir=3D"auto">
I personally do check it and try to fix all the ones I have the time to and=
 that align to the project priorities, in my personal time.. I think some o=
f the people on the mailing list have been swamped with other priorities fo=
r the project.</div><div dir=3D"auto"><br>
<br>
&gt;<br>
&gt; So, I kindly ask GRUB people to make &quot;insmod all_video&quot; equi=
valent<br>
&gt; to &quot;insmod efi_gop&quot; in UEFI mode. I. e. in UEFI mode no driv=
ers should be<br>
&gt; enabled except for efi_gop. (The same applies to use case, when we<br>
&gt; build GRUB image using &quot;grub-mkimage ... all_video&quot;.)<br>
&gt;<br>
&gt; It is possible to workaround at configuration side, i. e. not to invok=
e<br>
&gt; &quot;insmod all_video&quot; in grub.cfg in UEFI mode and not to pass =
&quot;all_video&quot;<br>
&gt; to &quot;grub-mkimage -O x86_64-efi ...&quot;.<br>
&gt;<br>
&gt; I tested that this workaround indeed works.<br>
&gt;<br>
&gt; But I still believe that this problem should be fixed at core GRUB sid=
e, i. e.<br>
&gt; I think that calling &quot;insmod all_video&quot; should not cause pro=
blems on its own.<br>
&gt;<br>
&gt; It seems that &quot;insmod all_video&quot; enables &quot;video_bochs&q=
uot;, which causes the problem.<br>
&gt; (I tested that &quot;insmod video_bochs; insmod efi_gop&quot; is buggy=
 and just &quot;insmod efi_gop&quot;<br>
&gt; works. Bochs is output used by Qemu by default.)<br>
&gt;<br>
&gt; So I ask GRUB devs: do you agree that this should be fixed in GRUB its=
elf?<br></div><div dir=3D"auto"><br></div><div dir=3D"auto">I wonder, is th=
ere any valid use case for the bochs driver to be built in efi configuratio=
n? I assume efi must provide that gop interface?</div><div dir=3D"auto"><br=
></div><div dir=3D"auto">=C2=A0That seems like a possibly simple fix=E2=80=
=A6 to remove bochs for efi so it isn=E2=80=99t loaded by all video.<br></d=
iv><div>
<br>
&gt;<br>
&gt; If not, then I will submit instead PR to Debian to fix the bug at conf=
iguration side.<br>
&gt; (Debian is distro I use.)<br>
&gt;<br>
&gt; Also: if I run current Debian sid inside of Qemu, then this bug affect=
s not only EFI shell,<br>
&gt; but also Linux kernel. When GRUB transitions to Linux, image is damage=
d at first<br>
&gt; (i. e. Linux is unusable), but then image becomes normal when Linux sw=
itches to<br>
&gt; native driver. This problem can be fixed by replacing &quot;all_video&=
quot; with &quot;efi_gop&quot;, too.<br>
&gt;<br>
&gt; Now let me explain why this is urgent. Debian tries to enable CONFIG_D=
RM_SIMPLEDRM=3Dy<br>
&gt; for its kernels: <a href=3D"https://salsa.debian.org/kernel-team/linux=
/-/merge_requests/1453" rel=3D"noreferrer" target=3D"_blank">https://salsa.=
debian.org/kernel-team/linux/-/merge_requests/1453</a> .<br>
&gt; Unfortunately, Ben Hutchings (CC&#39;d) says that Linux output is brok=
en:<br>
&gt; <a href=3D"https://salsa.debian.org/kernel-team/linux/-/merge_requests=
/1453#note_605334" rel=3D"noreferrer" target=3D"_blank">https://salsa.debia=
n.org/kernel-team/linux/-/merge_requests/1453#note_605334</a> .<br>
&gt; Assuming that he sees this in Qemu (in UEFI mode), this seems to be ex=
actly that bug I&#39;m speaking about.<br>
&gt;<br>
&gt; So, this problem prevents Debian from enabling CONFIG_DRM_SIMPLEDRM=3D=
y<br>
&gt; (it is already enabled by Fedora).<br>
&gt;<br>
&gt; Finally, here is patch: <a href=3D"https://paste.debian.net/1398161/" =
rel=3D"noreferrer" target=3D"_blank">https://paste.debian.net/1398161/</a> =
,<br>
&gt; which fixes this bug at configuration side for Debian&#39;s GRUB.<br>
&gt; It is not designed to be applied right now, I send it just to<br>
&gt; allow Debian people to proceed right now without waiting<br>
&gt; for GRUB people first.<br>
&gt;<br>
&gt; --<br>
&gt; Askar Safin<br>
&gt; <a href=3D"https://types.pl/@safinaskar" rel=3D"noreferrer" target=3D"=
_blank">https://types.pl/@safinaskar</a><br>
&gt;<br>
&gt;<br>
&gt; _______________________________________________<br>
&gt; Grub-devel mailing list<br>
&gt; <a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-devel@gnu=
.org</a><br>
&gt; <a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"n=
oreferrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/grub-de=
vel</a><br>
</div><div dir=3D"auto"><br></div><div dir=3D"auto">Please let me know your=
 thoughts.</div><div dir=3D"auto"><br></div><div dir=3D"auto">Thanks,</div>=
<div dir=3D"auto">Andrew</div>

--0000000000006fa1b3063fc93421--


--===============7594583855765261182==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============7594583855765261182==--

