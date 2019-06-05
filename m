Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1hYZkO-0005BL-AJ
	for mharc-grub-devel@gnu.org; Wed, 05 Jun 2019 13:30:48 -0400
Received: from eggs.gnu.org ([209.51.188.92]:58791)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <eric.snowberg@oracle.com>) id 1hYZkL-00059Y-HE
	for grub-devel@gnu.org; Wed, 05 Jun 2019 13:30:46 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <eric.snowberg@oracle.com>) id 1hYZkK-0005qg-2w
	for grub-devel@gnu.org; Wed, 05 Jun 2019 13:30:45 -0400
Received: from userp2130.oracle.com ([156.151.31.86]:46472)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <eric.snowberg@oracle.com>)
	id 1hYZkJ-0005lj-Pp
	for grub-devel@gnu.org; Wed, 05 Jun 2019 13:30:44 -0400
Received: from pps.filterd (userp2130.oracle.com [127.0.0.1])
	by userp2130.oracle.com (8.16.0.27/8.16.0.27) with SMTP id
	x55HOOvI139958; Wed, 5 Jun 2019 17:30:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
	h=content-type :
	mime-version : subject : from : in-reply-to : date : cc :
	content-transfer-encoding : message-id : references : to;
	s=corp-2018-07-02; bh=aj1LZhFiWb1QXg1nJg9pNRWycHgXjAXJGgaXnu3M8Gc=;
	b=TcR0vlY+A5BpelCMPqCeg+OACt8YmIXAc6Xm/KkETVIFc6HkDsbxt4XAX8rXIQSPVdBd
	f8EA/wfBSm/x7Ez66z7kmLGV/aBegg9Na2Q5I5BWKwtz7zHHk9rg9wjkMLVxJjC5OZNx
	xLi+cILm12IfI/OvsdFSs1seFG39h3oi0ULu7i7FFp6NM1kBhI+Fs9pFu+o2K4M5wmKt
	TDxJ8gAYpisfDaNk/RovVo3aMPs5HlUjuBETuSJzk56q9sRj0l6XTBwNEvAA14oXAZXe
	JxdazCQRil42K0O+s0W7iSjddeK3yGQpwAzIll84hNnn5pxn4moaW/ucoPh1L1oFnqQN
	nA== 
Received: from userp3030.oracle.com (userp3030.oracle.com [156.151.31.80])
	by userp2130.oracle.com with ESMTP id 2sugstm4gb-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Wed, 05 Jun 2019 17:30:40 +0000
Received: from pps.filterd (userp3030.oracle.com [127.0.0.1])
	by userp3030.oracle.com (8.16.0.27/8.16.0.27) with SMTP id
	x55HT25Z073409; Wed, 5 Jun 2019 17:30:39 GMT
Received: from userv0122.oracle.com (userv0122.oracle.com [156.151.31.75])
	by userp3030.oracle.com with ESMTP id 2swngm2pma-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Wed, 05 Jun 2019 17:30:39 +0000
Received: from abhmp0016.oracle.com (abhmp0016.oracle.com [141.146.116.22])
	by userv0122.oracle.com (8.14.4/8.14.4) with ESMTP id x55HUc1g010406;
	Wed, 5 Jun 2019 17:30:39 GMT
Received: from [10.39.215.186] (/10.39.215.186)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Wed, 05 Jun 2019 10:30:38 -0700
Content-Type: text/plain; charset=utf-8
Mime-Version: 1.0 (Mac OS X Mail 10.3 \(3273\))
Subject: Re: Summary: GRUB installed but boot failed on Fujitsu M10-4
From: Eric Snowberg <eric.snowberg@oracle.com>
In-Reply-To: <CAKKxTjRbopVHF+EzdLEgAg83gmD6ocAbm8-aLeiOqp6FnmXmMw@mail.gmail.com>
Date: Wed, 5 Jun 2019 11:30:26 -0600
Cc: The development of GNU GRUB <grub-devel@gnu.org>
Content-Transfer-Encoding: quoted-printable
Message-Id: <046A79BF-2D4C-4310-90D6-8BF6691AA325@oracle.com>
References: <CAKKxTjRbopVHF+EzdLEgAg83gmD6ocAbm8-aLeiOqp6FnmXmMw@mail.gmail.com>
To: Sonnie Hook <sonnie.hook@gmail.com>
X-Mailer: Apple Mail (2.3273)
X-Proofpoint-Virus-Version: vendor=nai engine=6000 definitions=9279
	signatures=668687
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 suspectscore=0
	malwarescore=0
	phishscore=0 bulkscore=0 spamscore=0 mlxscore=0 mlxlogscore=999
	adultscore=0 classifier=spam adjust=0 reason=mlx scancount=1
	engine=8.0.1-1810050000 definitions=main-1906050109
X-Proofpoint-Virus-Version: vendor=nai engine=6000 definitions=9279
	signatures=668687
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0
	priorityscore=1501 malwarescore=0
	suspectscore=0 phishscore=0 bulkscore=0 spamscore=0 clxscore=1015
	lowpriorityscore=0 mlxscore=0 impostorscore=0 mlxlogscore=999
	adultscore=0
	classifier=spam adjust=0 reason=mlx scancount=1 engine=8.0.1-1810050000
	definitions=main-1906050109
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [generic]
X-Received-From: 156.151.31.86
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 05 Jun 2019 17:30:46 -0000


> On Jun 5, 2019, at 9:42 AM, Sonnie Hook <sonnie.hook@gmail.com> wrote:
>=20
> This is an Fujitsu M10-4 machine.

It could be we are not enumerating the disk correctly. What kind of HBA =
is in this system?=20

> DVD drive is installed on rear USB. Flash disk is installed on front =
USB.
>=20
> cdrom is an alias of =
/pci@8000/pci@4/pci@0/pci@1/pci@0/usb@4,1/storage@1/disk
>=20
> When booting from cdrom, the first lines are pasted below. I'm not =
sure if this is a problem:
> [    1.265722] pci_sun4v: pci_iotsb_conf failed error: 6
> [    1.265754] pci_sun4v: Error creating ATU IOTSB
> [    1.265760] pci_sun4v: ATU init failed, err=3D6
> [    1.285642] pci_sun4v: pci_iotsb_conf failed error: 6
> [    1.285672] pci_sun4v: Error creating ATU IOTSB
> [    1.285676] pci_sun4v: ATU init failed, err=3D6
> [    1.306054] pci_sun4v: pci_iotsb_conf failed error: 6
> [    1.306085] pci_sun4v: Error creating ATU IOTSB
> [    1.306090] pci_sun4v: ATU init failed, err=3D6
> [    1.326480] pci_sun4v: pci_iotsb_conf failed error: 6
> [    1.326512] pci_sun4v: Error creating ATU IOTSB
> [    1.326517] pci_sun4v: ATU init failed, err=3D6
>=20
> The whole installation procedure is fine. After installing GRUB on =
/dev/sda1, I entered a shell and installed GRUB on /dev/sdb1 manually. =
Below are some outputs of commands that might help.
>=20
> # archdetect
> sparc64/sun4v_gpt                                                      =
        =20
>=20
> # partmap /dev/sda
> gpt
>=20
> # parted /dev/sda print=20
> Model: LSI Logical Volume (scsi)=20
> Disk /dev/sda: 599GB=20
> Sector size (logical/physical): 512B/4096B
> Partition Table: gpt=20
> Disk Flags:=20
>=20
> Number  Start   End     Size    File system     Name  Flags
>  1      1049kB  10.5MB  9437kB                     bios_grub
>  2      10.5MB  533GB   533GB   ext4
>  3      533GB   599GB   66.4GB  linux-swap(v1)
>=20
> # parted /dev/sdb print
> Model: Generic Flash Disk (scsi)
> Disk /dev/sdb: 8179MB
> Sector size (logical/physical): 512B/512B
> Partition Table: gpt
> Disk Flags:=20
>=20
> Number  Start   End     Size    File system  Name  Flags
>  1      1049kB  30.4MB  29.4MB  ntfs               bios_grub
> =20
> # mount -o bind /dev /target/dev
> # mount -o bind /proc /target/proc
> # mount -o bind /sys /target/sys
> # chroot /target
>=20
> # grub-ofpathname /dev/sda1
> /pci@8000/pci@4/pci@0/pci@0/scsi@0/disk@w0,0:a
> # grub-ofpathname /dev/sdb1
> /pci@8000/pci@4/pci@0/pci@1/pci@0/usb@4,1/disk@0,0:a
>=20
> # grub-install --force-extra-removable "/dev/sdb"
> Installing for sparc64-ieee1275 platform.
> Installation finished. No error reported.
>=20
> -------
>=20
> {0} ok cd /packages/disk-label
> {0} ok .properties
> gpt
> supported-labels	gpt
> sun
> mbr
> name	disk-label
>=20
> {0} ok boot /pci@8000/pci@4/pci@0/pci@0/scsi@0/disk@w0,0:a
> Boot device: /pci@8000/pci@4/pci@0/pci@0/scsi@0/disk@w0,0:a  File and =
args:=20
>=20
> Can't open boot device

To find out, at this point in OBP, issue a probe-scsi-all

{0} probe-scsi-all

Please post the results.  It should return something like this:

/pci@308/pci@1/usb@0/hub@5/device@4/storage@1
  Unit 0   Removable Disk     ATA     TUSB9261

/pci@306/pci@1/LSI,mrsas@0
Target 0
  Unit 0   Disk   LSI      MR9361-8i        4.23    Capacity 2994 GB

Select the HBA containing the disk.  In my system it would be:=20

{0} =E2=80=9C /pci@306/pci@1/LSI,mrsas@0=E2=80=9D select-dev

(make sure to add a space after the first =E2=80=9C above)

Now issue the .properties command to display the HBA information.
{0} .properties

Please post the results.

Now lets see how your HBA enumerates disks, take the Target and the Unit =
returned from probe-scsi-all and use it with the decode-unit command.  =
"<target>, <unit>=E2=80=9D decode-unit.  In my system these are both 0.

{0} =E2=80=9C 0,0=E2=80=9D decode-unit encode-unit type

(make sure to add a space after the first =E2=80=9C above)

This will return the true canonical name for the disk. Please post the =
results for this as well.





