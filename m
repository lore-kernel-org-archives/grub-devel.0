Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NUNu1-00061F-0r
	for mharc-grub-devel@gnu.org; Mon, 11 Jan 2010 12:18:05 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NUNty-0005yi-JL
	for grub-devel@gnu.org; Mon, 11 Jan 2010 12:18:02 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NUNtt-0005sA-P1
	for grub-devel@gnu.org; Mon, 11 Jan 2010 12:18:02 -0500
Received: from [199.232.76.173] (port=57957 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NUNtt-0005ru-KL
	for grub-devel@gnu.org; Mon, 11 Jan 2010 12:17:57 -0500
Received: from mail-bw0-f215.google.com ([209.85.218.215]:56681)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <daire.byrne@gmail.com>) id 1NUNtt-0007Im-0s
	for grub-devel@gnu.org; Mon, 11 Jan 2010 12:17:57 -0500
Received: by bwz7 with SMTP id 7so15016274bwz.26
	for <grub-devel@gnu.org>; Mon, 11 Jan 2010 09:17:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=N4Yfd/stjGC4Bn8SJXrmID4AmGQh57/HhNOO9fudcwk=;
	b=Jc9q2h/YHTxf9NaVZRdc7y0X7UJKM9Aq64q2ooJHUZJ2OxMOPbnHR6U7WvPYNgO+Nh
	7Pq3Wwt72T6jsUF6zxkBFwnOdXSQYvgySkBTyFHv0i0Vuo2Dr4Kdfpsfuvp0Zz8P2yDV
	2bCYXQ/vos4RlEk32MjaTXA2rJPaaZbtCu2SE=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=Az3hHKJgtO1WWPmBwT2J7d/kSBmqOwc2fXiAJ7iValYDiHTJtbxu697p7+BqyayEb2
	8nQUOoulB6AN/9zgyWoYYXiC+0cKu2wb2mJtUwKMMhC3+iNDLXY8beaRo1bOj3htcz/y
	/w04rs9TV0ATzJdCgnbuya/GouxuUYBb0XdYg=
MIME-Version: 1.0
Received: by 10.204.2.196 with SMTP id 4mr2189039bkk.7.1263230274280; Mon, 11 
	Jan 2010 09:17:54 -0800 (PST)
In-Reply-To: <131780341001050915g6025cca3m60b433d168c8b3bc@mail.gmail.com>
References: <131780341001050857t6794b2a5o18be810f5bc30d11@mail.gmail.com>
	<131780341001050915g6025cca3m60b433d168c8b3bc@mail.gmail.com>
Date: Mon, 11 Jan 2010 17:17:54 +0000
Message-ID: <131780341001110917i110752f5s9327165d2f38aa9a@mail.gmail.com>
From: Daire Byrne <daire.byrne@gmail.com>
To: grub-devel@gnu.org
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: EFI boot problem with MBP 5,4
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 11 Jan 2010 17:18:02 -0000

Robert,

On Tue, Jan 5, 2010 at 5:15 PM, Daire Byrne <daire.byrne@gmail.com> wrote:
>> It looks like recent kernels (namely 2.6.31 and 2.6.32) can't find the
>> initrd when booting from grub (efi) on a macbook pro 5,4 giving the
>> error:
>>
>> =A0RAMDISK: Couldn't find valid RAM disk image starting at 0.
>>
>> The 2.6.30 kernel does not seem to suffer from this so something must
>> have changed in 2.6.31+. I also tested all three kernels on a MBP4,1
>> and they all boot fine from grub - they find and load the initrd. In all
>> cases the grub.cfg and initrd remained the same and only the kernel
>> was changed. This could be a kernel issue but the fact that they all
>> boot on a MBP4,1 makes me think it is a EFI1.1 vs EFI 2.0 thing.
>>
>> As an aside I can get the nvidia module working with MBP5,4+2.6.30 but
>> a MBP4,1+2.6.30 can't find the vbios. Is this a known thing and is
>> there a possible fix for it?
>>
>
>Perhaps you could run a regression test (aka bisect) on Linux source?  Thi=
s
>would help us figure out the problem (whether it's a bug in Linux, in GRUB
>or in your firmware).

I haven't yet had time to dig into this deeper and do the required
bisect work yet but when searching for similar reports I did find a
report about elilo not being able to boot since kernel 2.6.30.

  http://bugzilla.kernel.org/show_bug.cgi?id=3D14658
  http://marc.info/?l=3Dlinux-kernel&m=3D125951310317648&w=3D4

It doesn't look like the proposed patch actually fixed the issue.
Either way that patch is now in 2.6.32 and yet it does not resolve the
ramdisk loading error on my MPB5,4 (btw I'm using a 64bit kernel +
EFI). I will try and do the bisect investigation but I'm still quite
new to git+kernel.org repos so it may take me some time. Because
2.6.32 boots on a MBP4,1 I assume that there is something in 2.6.31+
that does not like newer 64bit EFI Mac firmwares.

Daire


