Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1SNSCx-0003GT-NI
	for mharc-grub-devel@gnu.org; Thu, 26 Apr 2012 13:10:19 -0400
Received: from eggs.gnu.org ([208.118.235.92]:60243)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <seth.goldberg@oracle.com>) id 1SNSCu-00035p-5B
	for grub-devel@gnu.org; Thu, 26 Apr 2012 13:10:17 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <seth.goldberg@oracle.com>) id 1SNSCn-0007oI-7W
	for grub-devel@gnu.org; Thu, 26 Apr 2012 13:10:15 -0400
Received: from rcsinet15.oracle.com ([148.87.113.117]:28152)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <seth.goldberg@oracle.com>) id 1SNSCn-0007nY-0v
	for grub-devel@gnu.org; Thu, 26 Apr 2012 13:10:09 -0400
Received: from ucsinet21.oracle.com (ucsinet21.oracle.com [156.151.31.93])
	by rcsinet15.oracle.com (Sentrion-MTA-4.2.2/Sentrion-MTA-4.2.2) with
	ESMTP id q3QHA5A4003270
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=OK)
	for <grub-devel@gnu.org>; Thu, 26 Apr 2012 17:10:06 GMT
Received: from acsmt358.oracle.com (acsmt358.oracle.com [141.146.40.158])
	by ucsinet21.oracle.com (8.14.4+Sun/8.14.4) with ESMTP id
	q3QHA5WM000442
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=NO)
	for <grub-devel@gnu.org>; Thu, 26 Apr 2012 17:10:05 GMT
Received: from abhmt111.oracle.com (abhmt111.oracle.com [141.146.116.63])
	by acsmt358.oracle.com (8.12.11.20060308/8.12.11) with ESMTP id
	q3QHA4LB005690
	for <grub-devel@gnu.org>; Thu, 26 Apr 2012 12:10:04 -0500
Received: from [10.32.201.46] (/166.147.112.149)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Thu, 26 Apr 2012 10:10:04 -0700
Subject: Re: RFC: UEFI/PXE and emulating grub-legacy-uefi-hacked behaviour
References: <CAHonLzhmt8U_H0vk3UPg-5pmsE3TdNQMi1OdaRg+0Qe53gUY7g@mail.gmail.com>
	<CAF-6-Q38QHQ-mZOdcxM1cYo1y9NmoN4hzy1yiODBv-DidmecSw@mail.gmail.com>
	<040FDB2A-4241-48C8-BCE3-D39A1786AE78@oracle.com>
	<CAF-6-Q24uJk2NzDgBuYg+1EuHMroiXxRoWXFTJT=TjMX6ejqtA@mail.gmail.com>
	<4F986102.8070106@gmail.com>
	<CAF-6-Q3zsWawEn_zs0NiGK6BzQYn6q+OPyVFYcRZam2V9MVeGw@mail.gmail.com>
	<BB30CFAB-F476-4C1A-A0B0-1CBDAEE1318A@oracle.com>
	<CAF-6-Q149gKdWBDw5dfMCuUVoQUFLcDQ37b_E667gVuef6Uw-Q@mail.gmail.com>
	<DFF7533A-132F-401D-B888-89EEDC8D55EA@oracle.com>
	<CAF-6-Q2TOoL+L-KCLBTFNFeLPYByegio-Ty5jqy95Uv214HZaQ@mail.gmail.com>
From: Seth Goldberg <seth.goldberg@oracle.com>
Content-Type: text/plain;
	charset=us-ascii
X-Mailer: iPhone Mail (9B179)
In-Reply-To: <CAF-6-Q2TOoL+L-KCLBTFNFeLPYByegio-Ty5jqy95Uv214HZaQ@mail.gmail.com>
Message-Id: <D41F5B3D-999D-4BE9-B39E-E5FA050A50BB@oracle.com>
Date: Thu, 26 Apr 2012 12:10:00 -0500
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Transfer-Encoding: quoted-printable
Mime-Version: 1.0 (1.0)
X-Source-IP: ucsinet21.oracle.com [156.151.31.93]
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 1)
X-Received-From: 148.87.113.117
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
X-List-Received-Date: Thu, 26 Apr 2012 17:10:17 -0000



On Apr 26, 2012, at 6:46 AM, Bean <bean123ch@gmail.com> wrote:

> On Thu, Apr 26, 2012 at 12:59 PM, Seth Goldberg
> <seth.goldberg@oracle.com> wrote:
>>=20
>>=20
>> On Apr 25, 2012, at 11:22 PM, Bean <bean123ch@gmail.com> wrote:
>>=20
>>> On Thu, Apr 26, 2012 at 12:10 PM, Seth Goldberg
>>> <seth.goldberg@oracle.com> wrote:
>>>>  How does this work around the issue?  I'm not seeing it -- we call SNP=
 directly.  We don't go through UDP or any other upper layers in efinet.  Wh=
en I did the investigation, I removed ALL other consumers of SNP manually vi=
a the efi shell before loading GRUB 2 and still saw packet loss.
>>>=20
>>> Hi,
>>>=20
>>> Normal OS has interrupt handler that removes the packet from nic
>>> buffer as soon as possible, but grub2 is basically single thread and
>>> use pull mode. So we should make the pulling loop as short as
>>> possible. In async mode, if a packet is not found, it has to returned
>>> to upper layer and retry, while in sync mode, the loop is inside the
>>> driver which make it more efficient. It's something like reading 100
>>> bytes from disk is much faster than 100 x 1 byte.
>>>=20
>>=20
>>  Marginally.  We still need to handle that packet inside grub once it is r=
eceived.  Besides, modern nic hardware has receive rings and overrun is rare=
 especially with non-pipelined tftp (unless there is a ton of broadcast or u=
nicast packets sent to the client while in grub which is unlikely in practic=
e, so I'm not seeing where the real benefit is here.  I can definitely under=
stand your finding inefficiencies in the uefi udp-snp (or in systems I've se=
en it's more like UDP-MNP-SNP), so no argument there, but for grub 2, it's a=
lready using the lowest level interface it can (without calling undi directl=
y).
>=20
> Hi,
>=20
> Well, it's possible that different uefi implementation has different
> issues, but at least this method works quite well for the machines I
> tested. I can send you a test program if you want to give it a try.

  Sure!  Thanks!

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

