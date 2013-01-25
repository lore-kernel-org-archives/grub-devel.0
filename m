Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1TyeJp-0006x5-3Z
	for mharc-grub-devel@gnu.org; Fri, 25 Jan 2013 03:07:25 -0500
Received: from eggs.gnu.org ([208.118.235.92]:41497)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1TyeJi-0006ty-Kl
	for grub-devel@gnu.org; Fri, 25 Jan 2013 03:07:23 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1TyeJb-00040o-Kz
	for grub-devel@gnu.org; Fri, 25 Jan 2013 03:07:18 -0500
Received: from mail-ia0-x22b.google.com ([2607:f8b0:4001:c02::22b]:58051)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1TyeJb-00040e-ED
	for grub-devel@gnu.org; Fri, 25 Jan 2013 03:07:11 -0500
Received: by mail-ia0-f171.google.com with SMTP id z13so160863iaz.16
	for <grub-devel@gnu.org>; Fri, 25 Jan 2013 00:07:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:x-received:in-reply-to:references:date:message-id
	:subject:from:to:content-type:content-transfer-encoding;
	bh=8TFz60UhC6/Bs6/F+NS0polDTP/8fC7Jy9fdyjKEflg=;
	b=SYCO9G5iFv/t6fIhnlQZSInHZMRsRLaXSfNNSTkxSer1P12Gq/p2NO0CzFHzKDOh73
	sBRmRK0TlJH7f89nIPY2fDHbU8ORvVHB6IFDlgI3Mi6AIQjCy4tZhvfsD7GrNviRSN9l
	ugTlr7NNKTvcZ/DupCLAhT7XSB5GlnBK0irFUnMGiQAHurnuQnTNOOa1uG6IFxJr83EJ
	Yri7jkYTnbj6UQEib5OCZbTzHWRCmPrPBqBD+cHsBsgGui47/f8/ceoXnFEHwzfjtImM
	GVZYPnlr6oXyCXY2gGoeXP2vsuid+wqsR3DQ5Jqx9vRWKNLNcGwb3/aDl0+bWZWJvbE4
	0F3w==
MIME-Version: 1.0
X-Received: by 10.50.33.178 with SMTP id s18mr3329037igi.100.1359100794803;
	Thu, 24 Jan 2013 23:59:54 -0800 (PST)
Received: by 10.64.81.109 with HTTP; Thu, 24 Jan 2013 23:59:54 -0800 (PST)
In-Reply-To: <E490D26A-0847-4079-95B9-F50E455D0CC7@colorremedies.com>
References: <E490D26A-0847-4079-95B9-F50E455D0CC7@colorremedies.com>
Date: Fri, 25 Jan 2013 11:59:54 +0400
Message-ID: <CAA91j0WYEzr0==A8RB9DeHz3_uCXMyWFVSLh=c5gqxn87PtwsA@mail.gmail.com>
Subject: Re: Mac OS X entries don't work (fail or crash), part 1
From: Andrey Borzenkov <arvidjaar@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=windows-1252
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:4001:c02::22b
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 25 Jan 2013 08:07:23 -0000

On Fri, Jan 25, 2013 at 10:00 AM, Chris Murphy <lists@colorremedies.com> wr=
ote:
>
> Fedora 18, grub2-efi-2.00-13.fc18
>
> When I choose any Mac OS X entry I get:
>
> error: can't find command 'xnu_uuid'
> error: can't find command 'xnu_kernel64'
> error: can't find command 'xnu_kextdir'
>
> Press any key to continue=85
>
> I already know how I can fix this, I'm inquiring on what exactly is wrong=
 and how it needs to get fixed in Fedora so it works.
>

How it should be implemented in Fedora is probably better discussed
with Fedora developers. They obviously had some reasons to implement
it this way ...

> 1. The Fedora installed grubx64.efi doesn't have the necessary xnu module=
s baked into it. Should it? Or is it better for it to depend on finding the=
 modules and loading them on demand?
