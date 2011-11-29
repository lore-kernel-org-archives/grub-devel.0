Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1RVHH9-0004bt-9a
	for mharc-grub-devel@gnu.org; Tue, 29 Nov 2011 01:34:43 -0500
Received: from eggs.gnu.org ([140.186.70.92]:56057)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <seth.goldberg@oracle.com>) id 1RVHH6-0004QU-0q
	for grub-devel@gnu.org; Tue, 29 Nov 2011 01:34:40 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <seth.goldberg@oracle.com>) id 1RVHH4-0005t5-P2
	for grub-devel@gnu.org; Tue, 29 Nov 2011 01:34:39 -0500
Received: from acsinet15.oracle.com ([141.146.126.227]:49485)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <seth.goldberg@oracle.com>) id 1RVHH4-0005sv-Ga
	for grub-devel@gnu.org; Tue, 29 Nov 2011 01:34:38 -0500
Received: from ucsinet21.oracle.com (ucsinet21.oracle.com [156.151.31.93])
	by acsinet15.oracle.com (Switch-3.4.4/Switch-3.4.4) with ESMTP id
	pAT6YauH007562
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=OK)
	for <grub-devel@gnu.org>; Tue, 29 Nov 2011 06:34:37 GMT
Received: from acsmt358.oracle.com (acsmt358.oracle.com [141.146.40.158])
	by ucsinet21.oracle.com (8.14.4+Sun/8.14.4) with ESMTP id
	pAT6YZgL026543
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=NO)
	for <grub-devel@gnu.org>; Tue, 29 Nov 2011 06:34:36 GMT
Received: from abhmt111.oracle.com (abhmt111.oracle.com [141.146.116.63])
	by acsmt358.oracle.com (8.12.11.20060308/8.12.11) with ESMTP id
	pAT6YUcr024128
	for <grub-devel@gnu.org>; Tue, 29 Nov 2011 00:34:30 -0600
Received: from dhcp-amer-vpn-rmdc-anyconnect-10-159-165-239.vpn.oracle.com
	(/10.159.165.239) by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Mon, 28 Nov 2011 22:34:29 -0800
Content-Type: text/plain; charset=utf-8
Mime-Version: 1.0 (Apple Message framework v1084)
Subject: Re: [PATCH, RFC, RFT] Mactel integration
From: Seth Goldberg <seth.goldberg@oracle.com>
In-Reply-To: <4ED409C8.1000307@gmail.com>
Date: Mon, 28 Nov 2011 22:34:31 -0800
Content-Transfer-Encoding: quoted-printable
Message-Id: <36DA8C1F-F042-48E9-A552-3B1C076306DA@oracle.com>
References: <4ED38BC0.6090100@gmail.com> <4ED409C8.1000307@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.1084)
X-Source-IP: ucsinet21.oracle.com [156.151.31.93]
X-CT-RefId: str=0001.0A090204.4ED47CFD.0068,ss=1,re=0.000,fgs=0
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
X-List-Received-Date: Tue, 29 Nov 2011 06:34:41 -0000


On Nov 28, 2011, at 2:23 PM, Vladimir '=CF=86-coder/phcoder' Serbinenko =
wrote:

> On 28.11.2011 14:25, Vladimir '=CF=86-coder/phcoder' Serbinenko wrote:
>> Hello all. Based on the information from =
http://mjg59.dreamwidth.org/7468.html I intend to add support for such =
install. It requires a small HFS+ volume mounted at /boot/mactel. I also =
simplify handling of EFI directories by adding explicit option to =
specify it and removing some "compatibility" kludges (they don't make =
anything compatible with anything since "old behaviour" was mostly not =
to install at all) which made the code in question difficult to =
maintain. Patch attached and branch "mactel" pushed.
> Now attached the right patch.
>> I've tested only as far as to see the appropriate directory structure =
in place. Can anybody test it on real mac?
>>=20
>=20

  The only thing I'd suggest, after some more thought, is to remove =
--efi-directory and just use the install_device (the non-option arg =
given to grub-install) as the EFI directory -- this is also =
most-consistent with the usage a user might expect (IMHO).

 --S


