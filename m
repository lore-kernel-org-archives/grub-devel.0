Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1RFHhz-0005Cy-Lq
	for mharc-grub-devel@gnu.org; Sat, 15 Oct 2011 23:48:19 -0400
Received: from eggs.gnu.org ([140.186.70.92]:42427)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <seth.goldberg@oracle.com>) id 1RFHhw-0005AL-JG
	for grub-devel@gnu.org; Sat, 15 Oct 2011 23:48:17 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <seth.goldberg@oracle.com>) id 1RFHhv-0006pu-6K
	for grub-devel@gnu.org; Sat, 15 Oct 2011 23:48:16 -0400
Received: from acsinet15.oracle.com ([141.146.126.227]:16822)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <seth.goldberg@oracle.com>) id 1RFHhv-0006pq-0I
	for grub-devel@gnu.org; Sat, 15 Oct 2011 23:48:15 -0400
Received: from ucsinet21.oracle.com (ucsinet21.oracle.com [156.151.31.93])
	by acsinet15.oracle.com (Switch-3.4.4/Switch-3.4.4) with ESMTP id
	p9G3mBtU030872
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=OK)
	for <grub-devel@gnu.org>; Sun, 16 Oct 2011 03:48:13 GMT
Received: from acsmt358.oracle.com (acsmt358.oracle.com [141.146.40.158])
	by ucsinet21.oracle.com (8.14.4+Sun/8.14.4) with ESMTP id
	p9G3eAa1023715
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=NO)
	for <grub-devel@gnu.org>; Sun, 16 Oct 2011 03:40:11 GMT
Received: from abhmt104.oracle.com (abhmt104.oracle.com [141.146.116.56])
	by acsmt358.oracle.com (8.12.11.20060308/8.12.11) with ESMTP id
	p9G3m4Fj023153
	for <grub-devel@gnu.org>; Sat, 15 Oct 2011 22:48:05 -0500
Received: from [192.168.2.6] (/98.210.248.164)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Sat, 15 Oct 2011 20:48:04 -0700
Content-Type: text/plain; charset=us-ascii
Mime-Version: 1.0 (Apple Message framework v1084)
Subject: Re: getroot for ZFS without libzfs?
From: Seth Goldberg <seth.goldberg@oracle.com>
In-Reply-To: <C36D84C7-AF74-4D0F-8EA5-98D761F2C0A1@oracle.com>
Date: Sat, 15 Oct 2011 20:18:37 -0700
Content-Transfer-Encoding: quoted-printable
Message-Id: <2BB79263-0A2D-48CB-A49B-5C74F488763B@oracle.com>
References: <624ACA48-86E4-4ECB-A975-A47B1FB7F7E6@gmail.com>
	<CAOfDtXOFuXCsPQ3A4MrYz1+XjgQOECZqs009ackzi4V2r5=SYw@mail.gmail.com>
	<C36D84C7-AF74-4D0F-8EA5-98D761F2C0A1@oracle.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.1084)
X-Source-IP: ucsinet21.oracle.com [156.151.31.93]
X-CT-RefId: str=0001.0A090204.4E9A53FD.0089,ss=1,re=0.000,fgs=0
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 1)
X-Received-From: 141.146.126.227
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sun, 16 Oct 2011 03:48:17 -0000


On Oct 15, 2011, at 10:51 AM, Seth Goldberg wrote:

> Hi again,
>=20
>  Also: can we please retain the liners usage

  Sorry -- that should have read libzfs, not liners.

 --S


> for those platforms that actually have it and that would rather use =
it?  I can certainly understand the desire to eliminate it for platforms =
that don't have or don't want to port it, but eliminating it from all =
platforms is overkill.
>=20
>  Thanks,
>  --S
>=20
> On Oct 15, 2011, at 9:59 AM, Robert Millan <rmh@gnu.org> wrote:
>=20
>> Hi,
>>=20
>> Please test / comment on proof-of-concept attached patch, it gets rid
>> of libzfs dependency in GRUB.
>>=20
>> The approach is to implement a disk abstraction, like LVM does, but =
in
>> this case a very simple one (passthrough).  Then grub-probe et al can
>> obtain their information from this abstraction layer like they
>> currently do with LVM or mdRAID, but they don't need the device node
>> list anymore (since it's filled with a full scan, as with LVM).
>>=20
>> --=20
>> Robert Millan
>> <zfs.diff>
>> _______________________________________________
>> Grub-devel mailing list
>> Grub-devel@gnu.org
>> https://lists.gnu.org/mailman/listinfo/grub-devel
>=20
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel


