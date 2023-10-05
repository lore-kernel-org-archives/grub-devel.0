Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id D0CE7E71D4F
	for <grub-devel@archiver.kernel.org>; Thu,  5 Oct 2023 16:27:21 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qoRBo-0006qB-I3; Thu, 05 Oct 2023 12:27:04 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1qoRBn-0006pe-2Y
 for grub-devel@gnu.org; Thu, 05 Oct 2023 12:27:03 -0400
Received: from mail-pj1-x1030.google.com ([2607:f8b0:4864:20::1030])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1qoRBi-0006lU-67
 for grub-devel@gnu.org; Thu, 05 Oct 2023 12:27:02 -0400
Received: by mail-pj1-x1030.google.com with SMTP id
 98e67ed59e1d1-277336b8717so822914a91.2
 for <grub-devel@gnu.org>; Thu, 05 Oct 2023 09:26:57 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1696523216; x=1697128016; darn=gnu.org;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:from:to:cc:subject:date:message-id:reply-to;
 bh=SoFhdvU6PNYsNnbD6KxKageO2Jr4UHjf0yE1Wcc/iNo=;
 b=Rjl7oGdjwvwNmIYQV7jnf1uP0VuOjVqvTo2nU9vNVKtBBK4HbAB8J60Y/BVIKoP6hH
 orVK5XR/zupDFiJ7K9S+/EFZ07/pC12KgDyrfPHK8B/I187achaxVtIpFxC00RV9fBOZ
 U/miQRX+Q1w5KfIoh8lRsxP9oGq13l+0V78CZJ6tOT3bZsSSTQDNkqo50Zunrz4lsGja
 bm2ivRa+UZjvg1W6D60sbsfmHjgcFeRG8cMdEXlXnNGJlV6IvsFx0O7xEYmXj1WlBiXy
 1Q/534S+v5v+Hzqqi7mkgJ1E7zqM9AGMmnF9aYNb9p2Th481Pct+bCoGFCHUfYwDwRUB
 hOEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1696523216; x=1697128016;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=SoFhdvU6PNYsNnbD6KxKageO2Jr4UHjf0yE1Wcc/iNo=;
 b=eKrUibk6+d785BSIPbFjbYKj+e0+aDNFd8xNyK+L07j+LP7Bal17EI/tes/n1pyEfD
 9RKItNpcMipM/Ig9azTctZhmxHYVXtGz00OT38/h7W+Eud7VcuFCTDkBrTv3ISnYSGUZ
 TpcZOqXGHEtu7x3NqR7EPzjGs8UrIGGiIzQedKt1DWCU6KekWvKqO/HsyT2dvCzdB1sy
 dVQaSlW37ajmNlAwEGmj22IThjdqYj7JMlH48l+BFp1wmFQo4RNGfyCfYZF0CVXcOtJy
 tz6dq3RU++NLJcIGajkXrCuBNuDY+YdD5R+iArMHs6EdslBeJYacd0+OZ6LD2mQ9npeZ
 EhcA==
X-Gm-Message-State: AOJu0Yzb/suEt+Xo8+q5vGlWSKbA7f1h+CzNsUtRyXDETb411DD+vaPY
 7mJbMKYYh7HCRdYYJq+s2tG7+4Gjda0H20VlLSE=
X-Google-Smtp-Source: AGHT+IHWUXrUxmdi72aqQb6tQ8xwvfGBLbD/6mSvxQ5BBk3k07jGVHgm+kzPrRqmcMfS2DYmZ4WzIQDqyX198xEVEjg=
X-Received: by 2002:a17:90a:e38a:b0:26f:b228:faea with SMTP id
 b10-20020a17090ae38a00b0026fb228faeamr5117675pjz.18.1696523216033; Thu, 05
 Oct 2023 09:26:56 -0700 (PDT)
MIME-Version: 1.0
References: <20231005104757.190226-1-osteffen@redhat.com>
In-Reply-To: <20231005104757.190226-1-osteffen@redhat.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Thu, 5 Oct 2023 18:26:45 +0200
Message-ID: <CAEaD8JObbtE2kPoysbimuv+eju2aTYwR_xpMsdcZoquBdOVdfg@mail.gmail.com>
Subject: Re: [PATCH 0/4] Revert unified GUID struct
To: Oliver Steffen <osteffen@redhat.com>
Cc: The development of GRUB 2 <grub-devel@gnu.org>,
 Daniel Kiper <dkiper@net-space.pl>, Gerd Hoffmann <kraxel@redhat.com>,
 Tobias Powalowski <tobias.powalowski@googlemail.com>, 
 Pedro Miguel Justo <pmsjt@texair.net>, Laszlo Ersek <lersek@redhat.com>, 
 Frank Scheiner <frank.scheiner@web.de>, 
 John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>,
 Ard Biesheuvel <ardb@kernel.org>
