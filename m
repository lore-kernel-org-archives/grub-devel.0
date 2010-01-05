Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NSEry-0005IS-KX
	for mharc-grub-devel@gnu.org; Tue, 05 Jan 2010 14:15:06 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NSErx-0005Hv-4C
	for grub-devel@gnu.org; Tue, 05 Jan 2010 14:15:05 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NSErr-0005FR-6V
	for grub-devel@gnu.org; Tue, 05 Jan 2010 14:15:03 -0500
Received: from [199.232.76.173] (port=53448 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NSErr-0005FK-1B
	for grub-devel@gnu.org; Tue, 05 Jan 2010 14:14:59 -0500
Received: from mx20.gnu.org ([199.232.41.8]:34842)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <daire.byrne@gmail.com>)
	id 1NSErq-0005jb-O7
	for grub-devel@gnu.org; Tue, 05 Jan 2010 14:14:58 -0500
Received: from mail-bw0-f215.google.com ([209.85.218.215])
	by mx20.gnu.org with esmtp (Exim 4.60)
	(envelope-from <daire.byrne@gmail.com>) id 1NSCzo-00037d-5s
	for grub-devel@gnu.org; Tue, 05 Jan 2010 12:15:04 -0500
Received: by bwz7 with SMTP id 7so11269916bwz.26
	for <grub-devel@gnu.org>; Tue, 05 Jan 2010 09:15:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type;
	bh=PnAURC6aHvf7OA/hDnPcTuPItd4K/VoA8VX7OfIIRAo=;
	b=q2/nt2CSp6/6ChzD8WmEGmF8AnrpjR05TzMYk2Ic76p0iyGfVd5RxVZL8SwJjYQRVV
	j9NylZ3fQNytYhBuUzACSkTurOHcuUGx7sMNMh6GwZl7RCips/hWyELUxIqF6gKcyCse
	dyPkRkh1A3o2VYmIRNBTDsN7S0anuuchTRo7Y=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=K3CvoNk5mhdXA19sR0TJm2JkppQJGntM4HQitxBvksjXkHi1z7mz9xlRTlw/uRbQTK
	QvGnfAJnFzcLUClWqI9li6f2aETxFUU3HrcUMlciDBPmVGAcfZxEc2/H5vHh7/HY8hIr
	0LL4kP0MzTi/cfOU1YMdNtxBDnB5CAt4wQDhk=
MIME-Version: 1.0
Received: by 10.204.48.144 with SMTP id r16mr1527270bkf.170.1262711702251; 
	Tue, 05 Jan 2010 09:15:02 -0800 (PST)
In-Reply-To: <131780341001050857t6794b2a5o18be810f5bc30d11@mail.gmail.com>
References: <131780341001050857t6794b2a5o18be810f5bc30d11@mail.gmail.com>
Date: Tue, 5 Jan 2010 17:15:02 +0000
Message-ID: <131780341001050915g6025cca3m60b433d168c8b3bc@mail.gmail.com>
From: Daire Byrne <daire.byrne@gmail.com>
To: grub-devel@gnu.org
Content-Type: text/plain; charset=ISO-8859-1
X-detected-operating-system: by mx20.gnu.org: GNU/Linux 2.6 (newer, 2)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6,
	seldom 2.4 (older, 4)
Subject: EFI boot problem with MBP 5,4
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
X-List-Received-Date: Tue, 05 Jan 2010 19:15:05 -0000

Hi,

It looks like recent kernels (namely 2.6.31 and 2.6.32) can't find the
initrd when booting from grub (efi) on a macbook pro 5,4 giving the
error:

  RAMDISK: Couldn't find valid RAM disk image starting at 0.

The 2.6.30 kernel does not seem to suffer from this so something must
have changed in 2.6.31+. I also tested all three kernels on a MBP4,1
and they all boot fine from grub - they find and load the initrd. In all
cases the grub.cfg and initrd remained the same and only the kernel
was changed. This could be a kernel issue but the fact that they all
boot on a MBP4,1 makes me think it is a EFI1.1 vs EFI 2.0 thing.

As an aside I can get the nvidia module working with MBP5,4+2.6.30 but
a MBP4,1+2.6.30 can't find the vbios. Is this a known thing and is
there a possible fix for it?

Thanks,

Daire


