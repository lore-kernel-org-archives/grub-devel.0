Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ZkdcR-0003gz-Iz
	for mharc-grub-devel@gnu.org; Fri, 09 Oct 2015 15:46:19 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:59185)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1ZkByj-00033H-Qp
	for grub-devel@gnu.org; Thu, 08 Oct 2015 10:15:30 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1ZkByi-0001zA-I8
	for grub-devel@gnu.org; Thu, 08 Oct 2015 10:15:29 -0400
Received: from mail-vk0-x22d.google.com ([2607:f8b0:400c:c05::22d]:36260)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1ZkByi-0001yp-DM
	for grub-devel@gnu.org; Thu, 08 Oct 2015 10:15:28 -0400
Received: by vkfp126 with SMTP id p126so32656536vkf.3
	for <grub-devel@gnu.org>; Thu, 08 Oct 2015 07:15:27 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type; bh=Ule4InbQm76yrH9Ca+0ZTeeXY02qh4ohOGxi6mzYgLQ=;
	b=wF8CnLmAh8S3KgBolMENgCmhxeffgqWGGNYto4cbushQGrdFa/uCuJ6QywlC7d8OSl
	aG/re8+zKLQ2520+zBIBXIH7C/pYRotwCQc3BfxH7EF3C8IbJX+Lwc7Ms9Mky/F/ZH1a
	VrEi9XSxFHV62U1c0mD9SV1YTW0AgsrENQ7G8LUhFRZKDMmrwidA0SgOjXflWIeUJXFZ
	Q7zPU0xFAjt/5xx2HDURmnXTtAw5JHx3CElxAy7ZbKjLf6l8XXaBKvcgc1a2WXqXUHLB
	E4k90JYIM1cJxruqV7RuWGhQ63sz8BSpE/PTvvr1t7X2KB2Vjtzo9uKsTBhz7PZZpv2W
	Zmsw==
MIME-Version: 1.0
X-Received: by 10.31.160.5 with SMTP id j5mr5313821vke.107.1444313727674; Thu,
	08 Oct 2015 07:15:27 -0700 (PDT)
Received: by 10.103.80.27 with HTTP; Thu, 8 Oct 2015 07:15:27 -0700 (PDT)
In-Reply-To: <1870417.0EroPUxT0I@localhost.localdomain>
References: <1870417.0EroPUxT0I@localhost.localdomain>
Date: Thu, 8 Oct 2015 17:15:27 +0300
Message-ID: <CAA91j0XdrC_bTNY24bvkoDZ4UoNP6vRCrxuen=x_mKEy-HUd+Q@mail.gmail.com>
Subject: Re: Loading modules with an embedded config file seems to fail
From: Andrei Borzenkov <arvidjaar@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:400c:c05::22d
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
X-List-Received-Date: Thu, 08 Oct 2015 14:15:31 -0000

On Thu, Oct 8, 2015 at 4:55 PM, Colin Close <itchka@compuserve.com> wrote:
> I have created an embedded image like this:-
> chroot "$CHROOTNAME" /usr/bin/grub2-mkimage -d "$GRUB_LIB" -O i386-pc -o "$GRUB_IMG" -p /boot/grub \-c /ISO/boot/grub/start_cfg  iso9660 biosdisk test
> cat "$CHROOTNAME"/"$GRUB_LIB"/boot.img "$CHROOTNAME"/"$GRUB_IMG" > "$ISOROOTNAME"/boot/grub/grub2-embed_img
> cat "$CHROOTNAME"/"$GRUB_LIB"/cdboot.img "$CHROOTNAME"/"$GRUB_IMG" > "$ISOROOTNAME"/boot/grub/grub2-eltorito.img
>
> and used the following options with xorriso to build an iso image
>
> XORRISO_OPTIONS1=" -b boot/grub/grub2-eltorito.img -no-emul-boot -boot-info-table --embedded-boot $ISOROOTNAME/boot/grub/grub2-embed_img --protective-msdos-label"
>
> The embedded image contain this start_cfg file
>
> if [ "${grub_platform}" == "efi" ]; then
> search --no-floppy --set=root --fs-uuid '%GRUB_UUID%'
> set prefix=($root)/boot/grub
> set efi=1
> source ($root)/boot/grub/grub.cfg
> fi
> insmod part_apple
> insmod part_bsd
> insmod part_gpt
> insmod part_msdos
> set bios=1
> set efi=0
> source ($root)/boot/grub/grub.cfg
>
> When I boot the iso in BIOS mode I get the following errors reported
> Unknown command ` if '
> Unknown command ` search '
> Unknown command ` source '
> Unknown command ` fi '
> Unknown command ` source '
>

Embedded config is processed using rescue parser which does not
understand compound statements. This has been discussed just recently
on help-grub. The guy intended to open bug report for misleading
documentation but apparently never came around to do it.

> Can anyone help me with this I have tried every possible strategy and nothing seems to work. Currently the config file is set up so it falls through to the bios boot and the flags get set right and things do work but obviously this is not ideal.
> Best,
> Colin Close
> OpenMandriva
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel

