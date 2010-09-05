Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Os4Xl-00049g-0x
	for mharc-grub-devel@gnu.org; Sat, 04 Sep 2010 22:01:17 -0400
Received: from [140.186.70.92] (port=59950 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Os4XY-0003oN-Tv
	for grub-devel@gnu.org; Sat, 04 Sep 2010 22:01:14 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <johnlumby@hotmail.com>) id 1Os4Jk-000365-M7
	for grub-devel@gnu.org; Sat, 04 Sep 2010 21:46:49 -0400
Received: from col0-omc3-s3.col0.hotmail.com ([65.55.34.141]:23918)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <johnlumby@hotmail.com>) id 1Os4Jk-00035R-HN
	for grub-devel@gnu.org; Sat, 04 Sep 2010 21:46:48 -0400
Received: from COL116-W63 ([65.55.34.135]) by col0-omc3-s3.col0.hotmail.com
	with Microsoft SMTPSVC(6.0.3790.4675); 
	Sat, 4 Sep 2010 18:46:44 -0700
Message-ID: <COL116-W63FC04AC32315B7868B7F7A38F0@phx.gbl>
X-Originating-IP: [70.31.50.200]
From: John Lumby <johnlumby@hotmail.com>
To: grub-devel maillist <grub-devel@gnu.org>
Date: Sat, 4 Sep 2010 21:46:44 -0400
Importance: Normal
In-Reply-To: <COL116-W30DAD064355ED8C98F70D1A38B0@phx.gbl>
References: <COL116-W30DAD064355ED8C98F70D1A38B0@phx.gbl>
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
MIME-Version: 1.0
X-OriginalArrivalTime: 05 Sep 2010 01:46:44.0461 (UTC)
	FILETIME=[31D171D0:01CB4C9C]
X-detected-operating-system: by eggs.gnu.org: Windows 2000 SP4, XP SP1+
Subject: RE: status of grub netboot in GRUB2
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
X-List-Received-Date: Sun, 05 Sep 2010 02:01:14 -0000


Ian Turner wrote:

> What happens when you load GRUB from media and then load the pxe module?

Well=2C=A0 I don't yet know=2C=A0 as I've not been able to build a bootable=
 floppy image.
This is 1.98=2C=A0 installed with --prefix=3D/usr/grub2 to avoid=20
clashing with my production grub1 and I try this

=A0/usr/grub2/sbin/grub-install --root-directory=3D/mnt/dkt fd0

where I created a device map:

cat /mnt/dkt/boot/device.map
(fd0)=A0=A0=A0=A0 /dev/sdc

but the grub_install fails and a bash -x of it reveals=2C=A0 near the end=
=2C

/usr/grub2/sbin/grub-setup --directory=3D/mnt/dkt/boot/grub --device-map=3D=
/mnt/dkt/boot/grub/device.map fd0
Invalid device `fd0'.

I copied my grub_install command exactly (other than the explicit path of t=
he script) from the one shown in

http://www.gnu.org/software/grub/manual/html_node/Installing-GRUB-using-gru=
b_002dinstall.html#Installing-GRUB-using-grub_002dinstall

In particular the device name of fd0.

Also the bash -x trace shows that elsewhere in the grub_install script=2C i=
t did use my devicemap and did map fd0 to /dev/sdc (and in fact built a lot=
 of files on the diskette).=A0 But not bootable!

Can anyone help me build the bootable floppy?=A0=A0=A0 Or does it have to b=
e a CD?=A0=A0 Or is there some other way I can try out your suggestion?

> Do you get access to the PXE filesystem?
> I think you can even specify the tftp server to use by ...

 John

 		 	   		  =

