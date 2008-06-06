Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1K4VAI-000229-JO
	for mharc-grub-devel@gnu.org; Fri, 06 Jun 2008 02:11:06 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1K4VAH-00021P-5U
	for grub-devel@gnu.org; Fri, 06 Jun 2008 02:11:05 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1K4VAF-00020r-F9
	for grub-devel@gnu.org; Fri, 06 Jun 2008 02:11:04 -0400
Received: from [199.232.76.173] (port=52570 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1K4VAF-00020o-Cr
	for grub-devel@gnu.org; Fri, 06 Jun 2008 02:11:03 -0400
Received: from c60.cesmail.net ([216.154.195.49]:29623)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_ARCFOUR_SHA1:16)
	(Exim 4.60) (envelope-from <proski@gnu.org>) id 1K4VAF-00047E-3q
	for grub-devel@gnu.org; Fri, 06 Jun 2008 02:11:03 -0400
Received: from unknown (HELO delta2) ([192.168.1.50])
	by c60.cesmail.net with ESMTP; 06 Jun 2008 02:11:01 -0400
Received: from c-76-98-11-151.hsd1.pa.comcast.net
	(c-76-98-11-151.hsd1.pa.comcast.net [76.98.11.151]) by
	webmail.spamcop.net
	(Horde MIME library) with HTTP; Fri, 06 Jun 2008 02:11:01 -0400
Message-ID: <20080606021101.swp2mg5r8kksk0kw-cebfxv@webmail.spamcop.net>
Date: Fri, 06 Jun 2008 02:11:01 -0400
From: Pavel Roskin <proski@gnu.org>
To: The development of GRUB 2 <grub-devel@gnu.org>, Colin D Bennett
	<colin@gibibit.com>
References: <20080605224516.5f0eae02@gibibit.com>
In-Reply-To: <20080605224516.5f0eae02@gibibit.com>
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
Cc: 
Subject: Re: Installing GRUB 2 on a CompactFlash card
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
X-List-Received-Date: Fri, 06 Jun 2008 06:11:05 -0000

Quoting Colin D Bennett <colin@gibibit.com>:

> If I create one partition on the CF card, for GRUB, I assume I should
> set up my grub.cfg to refer to it as (hd0,1) since this will only be
> used on the TARGET SYSTEM, right?

I suggest that you use the current GRUB from CVS and use UUID to refer =20
to any drives.  update-grub will generate the new style grub.cfg, but =20
be sure to back up your current grub.cfg in case it gets overwritten.

> Then on my development workstation I will do:
>    grub-install /dev/sdc
>
> But will this affect my development workstation's "/boot" ?

I don't think current GRUB will allow you to do that, but if =20
cross-device installs were supported, it would indeed overwrite =20
/boot/grub

> I want to
> install only to my CompactFlash card; is this possible without messing
> with my dev machine's filesystem?

Yes, I did it several times.

> If I have /dev/sdc1 (the CF card's partition) mounted
> at /media/grubtest, can I just do
>    grub-install --root-directory=3D/media/grubtest /dev/sdc

Yes, that should work.

In case you are not sure if the system boot was affected, I suggest =20
that you reinstall grub on your hard drive the way it was installed =20
before attempting a reboot.  Also make the rescue image with =20
grub-mkrescue, write it to a CD and keep it handy in case you need to =20
recover anything.

--=20
Regards,
Pavel Roskin


