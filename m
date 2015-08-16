Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ZQogO-000099-M6
	for mharc-grub-devel@gnu.org; Sat, 15 Aug 2015 23:32:28 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:57359)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <jordan.uggla@gmail.com>) id 1ZQogL-00008y-Qb
	for grub-devel@gnu.org; Sat, 15 Aug 2015 23:32:27 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <jordan.uggla@gmail.com>) id 1ZQogJ-0008Mt-Du
	for grub-devel@gnu.org; Sat, 15 Aug 2015 23:32:25 -0400
Received: from mail-oi0-x232.google.com ([2607:f8b0:4003:c06::232]:34280)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <jordan.uggla@gmail.com>) id 1ZQogJ-0008MY-80
	for grub-devel@gnu.org; Sat, 15 Aug 2015 23:32:23 -0400
Received: by oip136 with SMTP id 136so63362118oip.1
	for <grub-devel@gnu.org>; Sat, 15 Aug 2015 20:32:22 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to
	:content-type; bh=cHIjdiNr+j2LFJLfIHLjXt/WHM3GeHb/ps56HNOsQ1Y=;
	b=WtBcZSJSEdFpImRrCFGMp2wrJ5uTYQj2NiQHIMyU2+2ykaoZDAw2+QTVbAERw84uZH
	w0LWOsSHztLbi03EqCgdQhBtSpNOt3tavUtkUOeyj7vZq67QGPA8jNmAsx39+CcAEKqC
	v+B0MFUbGi/KpPwijpgiMlNyEBHskVH4TDmxCLcRZNRz87b77klY4YEt6pMsljCy+IPp
	miresnYu2tXt0ZMySIALCFmcNagJEn4vUYN7YVEsXtAWsw1ItK6D+bMe1SK9WMzzt/mO
	fHZofyUEWbXUfKGYGZnu+n5xcEo/ihCPhKKvZCmY+YFc6CRBBVXiZdzamoPMedpeXgMm
	ECbw==
X-Received: by 10.202.78.67 with SMTP id c64mr6608333oib.48.1439695942056;
	Sat, 15 Aug 2015 20:32:22 -0700 (PDT)
MIME-Version: 1.0
Received: by 10.76.71.42 with HTTP; Sat, 15 Aug 2015 20:31:42 -0700 (PDT)
In-Reply-To: <55CEDC63.7010604@gmail.com>
References: <16954915.kKtRLGMXJZ@melech-hp> <55CEDC63.7010604@gmail.com>
From: Jordan Uggla <jordan.uggla@gmail.com>
Date: Sat, 15 Aug 2015 20:31:42 -0700
Message-ID: <CAHh2SOTOC1jw9ZUK2xQA+Q2n8-kRukH=tr9RQLVGdxPLBg=xBA@mail.gmail.com>
Subject: Re: Kernel panics (in QEMU) when booting with GRUB2 + OVMF + QEMU.
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:4003:c06::232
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
X-List-Received-Date: Sun, 16 Aug 2015 03:32:27 -0000

On Fri, Aug 14, 2015 at 11:29 PM, Andrei Borzenkov <arvidjaar@gmail.com> wrote:
> On 14.08.2015 09:45, Mark Lee wrote:
>>
>> To all,
>>
>> I've encountered a bug when using GRUB2 + OVMF + QEMU on Arch Linux 64
>> bit.
>> The issue can be reproduced when running the latest git code from grub as
>> well.
>>
>> ISSUE: Kernel panics (in QEMU) when booting with GRUB2 + OVMF + QEMU.
>
>
> Once kernel is loaded, GRUB task is over. Why do you think it is GRUB issue?

I worked with Mark in #grub and there were symptoms that Mark has not
described here that lead me to believe that there is either a grub or
OVMF bug, and that is why I asked him to post here.

First Mark demonstrated that the same image, with the same version of
grub and same grub.cfg, was succeeding when booted via BIOS with qemu,
but not when booted via OVMF with qemu, and that the particular error
message before the kernel panic was indicative of the initramfs not
having been loaded. Having largely ruled out misconfiguration I asked
Mark to try running the "linux" and "initrd" commands manually at the
grub shell to see if there were any error messages being displayed.

Mark did this and replied that while the linux command succeeded, the
initrd command failed, and in a way that clearly indicates a bug
somewhere. Specifically, while Mark entered something like "initrd
/boot/initramfs-foo-bar", and everything he had typed was echoed back
to him on screen as expected, the error message he received was (if I
recall correctly) something about the file "/boot/initra" not being
found. In other words, the error message indicated that somewhere the
file name entered had been truncated. I suspect that this happened
when grub was interpreting the grub.cfg as well, and thus the linux
command succeeded but the initramfs command failed, and while grub
still tried to boot, the missing initramfs resulted in the kernel
panic.This, along with other symptoms from previous tries, seems to
indicate to me that there is memory corruption somewhere, either due
to a bug in grub or in OVMF.

I don't have access to the IRC logs of our conversation today (but I
will have access to them Monday) so I'm going by my memory alone.
Hopefully Mark can give the exact error messages he received from
trying to enter the initramfs command directly, or possibly even
reproduce that test and post screenshots or serial output logs of it.
I have not had a chance to try to reproduce this myself, and I don't
know when I will have time to do so.

-- 
Jordan Uggla (Jordan_U on irc.freenode.net)

