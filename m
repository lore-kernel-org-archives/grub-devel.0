Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ZwCyU-00018Z-LZ
	for mharc-grub-devel@gnu.org; Tue, 10 Nov 2015 12:44:54 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:51279)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <eric.snowberg@oracle.com>) id 1ZwCyP-00017Y-Nc
	for grub-devel@gnu.org; Tue, 10 Nov 2015 12:44:53 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <eric.snowberg@oracle.com>) id 1ZwCyM-0001iN-DW
	for grub-devel@gnu.org; Tue, 10 Nov 2015 12:44:49 -0500
Received: from userp1040.oracle.com ([156.151.31.81]:51340)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <eric.snowberg@oracle.com>) id 1ZwCyM-0001hT-7X
	for grub-devel@gnu.org; Tue, 10 Nov 2015 12:44:46 -0500
Received: from aserv0021.oracle.com (aserv0021.oracle.com [141.146.126.233])
	by userp1040.oracle.com (Sentrion-MTA-4.3.2/Sentrion-MTA-4.3.2) with
	ESMTP id tAAHiheV032220
	(version=TLSv1 cipher=DHE-RSA-AES256-SHA bits=256 verify=OK)
	for <grub-devel@gnu.org>; Tue, 10 Nov 2015 17:44:43 GMT
Received: from aserv0122.oracle.com (aserv0122.oracle.com [141.146.126.236])
	by aserv0021.oracle.com (8.13.8/8.13.8) with ESMTP id tAAHihrk031400
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=FAIL)
	for <grub-devel@gnu.org>; Tue, 10 Nov 2015 17:44:43 GMT
Received: from abhmp0003.oracle.com (abhmp0003.oracle.com [141.146.116.9])
	by aserv0122.oracle.com (8.13.8/8.13.8) with ESMTP id tAAHigXx007237
	for <grub-devel@gnu.org>; Tue, 10 Nov 2015 17:44:43 GMT
Received: from dhcp-rmdc-twvpn-2-vpnpool-10-159-77-61.vpn.oracle.com
	(/10.159.77.61) by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Tue, 10 Nov 2015 09:44:42 -0800
Content-Type: text/plain; charset=utf-8
Mime-Version: 1.0 (Mac OS X Mail 8.2 \(2104\))
Subject: Re: [PATCH 3/3] ieee1275: ofdisk - don't continue to query block-size
	after we have it
From: Eric Snowberg <eric.snowberg@oracle.com>
In-Reply-To: <CAA91j0UdUgM+hZuKqu_4s7tGTrVx5cLwVqq7gVcNgzP8+efezg@mail.gmail.com>
Date: Tue, 10 Nov 2015 10:45:25 -0700
Content-Transfer-Encoding: quoted-printable
Message-Id: <329DC06F-432C-4F39-8FEF-DCB9B1A1CE12@oracle.com>
References: <1671671c705298f7d6e8c7e79805564b3b662548.1445895272.git.eric.snowberg@oracle.com>
	<0c372888b3d2eff761c27e1d133bd9858d0267f9.1445895272.git.eric.snowberg@oracle.com>
	<562EA2D8.90401@gmail.com>
	<CAA91j0UdUgM+hZuKqu_4s7tGTrVx5cLwVqq7gVcNgzP8+efezg@mail.gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.2104)
X-Source-IP: aserv0021.oracle.com [141.146.126.233]
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.4.x-2.6.x [generic]
X-Received-From: 156.151.31.81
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
X-List-Received-Date: Tue, 10 Nov 2015 17:44:53 -0000


> On Nov 10, 2015, at 1:01 AM, Andrei Borzenkov <arvidjaar@gmail.com> =
wrote:
>=20
> On Tue, Oct 27, 2015 at 1:02 AM, Vladimir '=CF=86-coder/phcoder' =
Serbinenko
> <phcoder@gmail.com> wrote:
>> On 26.10.2015 22:43, Eric Snowberg wrote:
>>> Within commit: 87ec3b7fa9061f470616ed927fc140e995831c00 - "Don't =
continue
>>> to query block-size if disk doesn't have it.=E2=80=9D  Disks that =
returned 0 to the
>>> block-size query, still get queried every time.
>>>=20
>>> Fix logic in grub_ofdisk_get_block_size so the block size is not =
requested
>>> upon each open since it will not change.
>>>=20
>> Is it true for removable disks as well? What about someone unplugging
>> USB stick and plugging-in 4K USB HDD?
>=20
> Does OBP alone have hotplug support until OS is running?

AFAIK, SPARC OBP does not have hot plug support.=

