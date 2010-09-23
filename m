Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OyoLu-0008MV-8q
	for mharc-grub-devel@gnu.org; Thu, 23 Sep 2010 12:08:54 -0400
Received: from [140.186.70.92] (port=52596 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OyoLC-0007va-8Y
	for grub-devel@gnu.org; Thu, 23 Sep 2010 12:08:51 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <wpdster@gmail.com>) id 1OyoK2-0007Pd-L7
	for grub-devel@gnu.org; Thu, 23 Sep 2010 12:07:03 -0400
Received: from mail-fx0-f41.google.com ([209.85.161.41]:59670)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <wpdster@gmail.com>) id 1OyoK2-0007PY-Gb
	for grub-devel@gnu.org; Thu, 23 Sep 2010 12:06:58 -0400
Received: by fxm10 with SMTP id 10so1421411fxm.0
	for <grub-devel@gnu.org>; Thu, 23 Sep 2010 09:06:57 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:mime-version:received:in-reply-to
	:references:from:date:message-id:subject:to:content-type
	:content-transfer-encoding;
	bh=z+jCf/+S2BF39Ns8OQ/7RkI4rolGmSZCyBvR4wXWaYc=;
	b=PJw5hLG1ae82hCTql9wUm4erk07vIRdzN5pBFH0srf9eMfuGtMSW9ipDC6/o7XHiag
	xVvft9vaaNJ3slZGRnWXtkdwH1z7eiDBtFyWCW+n7vajoy9Q1LKQBXe+kNgzaraUkw96
	2/+5l6i9zG8p39MdRMGH+4p5g8tAKB0no8xlc=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to
	:content-type:content-transfer-encoding;
	b=KE2qmTSyNKnhtIbwI95XMDijRna9y0fZmbBEf276MCkDNMqmqYQHgm9lU5cJsC/lYX
	/UGFhP0XdevRcodMYegUbPf8DP+AUSPkNgBwWHvnPOvFa1D0ZIDAP28F3wA5Bax1WneN
	+23NzVqhMQkyNKEig6CifTRvbA9NGy9QasHzs=
Received: by 10.223.119.74 with SMTP id y10mr2186405faq.81.1285258017524; Thu,
	23 Sep 2010 09:06:57 -0700 (PDT)
MIME-Version: 1.0
Received: by 10.223.30.3 with HTTP; Thu, 23 Sep 2010 09:06:37 -0700 (PDT)
In-Reply-To: <20100923140117.GX21862@riva.ucam.org>
References: <AANLkTimuK6NoJ_a48PumUM5KJCCufnNeK7cMiaC3D4p-@mail.gmail.com>
	<20100923105422.GS21862@riva.ucam.org>
	<AANLkTincTX4m3kVbUf4LkSE-cXUNqVH_xxjDFwrnG=7F@mail.gmail.com>
	<20100923140117.GX21862@riva.ucam.org>
From: Patrick Doyle <wpdster@gmail.com>
Date: Thu, 23 Sep 2010 12:06:37 -0400
Message-ID: <AANLkTikjCn5Bx-W1W8_7zn+s0f5+figvkbxPXkJM=PUB@mail.gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Booting 64-bit Linux on a Macbook5,2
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
X-List-Received-Date: Thu, 23 Sep 2010 16:08:51 -0000

Thank you again for taking the time to reply and to help me work through th=
is...

On Thu, Sep 23, 2010 at 10:01 AM, Colin Watson <cjwatson@ubuntu.com> wrote:
> On Thu, Sep 23, 2010 at 09:47:44AM -0400, Patrick Doyle wrote:
>> reading around, it seems that some folks have been able to boot with
>> full capabilities (i.e. ACPI and both cores) when booting via EFI.
>
> I'm afraid I don't know how you might do that. =A0The best way to find ou=
t
> why your system is hanging at boot is to attach a serial console to it,
> if you can, and boot it with console=3DttyS0 so that you can see the earl=
y
> console messages.
Alas, my MacBook doesn't have a built in serial port.  I suspect that
trying to get early console messages out through a USB serial port
dongle (especially the cheap Radio Shack one that I have) is doomed to
frustration.

OTOH, I have seen references to certain kernel command line parameters
that make me think that a) EFI provides some sort of console API, and
b) that Linux might have some sort of support for output to that
console.  I'll add that to the list of things to look into.

> To me it sounds as if your machine has 64-bit EFI but that for some
> reason the 64-bit kernel oopses at boot, before the console comes up.
> I've seen this before and a serial console is about the only practical
> way to debug it.

So, if my 64-bit EFI can boot a 64-bit grub (which seems to be the
case), can I reasonably expect to boot either a 32 or a 64 bit kernel
from grub?  Or should I only be able to boot a 64 bit kernel?

>
>> This might not be the correct forum to ask this, but does anybody know
>> what installing the "grub-efi-amd64" package really does for Ubuntu?
>> Does it replace the grub-pc package that was presumably installed off
>> the CD?
>
> On Ubuntu 10.04 LTS, grub-efi-amd64 installs the files but you have to
> install the actual boot loader yourself. =A0On Ubuntu 10.10, it should
> install the boot loader as well. =A0In both cases, it conflicts with
> grub-pc - you can only have one or the other installed at once.

Just to make sure I'm understanding this correctly, should I do
something vaguely similar to:

$ apt-get remove grub-pc
$ apt-get install grub-efi-amd64
$ grub-install /dev/sda3

... if I want an EFI aware, 64-bit grub installed as my bootloader?

If I do that, what should I expect to be differerent than the grub-pc
bootloader that was (presumably) installed when I installed Ubuntu?

The bootloader that was installed (in /dev/sda3) currently boots my
kernel, as long has I have acpi=3Doff or maxcpus=3D1 flags set.

>
>> Should I be using that instead of compiling my own version of
>> grub-1.98 (in a VMware box on my Mac) and placing my own version in
>> /efi/grub?
>
> Well, it would probably at least save you compiling it.

Right now, when I compile it, I do so in order to produce a set of
files that I can place in /efi/grub on my MacOS file system.  If I
install grub-efi-amd64, it will be installed in the partition and in
files on my Linux file system,

Thanks again for helping me to work through this.

--wpd

