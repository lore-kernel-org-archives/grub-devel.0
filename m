Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1RNBhD-00088s-9x
	for mharc-grub-devel@gnu.org; Sun, 06 Nov 2011 18:00:11 -0500
Received: from eggs.gnu.org ([140.186.70.92]:57386)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <seth.goldberg@oracle.com>) id 1RNBhB-00087a-9x
	for grub-devel@gnu.org; Sun, 06 Nov 2011 18:00:10 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <seth.goldberg@oracle.com>) id 1RNBhA-0006OS-5W
	for grub-devel@gnu.org; Sun, 06 Nov 2011 18:00:09 -0500
Received: from acsinet15.oracle.com ([141.146.126.227]:45305)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <seth.goldberg@oracle.com>) id 1RNBhA-0006MI-0h
	for grub-devel@gnu.org; Sun, 06 Nov 2011 18:00:08 -0500
Received: from ucsinet21.oracle.com (ucsinet21.oracle.com [156.151.31.93])
	by acsinet15.oracle.com (Switch-3.4.4/Switch-3.4.4) with ESMTP id
	pA6N03r4027421
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=OK)
	for <grub-devel@gnu.org>; Sun, 6 Nov 2011 23:00:04 GMT
Received: from acsmt356.oracle.com (acsmt356.oracle.com [141.146.40.156])
	by ucsinet21.oracle.com (8.14.4+Sun/8.14.4) with ESMTP id
	pA6N036F000930
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=NO)
	for <grub-devel@gnu.org>; Sun, 6 Nov 2011 23:00:03 GMT
Received: from abhmt104.oracle.com (abhmt104.oracle.com [141.146.116.56])
	by acsmt356.oracle.com (8.12.11.20060308/8.12.11) with ESMTP id
	pA6Mxw8c004995
	for <grub-devel@gnu.org>; Sun, 6 Nov 2011 16:59:58 -0600
Received: from [192.168.2.6] (/98.210.248.164)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Sun, 06 Nov 2011 14:59:57 -0800
Content-Type: text/plain; charset=utf-8
Mime-Version: 1.0 (Apple Message framework v1084)
Subject: Re: [RFC, RFT] Use ZFS embedding area
From: Seth Goldberg <seth.goldberg@oracle.com>
In-Reply-To: <4EB6F7DB.30408@gmail.com>
Date: Sun, 6 Nov 2011 14:59:59 -0800
Content-Transfer-Encoding: quoted-printable
Message-Id: <C0CE1DDC-5A90-4841-9C4F-125E9463E2A1@oracle.com>
References: <4EB6F7DB.30408@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.1084)
X-Source-IP: ucsinet21.oracle.com [156.151.31.93]
X-CT-RefId: str=0001.0A090202.4EB71175.0004,ss=1,re=0.000,fgs=0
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
X-List-Received-Date: Sun, 06 Nov 2011 23:00:10 -0000

Hi,

 Aside from a typo ("curently" -> "currently"), it looks great!  I vote =
for a commit :).

 --S

On Nov 6, 2011, at 1:10 PM, Vladimir '=CF=86-coder/phcoder' Serbinenko =
wrote:

> Attached patch makes it possible to install GRUB into ZFS partition or
> whole-disk ZFS sanely. May be dangerous so I recommend a VM and/or =
backup.
>=20
> --=20
> Regards
> Vladimir '=CF=86-coder/phcoder' Serbinenko
>=20
> <zfsembed.diff>_______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel


