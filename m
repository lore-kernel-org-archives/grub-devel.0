Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1SNGoF-0000TT-Ht
	for mharc-grub-devel@gnu.org; Thu, 26 Apr 2012 01:00:03 -0400
Received: from eggs.gnu.org ([208.118.235.92]:55330)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <seth.goldberg@oracle.com>) id 1SNGoC-0000Rr-MT
	for grub-devel@gnu.org; Thu, 26 Apr 2012 01:00:02 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <seth.goldberg@oracle.com>) id 1SNGoA-0000FK-Rs
	for grub-devel@gnu.org; Thu, 26 Apr 2012 01:00:00 -0400
Received: from acsinet15.oracle.com ([141.146.126.227]:25775)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <seth.goldberg@oracle.com>) id 1SNGoA-0000F9-LA
	for grub-devel@gnu.org; Thu, 26 Apr 2012 00:59:58 -0400
Received: from acsinet22.oracle.com (acsinet22.oracle.com [141.146.126.238])
	by acsinet15.oracle.com (Sentrion-MTA-4.2.2/Sentrion-MTA-4.2.2) with
	ESMTP id q3Q4xqFI026278
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=OK)
	for <grub-devel@gnu.org>; Thu, 26 Apr 2012 04:59:52 GMT
Received: from acsmt357.oracle.com (acsmt357.oracle.com [141.146.40.157])
	by acsinet22.oracle.com (8.14.4+Sun/8.14.4) with ESMTP id
	q3Q4xp9O004969
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=NO)
	for <grub-devel@gnu.org>; Thu, 26 Apr 2012 04:59:52 GMT
Received: from abhmt106.oracle.com (abhmt106.oracle.com [141.146.116.58])
	by acsmt357.oracle.com (8.12.11.20060308/8.12.11) with ESMTP id
	q3Q4xpIL017749
	for <grub-devel@gnu.org>; Wed, 25 Apr 2012 23:59:51 -0500
Received: from [10.0.1.7] (/24.252.92.22)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Wed, 25 Apr 2012 21:59:51 -0700
Subject: Re: RFC: UEFI/PXE and emulating grub-legacy-uefi-hacked behaviour
References: <CAHonLzhmt8U_H0vk3UPg-5pmsE3TdNQMi1OdaRg+0Qe53gUY7g@mail.gmail.com>
	<CAF-6-Q38QHQ-mZOdcxM1cYo1y9NmoN4hzy1yiODBv-DidmecSw@mail.gmail.com>
	<040FDB2A-4241-48C8-BCE3-D39A1786AE78@oracle.com>
	<CAF-6-Q24uJk2NzDgBuYg+1EuHMroiXxRoWXFTJT=TjMX6ejqtA@mail.gmail.com>
	<4F986102.8070106@gmail.com>
	<CAF-6-Q3zsWawEn_zs0NiGK6BzQYn6q+OPyVFYcRZam2V9MVeGw@mail.gmail.com>
	<BB30CFAB-F476-4C1A-A0B0-1CBDAEE1318A@oracle.com>
	<CAF-6-Q149gKdWBDw5dfMCuUVoQUFLcDQ37b_E667gVuef6Uw-Q@mail.gmail.com>
From: Seth Goldberg <seth.goldberg@oracle.com>
Content-Type: text/plain;
	charset=us-ascii
X-Mailer: iPad Mail (9B176)
In-Reply-To: <CAF-6-Q149gKdWBDw5dfMCuUVoQUFLcDQ37b_E667gVuef6Uw-Q@mail.gmail.com>
Message-Id: <DFF7533A-132F-401D-B888-89EEDC8D55EA@oracle.com>
Date: Wed, 25 Apr 2012 23:59:51 -0500
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Transfer-Encoding: quoted-printable
Mime-Version: 1.0 (1.0)
X-Source-IP: acsinet22.oracle.com [141.146.126.238]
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
X-List-Received-Date: Thu, 26 Apr 2012 05:00:02 -0000



On Apr 25, 2012, at 11:22 PM, Bean <bean123ch@gmail.com> wrote:

> On Thu, Apr 26, 2012 at 12:10 PM, Seth Goldberg
> <seth.goldberg@oracle.com> wrote:
>>  How does this work around the issue?  I'm not seeing it -- we call SNP d=
irectly.  We don't go through UDP or any other upper layers in efinet.  When=
 I did the investigation, I removed ALL other consumers of SNP manually via t=
he efi shell before loading GRUB 2 and still saw packet loss.
>=20
> Hi,
>=20
> Normal OS has interrupt handler that removes the packet from nic
> buffer as soon as possible, but grub2 is basically single thread and
> use pull mode. So we should make the pulling loop as short as
> possible. In async mode, if a packet is not found, it has to returned
> to upper layer and retry, while in sync mode, the loop is inside the
> driver which make it more efficient. It's something like reading 100
> bytes from disk is much faster than 100 x 1 byte.
>=20

  Marginally.  We still need to handle that packet inside grub once it is re=
ceived.  Besides, modern nic hardware has receive rings and overrun is rare e=
specially with non-pipelined tftp (unless there is a ton of broadcast or uni=
cast packets sent to the client while in grub which is unlikely in practice,=
 so I'm not seeing where the real benefit is here.  I can definitely underst=
and your finding inefficiencies in the uefi udp-snp (or in systems I've seen=
 it's more like UDP-MNP-SNP), so no argument there, but for grub 2, it's alr=
eady using the lowest level interface it can (without calling undi directly)=
.

 --S

>=20
> --=20
> Best wishes
> Bean
>=20
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel

