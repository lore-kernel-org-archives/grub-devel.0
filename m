Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id BD577C27C4F
	for <grub-devel@archiver.kernel.org>; Sun, 30 Jun 2024 17:05:46 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sNxzU-0003fX-E5; Sun, 30 Jun 2024 13:05:28 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1sNxzS-0003fN-Rr
 for grub-devel@gnu.org; Sun, 30 Jun 2024 13:05:27 -0400
Received: from mail-lj1-x22c.google.com ([2a00:1450:4864:20::22c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1sNxzQ-0003Zi-FA
 for grub-devel@gnu.org; Sun, 30 Jun 2024 13:05:26 -0400
Received: by mail-lj1-x22c.google.com with SMTP id
 38308e7fff4ca-2ee4ae13aabso23114841fa.2
 for <grub-devel@gnu.org>; Sun, 30 Jun 2024 10:05:23 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1719767121; x=1720371921; darn=gnu.org;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :from:to:cc:subject:date:message-id:reply-to;
 bh=qtyGX2CPaqi5AHwgl3msWCRZvXxLIwpmX+K/D9kDrkc=;
 b=S0rbDfeVC3O3AiMqzn/38etXB4/6UrCZlV3hHq9vfDgB8PR3hBptNT90V63WXwouMY
 VEz0HIzmTZ8oFg86qe6WFeedtqFuWEeTOXpu47AXG2lHtyxhzPlOhmDqmGhPOxh2f6HK
 h+kIZ94D6MzC7uSJWXfpvKSn8iHgtDITJMj1nMLxfA1a1H0MYl4KWu74OD19QlibFbl6
 QtAuNrRW/oXNBt9zdZ1bY3SwjRzWVNHtaVugPYUJity+WIb2k3/hDrX4xlpOAilI4ud5
 6jKyD39Cijpm7uaGciMZ5lj2udScXfHPDOPkwPpHEsgdpIasGMV7fbhYgw5C/GXb7k3r
 Yjqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1719767121; x=1720371921;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=qtyGX2CPaqi5AHwgl3msWCRZvXxLIwpmX+K/D9kDrkc=;
 b=lGR3twTlkrwXzuycpxGvzo+rdH1WozAEWrYMPBsz3ccwF2WJG+zC03qv+GE1Nr/KcW
 R5fmZxDfYs+EL1jCO+8EZNeUkHJN2ZJrJSJAbdOd42xKpIyFEcEIyDCYmcWWRYfwSk9o
 arDr/HUIqprn/eRew4VmpXbxZnE73fygQ5bbAMCxBGkcEQMZ9wCLmtv/2W9xilwRWW6G
 VQtImAuk5SFP731WStFNoQ+RJl7hsJRljHyF+A3yk7/9mjXfvgBbXUtVKwbCvhHgemGS
 S1yTz8GdgznDbQCD4FsoPZChEt+QUw6+s1v6UNBp5eV9JVV9JZw28cgnMRb5hQ2443HS
 7R4w==
X-Gm-Message-State: AOJu0YxqvO01SiTrtBh92WkmRoDUct4knI/B4lKIFsO/JWE/lu95Cia/
 QF00RlFf0Ccpww/d/VvNGAWUwhLEGo2sx+bXoq0iN14mZxhutjJ0LeRV7xPxiiXB8rStBz8sttC
 F98GkJFvGqWeds0wzBGv0sviQrZnrmwFlX1M=
X-Google-Smtp-Source: AGHT+IG3RP5EGwAQ7NIV5NlIGtJQKQUqgeEfTpHU+5uFIwRDInUT6I6aiST/tgpCxbdJzWxvMrUaPCOLF5hdFl30Um8=
X-Received: by 2002:a2e:be9b:0:b0:2ec:3dd4:75f7 with SMTP id
 38308e7fff4ca-2ee5e6c9a24mr23669621fa.47.1719767120929; Sun, 30 Jun 2024
 10:05:20 -0700 (PDT)
MIME-Version: 1.0
References: <20240630162519.25173-1-GNUtoo@cyberdimension.org>
In-Reply-To: <20240630162519.25173-1-GNUtoo@cyberdimension.org>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Sun, 30 Jun 2024 20:05:10 +0300
Message-ID: <CAEaD8JMhCeiiOBeZwQECkTmU0qbj3gssJoF_1xDP819j0eh7OA@mail.gmail.com>
Subject: Re: [RFC][PATCH v1 0/4] How to add --set=VARNAME to the ls command?
To: The development of GNU GRUB <grub-devel@gnu.org>
Received-SPF: pass client-ip=2a00:1450:4864:20::22c;
 envelope-from=phcoder@gmail.com; helo=mail-lj1-x22c.google.com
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
Content-Type: multipart/mixed; boundary="===============6691070064021951888=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============6691070064021951888==
Content-Type: multipart/alternative; boundary="00000000000056ed52061c1e7c4b"

--00000000000056ed52061c1e7c4b
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Did you try:
insmod regexp
for x in (*); do
....
done
Just trying to understand the problem

Le dim. 30 juin 2024, 19:26, Denis 'GNUtoo' Carikli <
GNUtoo@cyberdimension.org> a =C3=A9crit :

> Hi,
>
> The problem we try to solve with --set=3DVARNAME in ls.
> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D
> In the GNU Boot project (a free software distribution that releases
> free software boot firmware images), we provide images with (a
> deblobbed) Coreboot and GRUB (run as a Coreboot payload). We use GRUB
> mainly to find other configuration files like syslinux.cfg (to boot on
> external medias) or grub.cfg (to boot on the (usually GNU/Linux)
> distribution installed to the hard disk / SSD).
>
> We also provide images with a SeaBIOS Coreboot payload instead, but we
> plan to make the images with GRUB become the preffered way of booting
> because in practice it works very well with the Coreboot Framebuffer,
> and with it we only lack a way to reliabily list the devices being
> present in order to be able to also find grub.cfg config files inside
> filesystems present on LVM logical volumes as well.
>
> The alternative to using GRUB as a Coreboot payload is to use SeaBIOS
> instead but that doesn't work well because when SeaBIOS loads the
> (usually GNU/Linux) distribution's GRUB, it results in a black screen
> unless the users tweak the /etc/default/grub configuration to use the
> 'console' output instead of the default gfxterm, and we also want less
> technical users to be able to easily use computers with GNU Boot. This
> issue is probably due to SeaVGABIOS that probably doesn't fully
> implement the VGA standard, so my guess is that fixing this is more
> work than adding --set=3DVARNAME to the 'ls' command.
>
> Our current GRUB configuration file is in our git repository[1] and it
> hardcodes devices like ahciX,Y and then tries to find the grub.cfg
> with (a limited) number of X,Y combination.
>
> [1]
> https://git.savannah.gnu.org/cgit/gnuboot.git/tree/resources/grub/config/=
grub.cfg
>
> Questions about the implementation
> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> The patch set that follows is far from optimal:
>
> * The 'commands/ls: add --set=3DVARNAME.' patch only implements
>   --set=3DVARNAME for 'ls' without other arguments, and it returns an
>   error otherwise. I'm not sure if it's the right solution but in
>   another hand implementing --set=3DVARNAME for all the ls command would
>   make the patch too big given how the implementation is done (more
>   on that later).
>
> * The patches adding --set=3DVARNAME 'commands/ls: add --set=3DVARNAME.'
>   changes is not very intrusive but the later patch 'commands/ls:
>   support --set for files/directories.' shows the broader issue very
>   clearly: all the prints are duplicated with some 'if (varname) {
>   ... }' construct.
>
> Since here my goal is only to add '--set=3DVARNAME' for 'ls' without
> arguments, what would be the best way to proceed?
>
> Would a patch that doesn't cover all the 'ls' arguments be acceptable?
> If not, I guess that the way to go would be to rework a bit the
> printing as with the current way, there is too much duplication of
> code and it also makes the code harder to follow which in turn makes
> maintenance of this code harder.
>
> In this case what kind of API would be acceptable? Should we introduce
> some functions that have an argument that can select where to print?
>
> If so would something similar to fprintf be ok? It could be used like
> that 'grub_xfprintf( varname ? stdout : varname, "%s\n", "Hello
> world");' and make the code more redable than with the 'commands/ls:
> support --set for files/directories.' patch.
>
> Denis 'GNUtoo' Carikli (4):
>   Add grub_env_append function.
>   Add command to append to existing environment variables.
>   commands/ls: add --set=3DVARNAME.
>   commands/ls: support --set for files/directories.
>
>  grub-core/commands/ls.c  | 249 ++++++++++++++++++++++++++++++++++-----
>  grub-core/kern/corecmd.c |  25 ++++
>  grub-core/kern/env.c     |  38 ++++++
>  include/grub/env.h       |   1 +
>  4 files changed, 282 insertions(+), 31 deletions(-)
>
> --
> 2.45.1
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--00000000000056ed52061c1e7c4b
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto">Did you try:<div dir=3D"auto">insmod regexp</div><div dir=
=3D"auto">for x in (*); do</div><div dir=3D"auto">....</div><div dir=3D"aut=
o">done</div><div dir=3D"auto">Just trying to understand the problem</div><=
/div><br><div class=3D"gmail_quote"><div dir=3D"ltr" class=3D"gmail_attr">L=
e dim. 30 juin 2024, 19:26, Denis &#39;GNUtoo&#39; Carikli &lt;<a href=3D"m=
ailto:GNUtoo@cyberdimension.org">GNUtoo@cyberdimension.org</a>&gt; a =C3=A9=
crit=C2=A0:<br></div><blockquote class=3D"gmail_quote" style=3D"margin:0 0 =
0 .8ex;border-left:1px #ccc solid;padding-left:1ex">Hi,<br>
<br>
The problem we try to solve with --set=3DVARNAME in ls.<br>
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D<br>
In the GNU Boot project (a free software distribution that releases<br>
free software boot firmware images), we provide images with (a<br>
deblobbed) Coreboot and GRUB (run as a Coreboot payload). We use GRUB<br>
mainly to find other configuration files like syslinux.cfg (to boot on<br>
external medias) or grub.cfg (to boot on the (usually GNU/Linux)<br>
distribution installed to the hard disk / SSD).<br>
<br>
We also provide images with a SeaBIOS Coreboot payload instead, but we<br>
plan to make the images with GRUB become the preffered way of booting<br>
because in practice it works very well with the Coreboot Framebuffer,<br>
and with it we only lack a way to reliabily list the devices being<br>
present in order to be able to also find grub.cfg config files inside<br>
filesystems present on LVM logical volumes as well.<br>
<br>
The alternative to using GRUB as a Coreboot payload is to use SeaBIOS<br>
instead but that doesn&#39;t work well because when SeaBIOS loads the<br>
(usually GNU/Linux) distribution&#39;s GRUB, it results in a black screen<b=
r>
unless the users tweak the /etc/default/grub configuration to use the<br>
&#39;console&#39; output instead of the default gfxterm, and we also want l=
ess<br>
technical users to be able to easily use computers with GNU Boot. This<br>
issue is probably due to SeaVGABIOS that probably doesn&#39;t fully<br>
implement the VGA standard, so my guess is that fixing this is more<br>
work than adding --set=3DVARNAME to the &#39;ls&#39; command.<br>
<br>
Our current GRUB configuration file is in our git repository[1] and it<br>
hardcodes devices like ahciX,Y and then tries to find the grub.cfg<br>
with (a limited) number of X,Y combination.<br>
<br>
[1]<a href=3D"https://git.savannah.gnu.org/cgit/gnuboot.git/tree/resources/=
grub/config/grub.cfg" rel=3D"noreferrer noreferrer" target=3D"_blank">https=
://git.savannah.gnu.org/cgit/gnuboot.git/tree/resources/grub/config/grub.cf=
g</a><br>
<br>
Questions about the implementation<br>
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D<br>
The patch set that follows is far from optimal:<br>
<br>
* The &#39;commands/ls: add --set=3DVARNAME.&#39; patch only implements<br>
=C2=A0 --set=3DVARNAME for &#39;ls&#39; without other arguments, and it ret=
urns an<br>
=C2=A0 error otherwise. I&#39;m not sure if it&#39;s the right solution but=
 in<br>
=C2=A0 another hand implementing --set=3DVARNAME for all the ls command wou=
ld<br>
=C2=A0 make the patch too big given how the implementation is done (more<br=
>
=C2=A0 on that later).<br>
<br>
* The patches adding --set=3DVARNAME &#39;commands/ls: add --set=3DVARNAME.=
&#39;<br>
=C2=A0 changes is not very intrusive but the later patch &#39;commands/ls:<=
br>
=C2=A0 support --set for files/directories.&#39; shows the broader issue ve=
ry<br>
=C2=A0 clearly: all the prints are duplicated with some &#39;if (varname) {=
<br>
=C2=A0 ... }&#39; construct.<br>
<br>
Since here my goal is only to add &#39;--set=3DVARNAME&#39; for &#39;ls&#39=
; without<br>
arguments, what would be the best way to proceed?<br>
<br>
Would a patch that doesn&#39;t cover all the &#39;ls&#39; arguments be acce=
ptable?<br>
If not, I guess that the way to go would be to rework a bit the<br>
printing as with the current way, there is too much duplication of<br>
code and it also makes the code harder to follow which in turn makes<br>
maintenance of this code harder.<br>
<br>
In this case what kind of API would be acceptable? Should we introduce<br>
some functions that have an argument that can select where to print?<br>
<br>
If so would something similar to fprintf be ok? It could be used like<br>
that &#39;grub_xfprintf( varname ? stdout : varname, &quot;%s\n&quot;, &quo=
t;Hello<br>
world&quot;);&#39; and make the code more redable than with the &#39;comman=
ds/ls:<br>
support --set for files/directories.&#39; patch.<br>
<br>
Denis &#39;GNUtoo&#39; Carikli (4):<br>
=C2=A0 Add grub_env_append function.<br>
=C2=A0 Add command to append to existing environment variables.<br>
=C2=A0 commands/ls: add --set=3DVARNAME.<br>
=C2=A0 commands/ls: support --set for files/directories.<br>
<br>
=C2=A0grub-core/commands/ls.c=C2=A0 | 249 +++++++++++++++++++++++++++++++++=
+-----<br>
=C2=A0grub-core/kern/corecmd.c |=C2=A0 25 ++++<br>
=C2=A0grub-core/kern/env.c=C2=A0 =C2=A0 =C2=A0|=C2=A0 38 ++++++<br>
=C2=A0include/grub/env.h=C2=A0 =C2=A0 =C2=A0 =C2=A0|=C2=A0 =C2=A01 +<br>
=C2=A04 files changed, 282 insertions(+), 31 deletions(-)<br>
<br>
-- <br>
2.45.1<br>
<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank" rel=3D"noreferrer">=
Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer noreferrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/g=
rub-devel</a><br>
</blockquote></div>

--00000000000056ed52061c1e7c4b--


--===============6691070064021951888==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============6691070064021951888==--

