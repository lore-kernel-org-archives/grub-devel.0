Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1YNg7x-0005rQ-0n
	for mharc-grub-devel@gnu.org; Tue, 17 Feb 2015 06:15:41 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:45525)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <n.movahedi67@gmail.com>) id 1YNg7u-0005qe-G1
	for grub-devel@gnu.org; Tue, 17 Feb 2015 06:15:39 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <n.movahedi67@gmail.com>) id 1YNg7p-0000Np-Ap
	for grub-devel@gnu.org; Tue, 17 Feb 2015 06:15:38 -0500
Received: from mail-lb0-f177.google.com ([209.85.217.177]:44387)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <n.movahedi67@gmail.com>) id 1YNg7p-0000Nh-42
	for grub-devel@gnu.org; Tue, 17 Feb 2015 06:15:33 -0500
Received: by lbiz12 with SMTP id z12so3769657lbi.11
	for <grub-devel@gnu.org>; Tue, 17 Feb 2015 03:15:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type; bh=EYE6aij//8rWWO3jGYV9dBg4/8tkvKwQ1x0odU8/Dlk=;
	b=N7wWPoFeR/ZX/pbI7R/3ufbgmbNkMS5LJLEgwnYC6SYrozlcs1loaGcAECqgqpPl5e
	Z0xYzmFKhfvN+Y3ZU+3i7ehSw26e4JL+q3rA43KK3pKYOrPEli/3qEbI/x2P1Pjl5yG2
	QVyn1qurgaKd9ONfeSZr7HP+ZEOEiB55LqnfVJE0sMtPunsvWbEtU8Uk2JZAiWzPyUWk
	IBmcc+8jKpLciEpm/uPOa6FQhJ1Jgmi3k0fUQDzvEx7o46h0t333x4xqUrHHA9EKHN1n
	Zk9Wu/B1XfFrnissUUhEM4d2T7rLX6kQZSaGkT8IWOoKDz1mnF6lcPpxaEfcEs55URj3
	7rLA==
MIME-Version: 1.0
X-Received: by 10.152.178.197 with SMTP id da5mr27569371lac.87.1424171732203; 
	Tue, 17 Feb 2015 03:15:32 -0800 (PST)
Received: by 10.112.155.8 with HTTP; Tue, 17 Feb 2015 03:15:32 -0800 (PST)
In-Reply-To: <CAECFOTh2joVVh9MOM7Bp1xjNW5RuM8XoZhz7W=FiKYNF2Xoycg@mail.gmail.com>
References: <CAECFOThbwH4W2jx+RJ6KNt7ZBStKYD3WZ9+-5SqPLyw4iFibRQ@mail.gmail.com>
	<CAA91j0UH74DtpCzaK5ruKHo9knKM_8Dr7ZEavYC5mhNH8kCfhw@mail.gmail.com>
	<CAECFOTh2joVVh9MOM7Bp1xjNW5RuM8XoZhz7W=FiKYNF2Xoycg@mail.gmail.com>
Date: Tue, 17 Feb 2015 14:45:32 +0330
Message-ID: <CAECFOThuLTL1w+3HU+DELin1ZY=YiBhKrKybc6QmTGmzqHxv8w@mail.gmail.com>
Subject: Re: How to hook bios function?!
From: Navid Movahedi <n.movahedi67@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=001a11340c68327c15050f46d2d8
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 209.85.217.177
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
X-List-Received-Date: Tue, 17 Feb 2015 11:15:39 -0000

--001a11340c68327c15050f46d2d8
Content-Type: text/plain; charset=UTF-8

I found function grub_disk_read in include/grub/disk.h that is implemented
in grub-core/kern/disk.c . If i add my decryption algorithm to this
function, Does this modified function do the job after chainload to windows
boot manager?

On Tue, Feb 17, 2015 at 2:17 PM, Navid Movahedi <n.movahedi67@gmail.com>
wrote:

> Thanks Andrei
>
> I have systems with windows partition encrypted and i want to patch grub2
> to boot windows from this partition. as you know in order to boot windows,
> bootmgr and winload use int 0x13 to load windows kernel from disk, so i
> need to hook interrupt 0x13 to decrypt disk on the fly.
>
> Another question: After the bios hooking is done i need to do this process
> for UEFI, Does grub2 support UEFI disk routines hooking? and How?
>

--001a11340c68327c15050f46d2d8
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">I found function grub_disk_read in=C2=A0include/grub/disk.=
h that is implemented in grub-core/kern/disk.c . If i add my decryption alg=
orithm to this function, Does this modified function do the job after chain=
load to windows boot manager?</div><div class=3D"gmail_extra"><br><div clas=
s=3D"gmail_quote">On Tue, Feb 17, 2015 at 2:17 PM, Navid Movahedi <span dir=
=3D"ltr">&lt;<a href=3D"mailto:n.movahedi67@gmail.com" target=3D"_blank">n.=
movahedi67@gmail.com</a>&gt;</span> wrote:<br><blockquote class=3D"gmail_qu=
ote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex=
"><div dir=3D"ltr">Thanks Andrei<div><br><div>I have systems with windows p=
artition encrypted and i want to patch grub2 to boot windows from this part=
ition. as you know in order to boot windows, bootmgr and winload use int 0x=
13 to load windows kernel from disk, so i need to hook interrupt 0x13 to de=
crypt disk on the fly.=C2=A0</div><div><br></div><div>Another question: Aft=
er the bios hooking is done i need to do this process for UEFI, Does grub2 =
support UEFI disk routines hooking? and How?=C2=A0</div></div></div>
</blockquote></div><br></div>

--001a11340c68327c15050f46d2d8--