>

grubx64.efi is what is known as core.img elsewhere. Normally core.img
includes just enough to be able to access ${prefix} directory.

Is grubx64.efi shipped with and installed by RPM or built dynamically?

> 2. The grubx64.efi prefix is looking on the ESP in /EFI/fedora/x86_64-efi=
 for the modules. Is this the correct location for modules on (U)EFI system=
s?
>

At the end it is up to distribution to decide. grub-install right now
does not support it in this exact form.

> 3. The Fedora grub2-efi package doesn't install any modules to either loc=
ation (not to the ESP, not to /boot/grub2). Should it?
>

Do you have /boot/grub2-efi? openSUSE 12.2 shipped two packages with
different default ${prefix}.

> 4. The Fedora installer, doesn't call grub2-install, to cause the modules=
 to be installed anywhere. Should it?
>

Ask Fedora :)

> Clearly either the grubx64.efi needs the xnu mod files baked in, OR the m=
odules need to be installed by the grub2 package in a location where grubx6=
4.efi can find them; OR the installer needs to call grub2-install to get th=
em installed to a location where grubx64.efi can find them. I'm just not cl=
ear where they are supposed to go on a (U)EFI system.
>

Well ... without secure boot it does not really matter. Having them in
ESP has marginal advantage of having everything in one place, but

- you need framework to manage multiple installations of the same OS.
They obviously cannot all go into the same place
- you cannot easily use software RAID to protect ${prefix}
- you cannot use encrypted partitions

With secure boot using ESP as ${prefix} allows you to ship signed
grubx64.efi and (with current support added to grub) signed modules
and do not modify grubx64.efi to encode ${prefix}. Of course, you
still need to somehow sign grub.cfg which is generated on end system.
Which needs secure way to tell grub to use end user key ... which
probably means putting it somewhere into firmware boot-ony variable.

Without support for signature verification in grub your only option is
to disable module loading in which case it does not matter what prefix
is set to :)

> The grub2-install help description for --boot-directory=3D says they shou=
ld go in /boot/grub2, apparently even on (U)EFI systems, not on the ESP. If=
 I use this to direct it to /boot/efi, they still end up in the wrong place=
 because a grub2 folder is created.
>

I think using /EFI/fedora/grub(2)/x86_64-efi in this case would be
better and compatible with current grub-install. After all, there
could be multiple bootladers installed in ESP as well.

> When I run grub2-install by itself, the modules are installed to /boot/gr=
ub2/x86_64-efi, but I also get a message:
>
> /boot/efi doesn't look like an EFI partition.
>
> So grub2-install presumably wanted to do something on the ESP? What?

Surprise - install grubx64.efi :)

> I see nothing written.  Is the failure because Fedora is using an HFS+ vo=
lume as the EFI System partition, grub2-install then falls back to installi=
ng modules into /boot/grub2?
>

Currently grub is always installing modules in /boot/grub (or
${bootdir}/${grubdirname} to be sure). Only core.img a.k.a.
grubx64.efi goes into ESP.


> + test -n /boot/efi
> ++ /usr/sbin/grub2-probe --target=3Dfs --device-map=3D/boot/grub2/device.=
map /boot/efi
> + efi_fs=3Dhfsplus
> + test xhfsplus =3D xfat
> + gettext_printf '%s doesn'\''t look like an EFI partition.\n' /boot/efi
> + gettext_printf_format=3D'%s doesn'\''t look like an EFI partition.\n'
> + shift
> ++ gettext '%s doesn'\''t look like an EFI partition.\n'
> + printf '%s doesn'\''t look like an EFI partition.\n' /boot/efi
> /boot/efi doesn't look like an EFI partition.
> + efidir=3D

ESP is by definition FAT. Firmware is free to support additional
filesystems but ESP is the only partition that is guaranteed to be
supported by firmware. I do believe that Mac can boot off HFS+ though.