Received-SPF: pass client-ip=2607:f8b0:4864:20::1030;
 envelope-from=phcoder@gmail.com; helo=mail-pj1-x1030.google.com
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
Content-Type: multipart/mixed; boundary="===============1914651248901775463=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============1914651248901775463==
Content-Type: multipart/alternative; boundary="000000000000a51dbc0606fa976b"

--000000000000a51dbc0606fa976b
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

I have a proper solution and should be able to test it today. I'll send it
in tomorrow

Le jeu. 5 oct. 2023, 12:48, Oliver Steffen <osteffen@redhat.com> a =C3=A9cr=
it :

> The introduction of the new grub_guid struct which unified the three
> previously existing guid structs [1,2] causes regressions on some
> architectures [3..7].
>
> Since there is no satisfactory solution yet and I am too short on time
> to properly solve this quickly, and not to delay the release of Grub
> 2.12 any further, I propose to undo these changes and revisit the topic
> of guid data types and related functions at a later point. This would
> also give us more time for testing, on a wider set of architectures.
>
> This series reverts the unified guid struct and the introduction of the
> %pG printf format specifier, introduced by these commits:
>
>   6ad116e5f guid: Make use of GUID printf format specifier
>   f82dbf2bd kern/misc: Add a format specifier GUIDs
>   06edd40db guid: Unify GUID types
>
> It also fixes code introduced by these commits, since it makes use of
> the unified GUID struct:
>
>   e83a88f6e efi: Add grub_efi_set_variable_to_string()
>   e0fa7dc84 bli: Add a module for the Boot Loader Interface
>
> This restores the guid handling to the state from before 06edd40db,
> which has been working on all platforms for many years.
>
> Oliver
>
> bli patch series:
> [1] https://mail.gnu.org/archive/html/grub-devel/2023-05/msg00156.html
>
> GUID unification:
> [2] https://mail.gnu.org/archive/html/grub-devel/2023-05/msg00142.html
>
> Itanium trap issue:
> [3] https://mail.gnu.org/archive/html/grub-devel/2023-08/msg00019.html
>
> bli blank screen issue:
> [4] https://mail.gnu.org/archive/html/grub-devel/2023-07/msg00077.html
> [5] https://mail.gnu.org/archive/html/grub-devel/2023-08/msg00030.html
> [6] https://mail.gnu.org/archive/html/grub-devel/2023-09/msg00093.html
> [7] https://mail.gnu.org/archive/html/grub-devel/2023-10/msg00000.html
>
> Oliver Steffen (4):
>   bli: don't use %pG format specifier
>   Revert "guid: Make use of GUID printf format specifier"
>   Revert "kern/misc: Add a format specifier GUIDs"
>   guid: un-unifiy GUID types
>
>  grub-core/commands/acpi.c            |  4 +-
>  grub-core/commands/bli.c             | 11 +++-
>  grub-core/commands/efi/efifwsetup.c  |  4 +-
>  grub-core/commands/efi/loadbios.c    | 14 ++---
>  grub-core/commands/efi/lsefi.c       | 17 ++++--
>  grub-core/commands/efi/lsefisystab.c | 10 ++--
>  grub-core/commands/efi/lssal.c       |  4 +-
>  grub-core/commands/efi/smbios.c      | 12 ++---
>  grub-core/commands/efi/tpm.c         |  6 +--
>  grub-core/commands/probe.c           | 14 +++--
>  grub-core/disk/efi/efidisk.c         |  4 +-
>  grub-core/disk/ldm.c                 |  2 +-
>  grub-core/efiemu/i386/pc/cfgtables.c |  6 +--
>  grub-core/efiemu/main.c              |  4 +-
>  grub-core/efiemu/runtime/efiemu.c    | 14 ++---
>  grub-core/kern/efi/acpi.c            | 12 ++---
>  grub-core/kern/efi/efi.c             | 52 +++++++++++++-----
>  grub-core/kern/efi/fdt.c             |  2 +-
>  grub-core/kern/efi/init.c            |  2 +-
>  grub-core/kern/efi/sb.c              |  4 +-
>  grub-core/kern/misc.c                | 81 ++++++++--------------------
>  grub-core/loader/efi/fdt.c           |  2 +-
>  grub-core/loader/efi/linux.c         |  4 +-
>  grub-core/loader/i386/xnu.c          | 13 +++--
>  grub-core/loader/ia64/efi/linux.c    |  2 +-
>  grub-core/net/drivers/efi/efinet.c   |  4 +-
>  grub-core/partmap/gpt.c              |  4 +-
>  grub-core/term/efi/console.c         |  2 +-
>  grub-core/term/efi/serial.c          |  2 +-
>  grub-core/video/efi_gop.c            |  8 +--
>  grub-core/video/efi_uga.c            |  2 +-
>  include/grub/efi/api.h               | 64 ++++++++++++++--------
>  include/grub/efi/efi.h               | 18 +++----
>  include/grub/efiemu/efiemu.h         | 10 ++--
>  include/grub/efiemu/runtime.h        |  2 +-
>  include/grub/gpt_partition.h         | 13 ++++-
>  include/grub/types.h                 |  9 ----
>  util/grub-install.c                  |  2 +-
>  util/grub-probe.c                    |  2 +-
>  39 files changed, 238 insertions(+), 204 deletions(-)
>
> --
> 2.41.0
>
>

