Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1FcNSU-0007wJ-LN
	for mharc-grub-devel@gnu.org; Sat, 06 May 2006 10:08:34 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1FcNST-0007vi-9V
	for grub-devel@gnu.org; Sat, 06 May 2006 10:08:33 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1FcNSR-0007uj-1R
	for grub-devel@gnu.org; Sat, 06 May 2006 10:08:32 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1FcNSQ-0007ua-Qm
	for grub-devel@gnu.org; Sat, 06 May 2006 10:08:30 -0400
Received: from [157.24.2.30] (helo=smtp1.cc.lut.fi)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1FcNSp-0003aX-2I
	for grub-devel@gnu.org; Sat, 06 May 2006 10:08:55 -0400
Received: from localhost (smtp1 [127.0.0.1])
	by smtp1.cc.lut.fi (Postfix) with ESMTP id 3A9DB70282
	for <grub-devel@gnu.org>; Sat,  6 May 2006 17:08:27 +0300 (EEST)
Received: from smtp1.cc.lut.fi ([127.0.0.1])
	by localhost (smtp1.cc.lut.fi [127.0.0.1]) (amavisd-new, port 10024)
	with ESMTP id 02749-03 for <grub-devel@gnu.org>;
	Sat,  6 May 2006 17:08:26 +0300 (EEST)
Received: from [192.168.1.100] (lk4-a-4-1.lnet.lut.fi [157.24.102.107])
	by smtp1.cc.lut.fi (Postfix) with ESMTP id E8BD270092
	for <grub-devel@gnu.org>; Sat,  6 May 2006 17:08:26 +0300 (EEST)
Message-ID: <445CADE5.7010300@nic.fi>
Date: Sat, 06 May 2006 17:08:37 +0300
From: =?ISO-8859-1?Q?Vesa_J=E4=E4skel=E4inen?= <chaac@nic.fi>
User-Agent: Thunderbird 1.5.0.2 (Windows/20060308)
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <445CA646.7010704@imperial.ac.uk>
In-Reply-To: <445CA646.7010704@imperial.ac.uk>
X-Enigmail-Version: 0.94.0.0
Content-Type: text/plain; charset=ISO-8859-1
X-Virus-Scanned: by lut.fi
Content-Transfer-Encoding: quoted-printable
Subject: Re: pci support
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
X-List-Received-Date: Sat, 06 May 2006 14:08:33 -0000

vincent guffens wrote:
> Hi!
>=20
> I was wondering if there was still an interest in pci support as
> discussed previously. That is a general interface exported by a module
> such as

Yes there is, in example PCI support would be enable usage of more ATA
Controllers than legacy ports support. PCI device enumeration could be
used to scan for ports to access those other controllers in system.

> If so, I can prepare a separated patch for it and prepare the changelog=
.
>=20
> Cheers,
>=20
> --
>     Vincent Guffens

Please do :).

Thanks,
Vesa J=E4=E4skel=E4inen


