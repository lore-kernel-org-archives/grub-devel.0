Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KLIG1-0003ut-OB
	for mharc-grub-devel@gnu.org; Tue, 22 Jul 2008 09:50:25 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KLIG0-0003uW-OH
	for grub-devel@gnu.org; Tue, 22 Jul 2008 09:50:24 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KLIFy-0003td-S4
	for grub-devel@gnu.org; Tue, 22 Jul 2008 09:50:23 -0400
Received: from [199.232.76.173] (port=57768 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KLIFy-0003tW-KH
	for grub-devel@gnu.org; Tue, 22 Jul 2008 09:50:22 -0400
Received: from c60.cesmail.net ([216.154.195.49]:24431)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_ARCFOUR_SHA1:16)
	(Exim 4.60) (envelope-from <proski@gnu.org>) id 1KLIFy-0002LG-3P
	for grub-devel@gnu.org; Tue, 22 Jul 2008 09:50:22 -0400
Received: from unknown (HELO epsilon2) ([192.168.1.60])
	by c60.cesmail.net with ESMTP; 22 Jul 2008 09:50:21 -0400
Received: from static-72-92-88-10.phlapa.fios.verizon.net
	(static-72-92-88-10.phlapa.fios.verizon.net [72.92.88.10]) by
	webmail.spamcop.net (Horde MIME library) with HTTP; Tue, 22 Jul 2008
	09:50:21 -0400
Message-ID: <20080722095021.p15u40gtyc88csco-cebfxv@webmail.spamcop.net>
Date: Tue, 22 Jul 2008 09:50:21 -0400
From: Pavel Roskin <proski@gnu.org>
To: grub-devel@gnu.org
References: <20080722133416.GB5524@archvile>
In-Reply-To: <20080722133416.GB5524@archvile>
MIME-Version: 1.0
Content-Type: text/plain;
	charset=ISO-8859-1;
	DelSp="Yes";
	format="flowed"
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
User-Agent: Internet Messaging Program (IMP) H3 (4.1.4)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: Issue with boot != root and chainloading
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
X-List-Received-Date: Tue, 22 Jul 2008 13:50:25 -0000

Quoting Andy Kittner <andkit@gmx.de>:

> Everything went smooth, however after rebooting I get dropped in rescue
> mode with this message: "unknown device fd1,5"

Please check your /boot/grub/device.map.  You may need to remove it =20
and let grub-install regenerate it.  It would be great if you post it =20
here, before and after it's regenerated.

I've seen that fd1 somewhere, but I don't remember where.  I guess =20
GRUB just defaults to that value if it cannot figure out the real =20
device number of the root device.

If you check the archives, you'll see that your message is greatly timed :-)

I wish we could ditch device.map completely.  However, I'll try to =20
find a less radical solution for your problem.  Whether it works or =20
not, it will give us insight into the real live failures of =20
cross-drive installs.

> Now for my second problem:
> If I try to chainload grub legacy on another partition it just hangs
> after printing "GRUB ". The command I used to do this was:
>    chainloader (hd0,5)+1

Maybe the installation is broken?

> Chainloading my windows partition using:
>    chainloader (hd0,1)+1
> has a similar result, namely a blank screen with a blinking cursor.

There is still a chance that something is broken on those partitions, =20
but please try reinstalling grub with the new device.map.

--=20
Regards,
Pavel Roskin


