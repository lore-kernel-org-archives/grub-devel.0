Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Gbhnl-0006mL-Ri
	for mharc-grub-devel@gnu.org; Sun, 22 Oct 2006 14:12:01 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Gbhnk-0006lm-PU
	for grub-devel@gnu.org; Sun, 22 Oct 2006 14:12:00 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Gbhnk-0006lA-8i
	for grub-devel@gnu.org; Sun, 22 Oct 2006 14:12:00 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Gbhnj-0006ku-WE
	for grub-devel@gnu.org; Sun, 22 Oct 2006 14:12:00 -0400
Received: from [87.230.0.242] (helo=lvps87-230-0-242.dedicated.hosteurope.de)
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_AES_256_CBC_SHA:32) (Exim 4.52) id 1Gbhnj-000616-Mk
	for grub-devel@gnu.org; Sun, 22 Oct 2006 14:12:00 -0400
Received: (qmail 9617 invoked from network); 22 Oct 2006 20:11:56 +0200
Received: from m3054p027.adsl.highway.telekom.at (HELO ?192.168.0.96?)
	(88.117.29.187)
	by lvps87-230-0-242.dedicated.hosteurope.de with SMTP;
	22 Oct 2006 20:11:56 +0200
Mime-Version: 1.0 (Apple Message framework v752.2)
In-Reply-To: <31FDD234-0D1F-419A-A22B-1DAF743AA8DC@it-loops.com>
References: <31FDD234-0D1F-419A-A22B-1DAF743AA8DC@it-loops.com>
Content-Type: multipart/mixed; boundary=Apple-Mail-3-697405794
Message-Id: <BCDC7B62-3BBA-4608-9590-3B7C5A706606@it-loops.com>
From: Michael Guntsche <mike@it-loops.com>
Date: Sun, 22 Oct 2006 20:11:55 +0200
To: The development of GRUB 2 <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.752.2)
Subject: Re: Grub2 does not detect PVs if they are not at the beginning of
	the disk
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
X-List-Received-Date: Sun, 22 Oct 2006 18:12:01 -0000


--Apple-Mail-3-697405794
Content-Transfer-Encoding: 7bit
Content-Type: text/plain;
	charset=US-ASCII;
	delsp=yes;
	format=flowed


On Oct 21, 2006, at 20:51, Michael Guntsche wrote:

> Hello,
>
> Testing the new LVM support in grub2 I noticed that the new LVM  
> code does not detect LVM PVs if they are not at the beginning of  
> the disk.


Ok, answering my own Mail. I hacked around the last day to change the  
way the disks get parsed. For now this has only been tested with grub- 
emu on three different machines (thanks Thomas) and it works there.

There are still several open issues though:

* Disks get parsed twice if they contain partitions.
First they get parsed by the "new" partition code, then by the "old"  
one. I think that this can be fixed somehow, but up to now the ideas  
I had are too ugly :)

* LVM now depends on the partition partition parsing code.
The partitions have to be parsed before the LVM code gets run. Right  
now there is no defined order for the plugins.  I had to change the  
rmk file so the disk/lvm.c is loaded last. Without this change the  
code runs before the partition routines and does not work.

Attached you will find the patch against current CVS. It does not  
touch the RMK files so you have to change that yourself if you want  
to try it out.
It also includes the patch for the LV-names.
Please rip it apart, test it and tell me if there are better ways to  
solve it.

Kind regards,
Michael


--Apple-Mail-3-697405794
Content-Transfer-Encoding: quoted-printable
Content-Type: application/octet-stream;
	x-unix-mode=0644;
	name=lvm.patch
Content-Disposition: attachment;
	filename=lvm.patch

Index:=20disk/lvm.c=0A=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=0ARCS=20file:=20=
/sources/grub/grub2/disk/lvm.c,v=0Aretrieving=20revision=201.3=0Adiff=20=
-u=20-r1.3=20lvm.c=0A---=20disk/lvm.c=0918=20Oct=202006=2021:42:42=20=
-0000=091.3=0A+++=20disk/lvm.c=0922=20Oct=202006=2017:58:21=20-0000=0A@@=20=
-24,6=20+24,7=20@@=0A=20#include=20<grub/err.h>=0A=20#include=20=
<grub/misc.h>=0A=20#include=20<grub/lvm.h>=0A+#include=20=
<grub/partition.h>=0A=20=0A=20static=20struct=20grub_lvm_vg=20*vg_list;=0A=
=20static=20int=20lv_count;=0A@@=20-369,7=20+370,7=20@@=0A=20=09=20=20if=20=
(*p=20=3D=3D=20'}')=0A=20=09=20=20=20=20break;=0A=20=0A-=09=20=20lv=20=3D=20=
grub_malloc=20(sizeof=20(lv));=0A+=09=20=20lv=20=3D=20grub_malloc=20=
(sizeof=20(*lv));=0A=20=0A=20=09=20=20q=20=3D=20p;=0A=20=09=20=20while=20=
(*q=20!=3D=20'=20')=0A@@=20-471,6=20+472,34=20@@=0A=20=20=20return=200;=0A=
=20}=0A=20=0A+static=20int=0A+iterate_partitions(grub_disk_t=20disk,=20=0A=
+=20const=20grub_partition_t=20p=20__attribute__=20((unused)))=0A+{=0A+=09=
grub_lvm_scan_device(disk->name);=0A+=09return=201;=0A+}=0A+=0A+static=20=
int=0A+grub_lvm_scan=20(const=20char=20*name)=0A+{=0A+=09grub_disk_t=20=
disk;=0A+=0A+=09disk=20=3D=20grub_disk_open=20(name);=0A+=0A+=09if=20=
(!disk)=0A+=09=09return=200;=0A+=0A+=09=
grub_partition_iterate(disk,iterate_partitions);=20=0A+=0A+=09=
grub_disk_close=20(disk);=0A+=0A+=09grub_lvm_scan_device(name);=0A+=09=0A=
+=09return=200;=0A+}=0A+=0A+=0A=20static=20struct=20grub_disk_dev=20=
grub_lvm_dev=20=3D=0A=20=20=20{=0A=20=20=20=20=20.name=20=3D=20"lvm",=0A=
@@=20-486,7=20+515,7=20@@=0A=20=0C=0A=20GRUB_MOD_INIT(lvm)=0A=20{=0A-=20=20=
grub_device_iterate=20(&grub_lvm_scan_device);=0A+=20=20=
grub_device_iterate=20(&grub_lvm_scan);=0A=20=20=20=
grub_disk_dev_register=20(&grub_lvm_dev);=0A=20}=0A=20=0A=

--Apple-Mail-3-697405794--


