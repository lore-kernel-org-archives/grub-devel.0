Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Kcs0R-0004FG-1S
	for mharc-grub-devel@gnu.org; Mon, 08 Sep 2008 21:26:59 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Kcs0O-0004Be-Mm
	for grub-devel@gnu.org; Mon, 08 Sep 2008 21:26:56 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Kcs0O-0004Ac-33
	for grub-devel@gnu.org; Mon, 08 Sep 2008 21:26:56 -0400
Received: from [199.232.76.173] (port=45426 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Kcs0N-0004AX-S7
	for grub-devel@gnu.org; Mon, 08 Sep 2008 21:26:55 -0400
Received: from bay0-omc1-s4.bay0.hotmail.com ([65.54.246.76]:11592)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <pcguy11@live.com>) id 1Kcs0N-0002Qj-Fz
	for grub-devel@gnu.org; Mon, 08 Sep 2008 21:26:55 -0400
Received: from BAY118-W18 ([207.46.8.181]) by bay0-omc1-s4.bay0.hotmail.com
	with Microsoft SMTPSVC(6.0.3790.3959); 
	Mon, 8 Sep 2008 18:26:55 -0700
Message-ID: <BAY118-W185261A2D7559216397150DB540@phx.gbl>
X-Originating-IP: [76.197.175.123]
From: Greg White <pcguy11@live.com>
To: <grub-devel@gnu.org>
Date: Mon, 8 Sep 2008 20:26:54 -0500
Importance: Normal
Content-Type: text/plain; charset="Windows-1252"
Content-Transfer-Encoding: quoted-printable
MIME-Version: 1.0
X-OriginalArrivalTime: 09 Sep 2008 01:26:55.0004 (UTC)
	FILETIME=[24F235C0:01C9121B]
X-detected-kernel: by monty-python.gnu.org: Windows 2000 SP4, XP SP1+
Subject: Re: grub and root=label=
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
X-List-Received-Date: Tue, 09 Sep 2008 01:26:57 -0000


>As far as I know=2C the "root=3D" line is passed as one of the parameters =
to=20
>the booting kernel=2C so it shouldn't matter what version of Grub you're=20
>using.  For instance=2C if you're running Linux=2C look at the Linux kerne=
l=20
>documentation for the kernel in /Documentation/kernel-paraemeters.txt --=20
>you'll see that one of the parameters the kernel takes is the "root=3D"=20
>parameter -- and that support is there regardless of you use an initrd=20
>image or not.
>
>The label that you need to enter in "root=3DLABEL=3D" is the label on the=
=20
>desired PARTITION=2C not the drive's VOLUME label.  'cfdisk' can list the=
=20
>partition labels along with the device names on the disk.  For doing a=20
>double-check=2C have a look at the 'findfs' command.
=20
kernel-parameters.txt:
root=3D		[KNL] Root filesystem
=20
I know I need the root=3D parameter.  I need a way to point to a label inst=
ead of hard coding a dev entry and no initrd.
=20
I tried root=3DLABEL=3DWD320G in menu.lst and it didn't work.  I used e2lab=
el to label the hard drive.
=20
Here is the output from cfdisk:
                                  cfdisk 2.12r
=20
                              Disk Drive: /dev/sdc
                       Size: 250059350016 bytes=2C 250.0 GB
             Heads: 255   Sectors per Track: 63   Cylinders: 30401
=20
    Name        Flags      Part Type  FS Type          [Label]        Size =
(MB)
 --------------------------------------------------------------------------=
----
    sdc1        Boot        Primary   Linux ext3       [WD320G]    249637.2=
5
    sdc2                       Primary   Linux swap                        =
 419.49
=20
findfs LABEL=3DWD320G
/dev/sdc1
=20
My /etc/fstab looks like this and works:
LABEL=3DWD320G / auto defaults 1 1
aufs / aufs defaults 0 0 # AutoUpdate
devpts /dev/pts devpts gid=3D5=2Cmode=3D620 0 0 # AutoUpdate
proc /proc proc defaults 0 0 # AutoUpdate
sysfs /sys sysfs defaults 0 0 # AutoUpdate
=20
What did I do wrong? =20
=20
Thanks=2C
=20
PS I know the drive is 250GB but labeled 320G.  And sorry for the other pos=
t with the wrong subject.
_________________________________________________________________
See how Windows Mobile brings your life together=97at home=2C work=2C or on=
 the go.
http://clk.atdmt.com/MRT/go/msnnkwxp1020093182mrt/direct/01/=


