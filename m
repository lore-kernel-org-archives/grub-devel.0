Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1QAeHF-0005dW-9I
	for mharc-grub-devel@gnu.org; Fri, 15 Apr 2011 04:21:17 -0400
Received: from eggs.gnu.org ([140.186.70.92]:58077)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <seth.goldberg@oracle.com>) id 1QAeHB-0005cT-2u
	for grub-devel@gnu.org; Fri, 15 Apr 2011 04:21:16 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <seth.goldberg@oracle.com>) id 1QAeH9-00028m-RB
	for grub-devel@gnu.org; Fri, 15 Apr 2011 04:21:12 -0400
Received: from rcsinet10.oracle.com ([148.87.113.121]:19648)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <seth.goldberg@oracle.com>) id 1QAeH9-00027d-L9
	for grub-devel@gnu.org; Fri, 15 Apr 2011 04:21:11 -0400
Received: from rcsinet15.oracle.com (rcsinet15.oracle.com [148.87.113.117])
	by rcsinet10.oracle.com (Switch-3.4.2/Switch-3.4.2) with ESMTP id
	p3F8L7hl004696
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=OK)
	for <grub-devel@gnu.org>; Fri, 15 Apr 2011 08:21:08 GMT
Received: from acsmt358.oracle.com (acsmt358.oracle.com [141.146.40.158])
	by rcsinet15.oracle.com (Switch-3.4.2/Switch-3.4.1) with ESMTP id
	p3F8L6o2019546
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=NO)
	for <grub-devel@gnu.org>; Fri, 15 Apr 2011 08:21:07 GMT
Received: from abhmt008.oracle.com (abhmt008.oracle.com [141.146.116.17])
	by acsmt358.oracle.com (8.12.11.20060308/8.12.11) with ESMTP id
	p3F8J642015886
	for <grub-devel@gnu.org>; Fri, 15 Apr 2011 03:19:06 -0500
Received: from [10.45.108.211] (/166.205.138.79)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Fri, 15 Apr 2011 01:19:05 -0700
Subject: Re: Grub2 EFI: Image loading from USB takes too long
References: <775884.3554.qm@web120005.mail.ne1.yahoo.com>
	<4D9F38C9.3090203@gmail.com>
	<BANLkTimtBiZAf6D8P5RC=Mbwa_KFDbW2zA@mail.gmail.com>
	<4DA7EBF3.8090007@gmail.com>
From: Seth Goldberg <seth.goldberg@oracle.com>
Content-Type: text/plain;
	charset=utf-8
X-Mailer: iPhone Mail (8G4)
In-Reply-To: <4DA7EBF3.8090007@gmail.com>
Message-Id: <403ECF28-B18C-48DC-855A-DB28FD81AE41@oracle.com>
Date: Thu, 14 Apr 2011 22:18:57 -1000
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Transfer-Encoding: quoted-printable
Mime-Version: 1.0 (iPhone Mail 8G4)
X-Source-IP: acsmt358.oracle.com [141.146.40.158]
X-Auth-Type: Internal IP
X-CT-RefId: str=0001.0A090203.4DA7FFF3.0098:SCFSTAT5015188,ss=1,fgs=0
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
X-Received-From: 148.87.113.121
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 15 Apr 2011 08:21:16 -0000

This problem is present, at least, on ZFS.

  --S

On Apr 14, 2011, at 8:55 PM, Vladimir '=CF=86-coder/phcoder' Serbinenko<phco=
der@gmail.com> wrote:

> On 15.04.2011 04:45, Bean wrote:
>> Hi,
>>=20
>> I believe this is caused by the read algorithm of grub2. If the file
>> is continuous, grub legacy will read it in one pass, while grub2 will
>> break it up into small blocks, this will slow it down dramatically. I
>> haven't tested efi, but in bios mode, sometimes it takes twice as long
>> for grub2 to read the same file.
>>=20
> That's why I asked which fs it is. On an FS like ext2 or fat Both GRUBs
> are limited by the need of rereading indirect blocks or FAT chain (sure
> this can be aleviated by buffering and merging the nodes but neither
> GRUB Legacy nor GRUB2 does it). Currently it makes difference only on
> extent-based filesystems like ext, xfs or btrfs. I don't want to embark
> on adding another code path in grub_disk_read before having enough info
> to confirm this theory yet neither the original reporter nor the others
> answered which FS they conducted experiments on.
>=20
> --=20
> Regards
> Vladimir '=CF=86-coder/phcoder' Serbinenko
>=20
>=20
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel

