Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jF5sv-00072W-CC
	for mharc-grub-devel@gnu.org; Thu, 19 Mar 2020 20:51:37 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:55692)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <floppym@gentoo.org>) id 1jF5ss-00072L-DT
 for grub-devel@gnu.org; Thu, 19 Mar 2020 20:51:35 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <floppym@gentoo.org>) id 1jF5sq-0006c3-Ov
 for grub-devel@gnu.org; Thu, 19 Mar 2020 20:51:33 -0400
Received: from woodpecker.gentoo.org
 ([2001:470:ea4a:1:5054:ff:fec7:86e4]:35313 helo=smtp.gentoo.org)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_128_CBC_SHA1:16)
 (Exim 4.71) (envelope-from <floppym@gentoo.org>) id 1jF5sq-0006bh-K4
 for grub-devel@gnu.org; Thu, 19 Mar 2020 20:51:32 -0400
Received: from mail-io1-f53.google.com (mail-io1-f53.google.com
 [209.85.166.53])
 (using TLSv1.2 with cipher ECDHE-RSA-AES128-GCM-SHA256 (128/128 bits))
 (No client certificate requested) (Authenticated sender: floppym)
 by smtp.gentoo.org (Postfix) with ESMTPSA id 6D5F034F066
 for <grub-devel@gnu.org>; Fri, 20 Mar 2020 00:51:30 +0000 (UTC)
Received: by mail-io1-f53.google.com with SMTP id h18so4324424ioh.7
 for <grub-devel@gnu.org>; Thu, 19 Mar 2020 17:51:30 -0700 (PDT)
X-Gm-Message-State: ANhLgQ09e6slcDU6D5LbokIkuUfQJSvQ4wnfgbBhJru2zhXVRfOtkktf
 R77PNxR1Z851mykByBEUcMl7QotHBvJmaNZfRA0=
X-Google-Smtp-Source: ADFU+vvK6ckliIrydiInw4xoFmm5U1AeEp2Pkk1QrpnhbL1BHWh1oinh1eKqlOdjJJm0UJWTZ8uFEmdKSxTvUVH5rUo=
X-Received: by 2002:a02:94cb:: with SMTP id x69mr5558615jah.19.1584665488608; 
 Thu, 19 Mar 2020 17:51:28 -0700 (PDT)
MIME-Version: 1.0
References: <e79db980-de26-ddba-0807-f0f9d5b0864a@gmail.com>
In-Reply-To: <e79db980-de26-ddba-0807-f0f9d5b0864a@gmail.com>
From: Mike Gilbert <floppym@gentoo.org>
Date: Thu, 19 Mar 2020 20:51:17 -0400
X-Gmail-Original-Message-ID: <CAJ0EP41FAwsYe=rEEUstAUb1ZLq=dwsWpqjfHnRso_M_gmezLw@mail.gmail.com>
Message-ID: <CAJ0EP41FAwsYe=rEEUstAUb1ZLq=dwsWpqjfHnRso_M_gmezLw@mail.gmail.com>
Subject: Re: are posix-shell-compliant continuation lines valid/supported, or
 not, in /etc/default/grub ?
To: PGNet Dev <pgnet.dev@gmail.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="UTF-8"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
 recognized.
X-Received-From: 2001:470:ea4a:1:5054:ff:fec7:86e4
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.23
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 20 Mar 2020 00:51:35 -0000

On Thu, Mar 19, 2020 at 5:19 PM PGNet Dev <pgnet.dev@gmail.com> wrote:
>
> a recent grub package update, in ubuntu 18LTS, is breaking /etc/default/grub by mangling/overwriting users' entries, in the specific case of using continuation lines in the file/config. and, subsequently, the upgrade process on these servers.

This sounds like an issue you should hash out with your distro
maintainer. How Ubuntu manages package upgrades is not within the
scope of this mailing list.

> it'd be useful/helpful to get clear on what the 'official' grub project support for use of posix-shell-compliant continuation lines is ...
> are they 'supported' as valid use in /etc/default/grub, or not?

The manual section you quoted seems pretty clear to me: it must be
valid POSIX shell input. Backslash-escaped newlines are valid POSIX
shell input.

Technically speaking, /etc/default/grub is sourced by grub-mkconfig,
which is executed by /bin/sh. So long as /bin/sh is able to correctly
process both grub-mkconfig and /etc/default/grub, you probably wont
have a problem. If /bin/sh happens to be bash, you could probably get
away with putting bash-specific code in /etc/default/grub if you
really wanted to.

What your distro chooses to support is really up to them, however.

> also useful to know/understand whether any grub update can/should mangle a user's /etc/default/grub.  allowed? expected?

I think this is not something the grub developers care about; work it
out with your distro maintainer.

