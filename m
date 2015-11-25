Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1a1dXx-0005sD-68
	for mharc-grub-devel@gnu.org; Wed, 25 Nov 2015 12:07:57 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:42685)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <seth.goldberg@oracle.com>) id 1a1dXr-0005rc-6a
	for grub-devel@gnu.org; Wed, 25 Nov 2015 12:07:55 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <seth.goldberg@oracle.com>) id 1a1dXo-0003m5-0A
	for grub-devel@gnu.org; Wed, 25 Nov 2015 12:07:51 -0500
Received: from aserp1040.oracle.com ([141.146.126.69]:48798)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <seth.goldberg@oracle.com>) id 1a1dXn-0003m1-QG
	for grub-devel@gnu.org; Wed, 25 Nov 2015 12:07:47 -0500
Received: from aserv0022.oracle.com (aserv0022.oracle.com [141.146.126.234])
	by aserp1040.oracle.com (Sentrion-MTA-4.3.2/Sentrion-MTA-4.3.2) with
	ESMTP id tAPH7kkb009826
	(version=TLSv1 cipher=DHE-RSA-AES256-SHA bits=256 verify=OK)
	for <grub-devel@gnu.org>; Wed, 25 Nov 2015 17:07:46 GMT
Received: from aserv0122.oracle.com (aserv0122.oracle.com [141.146.126.236])
	by aserv0022.oracle.com (8.13.8/8.13.8) with ESMTP id tAPH7kR4009006
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=FAIL)
	for <grub-devel@gnu.org>; Wed, 25 Nov 2015 17:07:46 GMT
Received: from abhmp0010.oracle.com (abhmp0010.oracle.com [141.146.116.16])
	by aserv0122.oracle.com (8.13.8/8.13.8) with ESMTP id tAPH7kv0020866
	for <grub-devel@gnu.org>; Wed, 25 Nov 2015 17:07:46 GMT
Received: from [192.168.2.103] (/73.189.216.229)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Wed, 25 Nov 2015 09:07:46 -0800
Content-Type: text/plain; charset=windows-1252
Mime-Version: 1.0 (Mac OS X Mail 7.3 \(1878.6\))
Subject: Re: grub causing NVDIMMs to be treated as normal memory
From: Seth Goldberg <seth.goldberg@oracle.com>
In-Reply-To: <CAA91j0XnOA4AyEcFeGrJ+t7T8QFJtMsBVj6v28sNwah41mtyeg@mail.gmail.com>
Date: Wed, 25 Nov 2015 09:07:45 -0800
Content-Transfer-Encoding: quoted-printable
Message-Id: <00738EFB-CD4D-4778-9718-069C81B76904@oracle.com>
References: <94D0CD8314A33A4D9D801C0FE68B40295BE539AF@G9W0745.americas.hpqcorp.net>
	<CAA91j0XnOA4AyEcFeGrJ+t7T8QFJtMsBVj6v28sNwah41mtyeg@mail.gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.1878.6)
X-Source-IP: aserv0022.oracle.com [141.146.126.234]
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.4.x-2.6.x [generic]
X-Received-From: 141.146.126.69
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
X-List-Received-Date: Wed, 25 Nov 2015 17:07:55 -0000


 It may operate the same, but there may be persistent data in there that =
the OS wants to preserve across reboots.

 =97S

On Nov 25, 2015, at 6:08 AM, Andrei Borzenkov <arvidjaar@gmail.com> =
wrote:

> On Wed, Nov 25, 2015 at 2:52 AM, Elliott, Robert (Persistent Memory)
> <elliott@hpe.com> wrote:
>> We've noticed that some combinations of grub and old linux kernels
>>=20
>> end up interpreting the UEFI memory map EfiPersistentMemory type 14
>>=20
>> (formerly a reserved value) as regular memory in the linux e820
>>=20
>> table, causing silent data corruption on the NVDIMMs.  That occurs
>>=20
>> even though grub prints this message suggesting everything is safe:
>>=20
>>    Unknown memory type 14, considering reserved
>>=20
>>=20
>>=20
>> In broken versions of grub, the code parsing the UEFI memory map
>>=20
>> has a "default" case that falls through to the
>>=20
>> GRUB_EFI_BOOT_SERVICES_DATA case,
>=20
> This is fallout of 9be4c45dbe3c877d1f4856e99ee15133c6cd2261; thank you
> for report!
>=20
>> which marks the memory range
>>=20
>> as GRUB_MEMORY_AVAILABLE and ends up in e820 as regular memory.
>>=20
>=20
> According to EFI spec, EfiPersistentMemory is "A memory region that
> operates as EfiConventionalMemory". Why it should be treated
> differently?
>=20
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel


