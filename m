Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Lmh7M-0001mZ-GN
	for mharc-grub-devel@gnu.org; Thu, 26 Mar 2009 00:23:00 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Lmh7K-0001mB-OP
	for grub-devel@gnu.org; Thu, 26 Mar 2009 00:22:58 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Lmh7G-0001lc-5k
	for grub-devel@gnu.org; Thu, 26 Mar 2009 00:22:58 -0400
Received: from [199.232.76.173] (port=60147 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Lmh7F-0001lZ-Sg
	for grub-devel@gnu.org; Thu, 26 Mar 2009 00:22:53 -0400
Received: from c60.cesmail.net ([216.154.195.49]:44105)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_ARCFOUR_SHA1:16)
	(Exim 4.60) (envelope-from <proski@gnu.org>) id 1Lmh7F-0007MD-JF
	for grub-devel@gnu.org; Thu, 26 Mar 2009 00:22:53 -0400
Received: from unknown (HELO epsilon2) ([192.168.1.60])
	by c60.cesmail.net with ESMTP; 26 Mar 2009 00:22:52 -0400
Received: from c-69-141-194-35.hsd1.pa.comcast.net
	(c-69-141-194-35.hsd1.pa.comcast.net [69.141.194.35]) by
	webmail.spamcop.net (Horde MIME library) with HTTP; Thu, 26 Mar 2009
	00:22:52 -0400
Message-ID: <20090326002252.7xn4bodqu8gk4koc-cebfxv@webmail.spamcop.net>
Date: Thu, 26 Mar 2009 00:22:52 -0400
From: Pavel Roskin <proski@gnu.org>
To: grub-devel@gnu.org
References: <49CAB717.2030900@freenet.de>
In-Reply-To: <49CAB717.2030900@freenet.de>
MIME-Version: 1.0
Content-Type: text/plain;
	charset=UTF-8;
	DelSp="Yes";
	format="flowed"
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
User-Agent: Internet Messaging Program (IMP) H3 (4.1.4)
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: grub2 vs. kexec
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 26 Mar 2009 04:22:58 -0000

Quoting Michael Reichenbach <michael_reichenbach@freenet.de>:

> With great interrest I was reading http://grub.enbug.org/GSoC/Ideas2009
> the new ideas sound really innovative.
>
> I see two possible approaches to implement such features. Either
> - doing it the GRUB2 way or
> - loading a linux kernel (which supports already all the stuff), loading
> the needed drivers (bluetooth for menu, wlan and tcp/ip for network
> booting) and use kexec to boot the the new kernel
>
> I mean you are going to implement almost a complete operating system
> again for booting another operating system. At the same time there is
> already a complete operating system (linux) which is also able to boot
> another operating system (kexec).
>
> What is the advantage of the GRUB2 way?

The advantage of the GRUB2 way is that GRUB2 exists already.  I'm not =20
aware of a Linux based bootloader.  It's not just a kernel.  You'll =20
need a minimal loader for the kernel, some userspace for the menus, =20
scripts for modifying connfiguation files.

A Linux based bootloader could compete against GRUB2 for certain =20
tasks.  Perhaps it would be bigger and slower, but with more features. =20
  I'm not sure Linux kernel developers would be enthusiastic about =20
kexec support for Multiboot and FreeBSD kernels, but maybe it can be =20
done in userspace.

If you want a Linux based bootloader, make one.

--=20
Regards,
Pavel Roskin