--000000000000a51dbc0606fa976b
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto">I have a proper solution and should be able to test it to=
day. I&#39;ll send it in tomorrow=C2=A0</div><br><div class=3D"gmail_quote"=
><div dir=3D"ltr" class=3D"gmail_attr">Le jeu. 5 oct. 2023, 12:48, Oliver S=
teffen &lt;<a href=3D"mailto:osteffen@redhat.com">osteffen@redhat.com</a>&g=
t; a =C3=A9crit=C2=A0:<br></div><blockquote class=3D"gmail_quote" style=3D"=
margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">The introduc=
tion of the new grub_guid struct which unified the three<br>
previously existing guid structs [1,2] causes regressions on some<br>
architectures [3..7].<br>
<br>
Since there is no satisfactory solution yet and I am too short on time<br>
to properly solve this quickly, and not to delay the release of Grub<br>
2.12 any further, I propose to undo these changes and revisit the topic<br>
of guid data types and related functions at a later point. This would<br>
also give us more time for testing, on a wider set of architectures.<br>
<br>
This series reverts the unified guid struct and the introduction of the<br>
%pG printf format specifier, introduced by these commits:<br>
<br>
=C2=A0 6ad116e5f guid: Make use of GUID printf format specifier<br>
=C2=A0 f82dbf2bd kern/misc: Add a format specifier GUIDs<br>
=C2=A0 06edd40db guid: Unify GUID types<br>
<br>
It also fixes code introduced by these commits, since it makes use of<br>
the unified GUID struct:<br>
<br>
=C2=A0 e83a88f6e efi: Add grub_efi_set_variable_to_string()<br>
=C2=A0 e0fa7dc84 bli: Add a module for the Boot Loader Interface<br>
<br>
This restores the guid handling to the state from before 06edd40db,<br>
which has been working on all platforms for many years.<br>
<br>
Oliver<br>
<br>
bli patch series:<br>
[1] <a href=3D"https://mail.gnu.org/archive/html/grub-devel/2023-05/msg0015=
6.html" rel=3D"noreferrer noreferrer" target=3D"_blank">https://mail.gnu.or=
g/archive/html/grub-devel/2023-05/msg00156.html</a><br>
<br>
GUID unification:<br>
[2] <a href=3D"https://mail.gnu.org/archive/html/grub-devel/2023-05/msg0014=
2.html" rel=3D"noreferrer noreferrer" target=3D"_blank">https://mail.gnu.or=
g/archive/html/grub-devel/2023-05/msg00142.html</a><br>
<br>
Itanium trap issue:<br>
[3] <a href=3D"https://mail.gnu.org/archive/html/grub-devel/2023-08/msg0001=
9.html" rel=3D"noreferrer noreferrer" target=3D"_blank">https://mail.gnu.or=
g/archive/html/grub-devel/2023-08/msg00019.html</a><br>
<br>
bli blank screen issue:<br>
[4] <a href=3D"https://mail.gnu.org/archive/html/grub-devel/2023-07/msg0007=
7.html" rel=3D"noreferrer noreferrer" target=3D"_blank">https://mail.gnu.or=
g/archive/html/grub-devel/2023-07/msg00077.html</a><br>
[5] <a href=3D"https://mail.gnu.org/archive/html/grub-devel/2023-08/msg0003=
0.html" rel=3D"noreferrer noreferrer" target=3D"_blank">https://mail.gnu.or=
g/archive/html/grub-devel/2023-08/msg00030.html</a><br>
[6] <a href=3D"https://mail.gnu.org/archive/html/grub-devel/2023-09/msg0009=
3.html" rel=3D"noreferrer noreferrer" target=3D"_blank">https://mail.gnu.or=
g/archive/html/grub-devel/2023-09/msg00093.html</a><br>
[7] <a href=3D"https://mail.gnu.org/archive/html/grub-devel/2023-10/msg0000=
0.html" rel=3D"noreferrer noreferrer" target=3D"_blank">https://mail.gnu.or=
g/archive/html/grub-devel/2023-10/msg00000.html</a><br>
<br>
Oliver Steffen (4):<br>
=C2=A0 bli: don&#39;t use %pG format specifier<br>
=C2=A0 Revert &quot;guid: Make use of GUID printf format specifier&quot;<br=
>
=C2=A0 Revert &quot;kern/misc: Add a format specifier GUIDs&quot;<br>
=C2=A0 guid: un-unifiy GUID types<br>
<br>
=C2=A0grub-core/commands/acpi.c=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 |=
=C2=A0 4 +-<br>
=C2=A0grub-core/commands/bli.c=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0| 11 +++-<br>
=C2=A0grub-core/commands/efi/efifwsetup.c=C2=A0 |=C2=A0 4 +-<br>
=C2=A0grub-core/commands/efi/loadbios.c=C2=A0 =C2=A0 | 14 ++---<br>
=C2=A0grub-core/commands/efi/lsefi.c=C2=A0 =C2=A0 =C2=A0 =C2=A0| 17 ++++--<=
br>
=C2=A0grub-core/commands/efi/lsefisystab.c | 10 ++--<br>
=C2=A0grub-core/commands/efi/lssal.c=C2=A0 =C2=A0 =C2=A0 =C2=A0|=C2=A0 4 +-=
<br>
=C2=A0grub-core/commands/efi/smbios.c=C2=A0 =C2=A0 =C2=A0 | 12 ++---<br>
=C2=A0grub-core/commands/efi/tpm.c=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0|=C2=A0=
 6 +--<br>
