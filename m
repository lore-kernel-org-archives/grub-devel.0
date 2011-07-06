Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1QeUnp-0000YT-8V
	for mharc-grub-devel@gnu.org; Wed, 06 Jul 2011 12:18:17 -0400
Received: from eggs.gnu.org ([140.186.70.92]:58248)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <seth.goldberg@oracle.com>) id 1QeUnl-0000XY-Q7
	for grub-devel@gnu.org; Wed, 06 Jul 2011 12:18:15 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <seth.goldberg@oracle.com>) id 1QeUng-0005WY-SP
	for grub-devel@gnu.org; Wed, 06 Jul 2011 12:18:13 -0400
Received: from rcsinet15.oracle.com ([148.87.113.117]:60258)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <seth.goldberg@oracle.com>) id 1QeUng-0005WQ-H5
	for grub-devel@gnu.org; Wed, 06 Jul 2011 12:18:08 -0400
Received: from rtcsinet21.oracle.com (rtcsinet21.oracle.com [66.248.204.29])
	by rcsinet15.oracle.com (Switch-3.4.4/Switch-3.4.4) with ESMTP id
	p66GI3qF003839
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=OK)
	for <grub-devel@gnu.org>; Wed, 6 Jul 2011 16:18:05 GMT
Received: from acsmt356.oracle.com (acsmt356.oracle.com [141.146.40.156])
	by rtcsinet21.oracle.com (8.14.4+Sun/8.14.4) with ESMTP id
	p66GI22f010004
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=NO)
	for <grub-devel@gnu.org>; Wed, 6 Jul 2011 16:18:03 GMT
Received: from abhmt107.oracle.com (abhmt107.oracle.com [141.146.116.59])
	by acsmt356.oracle.com (8.12.11.20060308/8.12.11) with ESMTP id
	p66GHv2W024472
	for <grub-devel@gnu.org>; Wed, 6 Jul 2011 11:17:57 -0500
Received: from [10.71.86.177] (/166.205.137.45)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Wed, 06 Jul 2011 09:17:56 -0700
Subject: Re: Determining boot server and own IP on sparc64-ieee1275
References: <4E145160.2040203@gmail.com>
From: Seth Goldberg <seth.goldberg@oracle.com>
Content-Type: text/plain;
	charset=utf-8
X-Mailer: iPhone Mail (8J2)
In-Reply-To: <4E145160.2040203@gmail.com>
Message-Id: <7D78F662-A900-4332-886C-34A3636BE627@oracle.com>
Date: Wed, 6 Jul 2011 09:17:49 -0700
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Transfer-Encoding: quoted-printable
Mime-Version: 1.0 (iPhone Mail 8J2)
X-Source-IP: rtcsinet21.oracle.com [66.248.204.29]
X-CT-RefId: str=0001.0A090208.4E148ABD.0124:SCFSTAT5015188, ss=1, re=-4.000,
	fgs=0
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
X-List-Received-Date: Wed, 06 Jul 2011 16:18:15 -0000

Hi,

  I'll try to gather this info for you.

  --S

On Jul 6, 2011, at 5:13 AM, Vladimir '=CF=86-coder/phcoder' Serbinenko<phcod=
er@gmail.com> wrote:

> Hello, David. I'm currently working on improving network support in
> GRUB2.  On IEEE1275 we use read/write functions to receive/send packets
> in conjunction with a IP+UDP+ARP+BOOTP+TFTP implementation. On IBM
> machines when netbooted we get BOOTP/DHCP reply use by IEEE1275 in
> "bootppkt" property which allows us to easily, reliably and
> automatically configure GRUB to continue loading from the same server
> using same network parameters. However on my Sun Netra X1 I have to use
> RARP and I haven't found the network boot configuration in device tree.
> So my questions are:
> 1) Is there any way to retrieve client and server IP on sparc64 used by
> IEEE1275 or do we have to redo RARP ourselves?
> According to a web search newer sparc machines use BOOTP or DHCP instead
> of or as an alternative to RARP.
> 2) Do they store bootp reply in some property?
> 3) If they don't is there a way to at least determine which protocol was
> used (RARP, BOOTP or DHCP)?
> Thank you in advance.
>=20
> --=20
> Regards
> Vladimir '=CF=86-coder/phcoder' Serbinenko
>=20
>=20
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel

