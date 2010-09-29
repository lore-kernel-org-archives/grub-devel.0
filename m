Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1P0kBh-0003NN-0E
	for mharc-grub-devel@gnu.org; Tue, 28 Sep 2010 20:06:21 -0400
Received: from [140.186.70.92] (port=41253 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1P0kBe-0003MZ-H1
	for grub-devel@gnu.org; Tue, 28 Sep 2010 20:06:19 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <seth.goldberg@oracle.com>) id 1P0kBd-0002oN-1K
	for grub-devel@gnu.org; Tue, 28 Sep 2010 20:06:18 -0400
Received: from rcsinet10.oracle.com ([148.87.113.121]:45344)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <seth.goldberg@oracle.com>) id 1P0kBc-0002oE-Sg
	for grub-devel@gnu.org; Tue, 28 Sep 2010 20:06:17 -0400
Received: from acsinet15.oracle.com (acsinet15.oracle.com [141.146.126.227])
	by rcsinet10.oracle.com (Switch-3.4.2/Switch-3.4.2) with ESMTP id
	o8T06CLx023813
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=OK)
	for <grub-devel@gnu.org>; Wed, 29 Sep 2010 00:06:13 GMT
Received: from acsmt355.oracle.com (acsmt355.oracle.com [141.146.40.155])
	by acsinet15.oracle.com (Switch-3.4.2/Switch-3.4.1) with ESMTP id
	o8SB1gaP009483
	for <grub-devel@gnu.org>; Wed, 29 Sep 2010 00:06:11 GMT
Received: from abhmt005.oracle.com by acsmt355.oracle.com
	with ESMTP id 638831841285718735; Tue, 28 Sep 2010 17:05:35 -0700
Received: from [192.168.2.2] (/71.254.183.228)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Tue, 28 Sep 2010 17:05:35 -0700
Message-Id: <80C7B248-73DB-4536-9662-C90754993CDB@oracle.com>
From: Seth Goldberg <seth.goldberg@oracle.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
In-Reply-To: <E1P0isv-0007VN-00.idv1985-mail-ru@f134.mail.ru>
Content-Type: text/plain;
	charset=us-ascii
Content-Transfer-Encoding: quoted-printable
X-Mailer: iPad Mail (7B405)
Mime-Version: 1.0 (iPad Mail 7B405)
Date: Tue, 28 Sep 2010 17:06:07 -0700
References: <E1P0isv-0007VN-00.idv1985-mail-ru@f134.mail.ru>
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: Several ideas about grub2.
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
X-List-Received-Date: Wed, 29 Sep 2010 00:06:19 -0000


On Sep 28, 2010, at 3:42 PM, Dmitry Ilyin <idv1985@mail.ru> wrote:

> 1. Implementation of some progress bar for file reading
>=20
> Loading files from slow flash or network can sometimes take up to =
several minutes (Linux initramfs could=20
> be about 100Mb). And i'm thinking about some progress meter for file =
loading. It could be print dot per=20
> megabyte, percent or 34/76Mb style or like this |#######------------|.
> Looks like it should be build into grub_disk_read procedue in =
kern/disk.c or grub_file_read in kern/file.c
> Maybe you could give me some hints about best way to do this.


  Yes!  This is some thing we added to Legacy GRUB in Solaris and it's =
something sorely missing-- along with hooks for display of a bar graph =
in the theme subsystem.

  --S



>=20
> 2. Basic text editor
>=20
> Is it possible to make basic text editor as grub2 module. I'm looking =
at "ed"=20
> http://www.gnu.org/fun/jokes/ed.msg.html It will be very usefull to =
edit text files (grub.cfg for example)=20
> without booting os. Or there is no write support in filesystem =
drivers? Maybe hex editor?
>=20
> 3. Installing on loop devices
>=20
> grub-install fails to work on loop devices. Partition detection =
doesn't work on loop devices, but you can=20
> use kpartx. For example we have /dev/loop0, using fdisk we create 2 =
partitions on this image, kpartx -a=20
> /dev/loop0 will map partitions to /dev/mapper/loop0p1 and =
/dev/mapper/loop0p2 which you can format and=20
> mount, but grub-install will fail (there is no bios drives for them?).
> No kernel partition detecion for loop devices is serious problem. Why =
kernel cannot create /dev/loop0p1=20
> and /dev/loop0p2 like with real hdds? FreeBSD's md's doesn't have this =
problem and work like normal disks=20
> with partitions. But this is not related to grub.
> What is the best way to fix installing on loop devices? Fixing =
grub-probe or grub-install to not using=20
> grub-probe when it cannot work and hardcode (hd0) prefix for loop =
devices?
>=20
> Using grub-mkimage and grub-setup manually works.
>=20
>=20
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel

