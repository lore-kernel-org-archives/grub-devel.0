Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1PGcI6-0007Kq-2x
	for mharc-grub-devel@gnu.org; Thu, 11 Nov 2010 13:54:34 -0500
Received: from [140.186.70.92] (port=52661 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1PGcI3-0007IW-1L
	for grub-devel@gnu.org; Thu, 11 Nov 2010 13:54:32 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <adhyas@gmail.com>) id 1PGcI1-0002hS-Tg
	for grub-devel@gnu.org; Thu, 11 Nov 2010 13:54:30 -0500
Received: from mail-wy0-f169.google.com ([74.125.82.169]:64044)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <adhyas@gmail.com>) id 1PGcI1-0002hC-Nq
	for grub-devel@gnu.org; Thu, 11 Nov 2010 13:54:29 -0500
Received: by wyf23 with SMTP id 23so2563256wyf.0
	for <grub-devel@gnu.org>; Thu, 11 Nov 2010 10:54:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:received:in-reply-to
	:references:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=01fMcKPBQ+/0QJV+k1hdd+8MVJVkSbbl6PFg0x05Ouk=;
	b=oK7oxfjF5JPHO3uRhlk9U9ZFJCGdN4E3o6vxJauWtyrbfVd0gtsRG/cNoxBn+xS2Em
	nR9uw38TEvfGZaPHiDBOgUkuB8a+fojrqXLIwGhfM1g6jE/DlbRlZ4/6pMBxWSSiSnVn
	dlBfGJpc3FzqHmThCI1UqraHNjm9oGWUnJino=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=TwbeI8+5V30WD/F1ZrutFk9BwYvmVco05cmgxX/sC/V8B5jgXRDGHqccopooge6F2k
	uWbu68hemEx2RrhXQmF7SnCpyav7KvMgUJ1yU7GOBC63qEVbz0widplGzaLaF4DqWdXo
	5dE1lcX20jhXCadYrGDDwWpPjyiYtgr8aakT4=
MIME-Version: 1.0
Received: by 10.216.24.199 with SMTP id x49mr1008793wex.109.1289501668588;
	Thu, 11 Nov 2010 10:54:28 -0800 (PST)
Received: by 10.216.63.201 with HTTP; Thu, 11 Nov 2010 10:54:28 -0800 (PST)
In-Reply-To: <4CDC0F46.7010109@gmail.com>
References: <AANLkTink3sL6F_f3s=0JONAuH9YY=cbr2ARhUL=7H7BZ@mail.gmail.com>
	<4CDC0F46.7010109@gmail.com>
Date: Thu, 11 Nov 2010 10:54:28 -0800
Message-ID: <AANLkTinCGJd07Hz4bCY1=PZ3_QWZ9k80q9u2rSAbdcTc@mail.gmail.com>
From: Adhyas Avasthi <adhyas@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: efi Grub2 of Ubuntu 10.10 x64 fails to execute on qemu with
	-enable-kvm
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
X-List-Received-Date: Thu, 11 Nov 2010 18:54:32 -0000

I get your point, but that just stops "some" people from using Grub2
for EFI Development work and to look for other options. Unfortunately,
people who also want to boot regular OSes on their EFI BIOSes (besides
their own OSes which they want to convert to pure EFI) suffer because
regular OSes (at least Ubuntu) have chosen Grub 2 as their platform,
and a lot of companies out their do wish to run Ubuntu in a VM. Some
of my clients wish to develop certain EFI applications or run time OS
applications using EFI, for which they have chosen Virtual Machines as
their development platforms and wish to boot to Ubuntu on EFI on qemu.
Without KVM, the guest is really not usable as it is very very slow.
They do have their own BIOS ports and expose certain vendor specific
Run Time services to use and expose to the users through the custom
apps.

Let me see if I can root cause the bug (err, workaround/issue) myself.
I do need to make it work for the client as it is their requirement to
boot a Linux OS in a VM on pure EFI world, so practically it is an
issue whether we as a community choose to acknowledge it or not. As of
now, KVM does execute all other x64 bit code successfully (including
the entire 64-bit kernel), so I would put a little bit more faith on
KVM. Let me see why I crash using kvm on qemu-kvm-0.13.0. My host
kernel is 2.6.32 but that should not matter because I have updated my
kvm-kmod for that kernel anyway. Am compiling a new kernel to see if
the issue still exists for 2.6.36 kernel.

BTW, when you say you loaded Grub2, what does that mean? Does it mean
you were able to boot to the OS as well? Or just see the Grub menu
screen or command prompt? I am just curious what works with 0.12.5 and
I can try to put my Ubuntu DVD image as well to see if I can match
what you have. Are there any command line parameters I can pass to the
EFI Grub2 boot loader when I invoke it manually from the EFI Shell, to
see any more information about the crash? Also, I haven't yet fully
understood how to enable more debug (EFI BIOS dumps all debug I want
on the serial port) from within the boot loader if I build it myself,
any pointers on that will be useful.

PS: I would still appreciate if I can ask questions on this mailing
list while I debug this issue, and I can get some help where I am
blocked.

Thanks,
Adhyas

> KVM like any kind of acceleration is imprecise. Because of it results of
> testing under kvm not always reflect the real state of things. For
> testing bootloader capabilities speed doesn't matter. When testing
> userspace firmware shouldn't matter and if you boot using
> coreboot-on-qemu+grub or grub-as-qemu-firmware you can check for
> firmware independance (you need to boot in graphics mode).
> EFI is only a pain. While it's important to check that GRUB works with
> it on real machines and faithful emulators, there is really no point in
> using it when you don't need to.
> It's better to just use SeaBIOS with qemu if you need to use Ubuntu in VM=
.
> This being said I was able to load Linux amd64 on kvm 0.12.5 using
> 64-bit tianocore and 1.99~beta0 GRUB on Intel(R) Core(TM) i5 CPU =A0 =A0 =
=A0 M
> 540 =A0@ 2.53GHz.
> While if someone figures it out and offers a sane workaround (not a
> "fix", it's not our bug, but inherent disadvantage of kvm) it can be
> accepted, there is no point in spending time on it
>