=C2=A0grub-core/commands/probe.c=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0| =
14 +++--<br>
=C2=A0grub-core/disk/efi/efidisk.c=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0|=C2=A0=
 4 +-<br>
=C2=A0grub-core/disk/ldm.c=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0|=C2=A0 2 +-<br>
=C2=A0grub-core/efiemu/i386/pc/cfgtables.c |=C2=A0 6 +--<br>
=C2=A0grub-core/efiemu/main.c=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 |=C2=A0 4 +-<br>
=C2=A0grub-core/efiemu/runtime/efiemu.c=C2=A0 =C2=A0 | 14 ++---<br>
=C2=A0grub-core/kern/efi/acpi.c=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 | =
12 ++---<br>
=C2=A0grub-core/kern/efi/efi.c=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0| 52 +++++++++++++-----<br>
=C2=A0grub-core/kern/efi/fdt.c=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0|=C2=A0 2 +-<br>
=C2=A0grub-core/kern/efi/init.c=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 |=
=C2=A0 2 +-<br>
=C2=A0grub-core/kern/efi/sb.c=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 |=C2=A0 4 +-<br>
=C2=A0grub-core/kern/misc.c=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 | 81 ++++++++--------------------<br>
=C2=A0grub-core/loader/efi/fdt.c=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0|=
=C2=A0 2 +-<br>
=C2=A0grub-core/loader/efi/linux.c=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0|=C2=A0=
 4 +-<br>
=C2=A0grub-core/loader/i386/xnu.c=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 | 13 ++=
+--<br>
=C2=A0grub-core/loader/ia64/efi/linux.c=C2=A0 =C2=A0 |=C2=A0 2 +-<br>
=C2=A0grub-core/net/drivers/efi/efinet.c=C2=A0 =C2=A0|=C2=A0 4 +-<br>
=C2=A0grub-core/partmap/gpt.c=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 |=C2=A0 4 +-<br>
=C2=A0grub-core/term/efi/console.c=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0|=C2=A0=
 2 +-<br>
=C2=A0grub-core/term/efi/serial.c=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 |=C2=A0=
 2 +-<br>
=C2=A0grub-core/video/efi_gop.c=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 |=
=C2=A0 8 +--<br>
=C2=A0grub-core/video/efi_uga.c=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 |=
=C2=A0 2 +-<br>
=C2=A0include/grub/efi/api.h=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0| 64 ++++++++++++++--------<br>
=C2=A0include/grub/efi/efi.h=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0| 18 +++----<br>
=C2=A0include/grub/efiemu/efiemu.h=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0| 10 ++=
--<br>
=C2=A0include/grub/efiemu/runtime.h=C2=A0 =C2=A0 =C2=A0 =C2=A0 |=C2=A0 2 +-=
<br>
=C2=A0include/grub/gpt_partition.h=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0| 13 ++=
++-<br>
=C2=A0include/grub/types.h=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0|=C2=A0 9 ----<br>
=C2=A0util/grub-install.c=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 |=C2=A0 2 +-<br>
=C2=A0util/grub-probe.c=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 |=C2=A0 2 +-<br>
=C2=A039 files changed, 238 insertions(+), 204 deletions(-)<br>
<br>
-- <br>
2.41.0<br>
<br>
</blockquote></div>

--000000000000a51dbc0606fa976b--


--===============1914651248901775463==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============1914651248901775463==--

