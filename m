Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OsKkC-000186-MV
	for mharc-grub-devel@gnu.org; Sun, 05 Sep 2010 15:19:12 -0400
Received: from [140.186.70.92] (port=48519 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OsKkA-00016w-9w
	for grub-devel@gnu.org; Sun, 05 Sep 2010 15:19:11 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <johnlumby@hotmail.com>) id 1OsKk4-0008IQ-EI
	for grub-devel@gnu.org; Sun, 05 Sep 2010 15:19:10 -0400
Received: from col0-omc3-s11.col0.hotmail.com ([65.55.34.149]:45883)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <johnlumby@hotmail.com>) id 1OsKk4-0008IL-Ac
	for grub-devel@gnu.org; Sun, 05 Sep 2010 15:19:04 -0400
Received: from COL116-W27 ([65.55.34.136]) by col0-omc3-s11.col0.hotmail.com
	with Microsoft SMTPSVC(6.0.3790.4675); 
	Sun, 5 Sep 2010 12:19:03 -0700
Message-ID: <COL116-W27F05F0A1C808D0C627C9BA38F0@phx.gbl>
X-Originating-IP: [174.89.120.92]
From: John Lumby <johnlumby@hotmail.com>
To: grub-devel maillist <grub-devel@gnu.org>
Date: Sun, 5 Sep 2010 15:19:03 -0400
Importance: Normal
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
MIME-Version: 1.0
X-OriginalArrivalTime: 05 Sep 2010 19:19:03.0543 (UTC)
	FILETIME=[33A4C870:01CB4D2F]
X-detected-operating-system: by eggs.gnu.org: Windows 2000 SP4, XP SP1+
Subject: Re: status of grub netboot in GRUB2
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
X-List-Received-Date: Sun, 05 Sep 2010 19:19:11 -0000


Vladimir Serbinenko wrote:
>>
>> but the grub_install fails and a bash -x of it reveals=2C=A0 near the en=
d=2C
>>
>> /usr/grub2/sbin/grub-setup --directory=3D/mnt/dkt/boot/grub=20
>> --device-map=3D/mnt/dkt/boot/grub/device.map fd0
>> Invalid device `fd0'.
>>=A0=A0=20
> Well your problem is obvious:
>=20
> /mnt/dkt/boot/device.map !=3D /mnt/dkt/boot/grub/device.map

Sorry=2C=A0 it really was located in /mnt/dkt/boot/grub/device.map for that=
 run -
I had moved it there but cut'n'pasted the wrong cat command

>=20
> And also it's not recommended to specify GRUB device on command line. Jus=
t=20
> remove all device.map and do:
>=20
>=A0 /usr/grub2/sbin/grub-install --root-directory=3D/mnt/dkt /dev/sdc
>=20

Thanks Vladimir=3B=A0 I tried that and it told me (in the bash -x trace)

350+ /usr/grub2/sbin/grub-setup --directory=3D/mnt/dkt/boot/grub --device-m=
ap=3D/mnt/dkt/boot/grub/device.map /dev/sdc
/usr/grub2/sbin/grub-setup: warn: Attempting to install GRUB to a partition=
less disk.=A0 This is a BAD idea..
/usr/grub2/sbin/grub-setup: warn: Embedding is not possible.=A0 GRUB can on=
ly be installed in this setup by using blocklists. ...
/usr/grub2/sbin/grub-setup: error: if you really want blocklists=2C use --f=
orce.

so I ran it with --force
=A0=A0=A0=A0 /usr/grub2/sbin/grub-install --root-directory=3D/mnt/dkt --for=
ce /dev/sdc
and finally I have a bootable grub-1.98 floppy.
(I think the info on making a boot floppy needs to be updated)

So now I am trying Ian's suggestion :
insmod pxe
=A0=A0=A0=A0 [ grub prompt - no error - successful ]
root (pxe:192.168.3.4)
=A0=A0=A0=A0 error:=A0 no such disk
root (pxe)
=A0=A0=A0=A0 error:=A0 no such disk

Maybe I am not using the pxe function correctly?
Ian had written
>> I think you can even specify the tftp server to use by setting some vari=
ables.
I don't see any mentioned=A0 -=A0 I used the (pxe:192.168.3.4) syntax as de=
scribed in the info.

Anyone suggest anything I might try?

John

 		 	   		  =

