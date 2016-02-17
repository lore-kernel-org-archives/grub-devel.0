Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1aVylZ-0001dc-CU
	for mharc-grub-devel@gnu.org; Wed, 17 Feb 2016 04:51:25 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:49422)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <tsoome@me.com>) id 1aVylT-0001VO-JR
	for grub-devel@gnu.org; Wed, 17 Feb 2016 04:51:23 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <tsoome@me.com>) id 1aVylQ-0000C2-D9
	for grub-devel@gnu.org; Wed, 17 Feb 2016 04:51:19 -0500
Received: from pv33p03im-asmtp001.me.com ([17.143.180.10]:48690)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <tsoome@me.com>) id 1aVylQ-0000Bo-36
	for grub-devel@gnu.org; Wed, 17 Feb 2016 04:51:16 -0500
Received: from [172.20.10.3] (230-47-71-217.dyn.estpak.ee [217.71.47.230])
	by pv33p03im-asmtp001.me.com
	(Oracle Communications Messaging Server 7.0.5.36.0 64bit (built Sep 8
	2015))
	with ESMTPSA id <0O2O007X4RCQC630@pv33p03im-asmtp001.me.com> for
	grub-devel@gnu.org; Wed, 17 Feb 2016 09:50:57 +0000 (GMT)
X-Proofpoint-Virus-Version: vendor=fsecure engine=2.50.10432:,,
	definitions=2016-02-17_06:,, signatures=0
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 spamscore=0
	clxscore=1015 suspectscore=0 malwarescore=0 phishscore=0 adultscore=0
	bulkscore=0 classifier=spam adjust=0 reason=mlx scancount=1
	engine=8.0.1-1510270003 definitions=main-1602170175
Content-type: text/plain; charset=us-ascii
MIME-version: 1.0 (Mac OS X Mail 9.2 \(3112\))
Subject: Re: [PATCH] sparc64: fix OF path names for sun4v systems
From: Toomas Soome <tsoome@me.com>
In-reply-to: <A0351DB6-8A26-44EA-AB77-C3C43AED0719@oracle.com>
Date: Wed, 17 Feb 2016 11:50:49 +0200
Content-transfer-encoding: quoted-printable
Message-id: <EECFE391-0B21-4FEB-BF0A-FE6440149D51@me.com>
References: <1455563481-87543-1-git-send-email-eric.snowberg@oracle.com>
	<CAA91j0X3aN0=12Zyx_NTCbFGKLbJPwo54Bg4sQeSTh8XieDz-g@mail.gmail.com>
	<A929A9FD-A74B-4EE8-B1E4-FE4050FAC19B@oracle.com>
	<56C3E7EB.7080606@gmail.com>
	<A0351DB6-8A26-44EA-AB77-C3C43AED0719@oracle.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.3112)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x
X-Received-From: 17.143.180.10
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
X-List-Received-Date: Wed, 17 Feb 2016 09:51:23 -0000


> On 17. veebr 2016, at 8:45, Seth Goldberg <seth.goldberg@oracle.com> =
wrote:
>>=20
>> disk0 /pci@308/pci@1/usb@0/hub@1/storage@1/disk@0
>=20
> Devaliases are not guaranteed to be there for all devices.  It is =
highly dependent on the system vendor to create them and we certainly =
have systems with disk drives that have no aliases.
>=20

guest LDOMS do not have aliases set up, unless admin will create them.

rgds,
toomas


