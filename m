Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OmpUr-0000T6-QT
	for mharc-grub-devel@gnu.org; Sat, 21 Aug 2010 10:56:37 -0400
Received: from [140.186.70.92] (port=51758 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OmpUo-0000Sn-UZ
	for grub-devel@gnu.org; Sat, 21 Aug 2010 10:56:35 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <skodabenz@gmail.com>) id 1OmpUn-0006G8-Q4
	for grub-devel@gnu.org; Sat, 21 Aug 2010 10:56:34 -0400
Received: from mail-ww0-f41.google.com ([74.125.82.41]:61501)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <skodabenz@gmail.com>) id 1OmpUn-0006Fm-Ld
	for grub-devel@gnu.org; Sat, 21 Aug 2010 10:56:33 -0400
Received: by wwi14 with SMTP id 14so2056193wwi.0
	for <grub-devel@gnu.org>; Sat, 21 Aug 2010 07:56:32 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:mime-version:received:from:date
	:message-id:subject:to:content-type;
	bh=7FWm7EyGsaWyc4W7ly7Ydi4b07D6w/jotR87yKuf3wk=;
	b=K/iAawI3vybiCAqlX1IENFMwKA+joSSDUtPsZX8HyU4BsZTmNlYytPU+4tPj+UZTmd
	AuCeZDDdCgMq/M4af5Xkp2Zw0+zrsNzcoDcWYxqJXgU2VgWlNoSGskix2VeRgejECBc2
	ag2d3fdYvUEGQzanJOoRCc3FHdRxVxT2lSCBI=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:from:date:message-id:subject:to:content-type;
	b=vZpuqs/5TmTfKIbvs+f+tt/n+U2JxO32+iBI4mXvfxSDsCuvQx5dQ+I5BJOyQgU7VQ
	bYAzvVg1zk7ZufAsC8MiOyMT0m7YcZkEvCCJHHd5UxX8UIEE2oCWI7VbwyjgJgW+TOwm
	96yvKDOWIfb0xenwtLACC5D0MtlqXTttOk898=
Received: by 10.227.135.18 with SMTP id l18mr2600045wbt.120.1282402592191;
	Sat, 21 Aug 2010 07:56:32 -0700 (PDT)
MIME-Version: 1.0
Received: by 10.227.151.143 with HTTP; Sat, 21 Aug 2010 07:56:12 -0700 (PDT)
From: "KESHAV P.R." <skodabenz@gmail.com>
Date: Sat, 21 Aug 2010 20:26:12 +0530
Message-ID: <AANLkTimvNgrMBKQuuV5Hrn9T9iZL+sB8Xbss65QgAzKL@mail.gmail.com>
To: grub-devel <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Completely disable graphics support in grub2 x86_64-efi
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sat, 21 Aug 2010 14:56:36 -0000

I am currently using grub2 experimental branch compiled for x86_64-efi
. I am getting the following error message (and no kernel boot
messages are displayed) -

error: no suitable mode found.
Booting however

What modules cause these errors? Will excluding them from grub.efi
display proper kernel boot messages. I already asked this before at
http://lists.gnu.org/archive/html/bug-grub/2010-06/msg00029.html and
it was suggested to use efi_gop or efi_uga module. I am currently
unable to boot my Archlinux x86_64 using bzr main trunk due to
corrupted initramfs. Thats why I use the experimental branch (due to
newreloc branch).

The bzr trunk does not display this error message but causes kernel
panic, while the exp branch shows no boot messages but boots into gdm
(login screen) in runlevel 5 successfully. But no text is displayed if
I try runlevel 3 or single user mode or simply console login. I don't
even know whether the boot is successful.

I want newreloc (or exp branch) functionality with main trunk's boot
messages for x86_64-efi ? How do I get this? Is there any way to force
grub2 to use simple text mode of UEFI instead of GOP or UGA, or
completely disable graphical terminal in efi in my system?

Thanks in advance.

