Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1RF8Kr-0006pl-Nk
	for mharc-grub-devel@gnu.org; Sat, 15 Oct 2011 13:47:49 -0400
Received: from eggs.gnu.org ([140.186.70.92]:55910)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <seth.goldberg@oracle.com>) id 1RF8Ko-0006pe-RL
	for grub-devel@gnu.org; Sat, 15 Oct 2011 13:47:47 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <seth.goldberg@oracle.com>) id 1RF8Kn-0007Qz-IA
	for grub-devel@gnu.org; Sat, 15 Oct 2011 13:47:46 -0400
Received: from rcsinet15.oracle.com ([148.87.113.117]:41517)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <seth.goldberg@oracle.com>) id 1RF8Kn-0007QU-Af
	for grub-devel@gnu.org; Sat, 15 Oct 2011 13:47:45 -0400
Received: from acsinet21.oracle.com (acsinet21.oracle.com [141.146.126.237])
	by rcsinet15.oracle.com (Switch-3.4.4/Switch-3.4.4) with ESMTP id
	p9FHlbGH020282
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=OK)
	for <grub-devel@gnu.org>; Sat, 15 Oct 2011 17:47:39 GMT
Received: from acsmt358.oracle.com (acsmt358.oracle.com [141.146.40.158])
	by acsinet21.oracle.com (8.14.4+Sun/8.14.4) with ESMTP id
	p9FHlbsJ023875
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=NO)
	for <grub-devel@gnu.org>; Sat, 15 Oct 2011 17:47:37 GMT
Received: from abhmt106.oracle.com (abhmt106.oracle.com [141.146.116.58])
	by acsmt358.oracle.com (8.12.11.20060308/8.12.11) with ESMTP id
	p9FHlVV7030910
	for <grub-devel@gnu.org>; Sat, 15 Oct 2011 12:47:32 -0500
Received: from [192.168.2.2] (/98.210.248.164)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Sat, 15 Oct 2011 10:47:31 -0700
Subject: Re: getroot for ZFS without libzfs?
References: <624ACA48-86E4-4ECB-A975-A47B1FB7F7E6@gmail.com>
	<CAOfDtXOFuXCsPQ3A4MrYz1+XjgQOECZqs009ackzi4V2r5=SYw@mail.gmail.com>
From: Seth Goldberg <seth.goldberg@oracle.com>
Content-Type: text/plain;
	charset=us-ascii
X-Mailer: iPad Mail (9A334)
In-Reply-To: <CAOfDtXOFuXCsPQ3A4MrYz1+XjgQOECZqs009ackzi4V2r5=SYw@mail.gmail.com>
Message-Id: <DBAE4FC5-08F4-49F3-AA1C-8E2E254D733B@oracle.com>
Date: Sat, 15 Oct 2011 10:47:31 -0700
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Transfer-Encoding: quoted-printable
Mime-Version: 1.0 (1.0)
X-Source-IP: acsinet21.oracle.com [141.146.126.237]
X-Auth-Type: Internal IP
X-CT-RefId: str=0001.0A090204.4E99C73B.0108:SCFMA922111,ss=1,re=-4.000,fgs=0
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
X-List-Received-Date: Sat, 15 Oct 2011 17:47:48 -0000

Hi,

  Have you tested this with phcoder's experimental zfs branch that has mirro=
ring support?  What is the device node list used for? To list devices that e=
ach need grub installed, or for something else?

  --S

On Oct 15, 2011, at 9:59 AM, Robert Millan <rmh@gnu.org> wrote:

> Hi,
>=20
> Please test / comment on proof-of-concept attached patch, it gets rid
> of libzfs dependency in GRUB.
>=20
> The approach is to implement a disk abstraction, like LVM does, but in
> this case a very simple one (passthrough).  Then grub-probe et al can
> obtain their information from this abstraction layer like they
> currently do with LVM or mdRAID, but they don't need the device node
> list anymore (since it's filled with a full scan, as with LVM).
>=20
> --=20
> Robert Millan
> <zfs.diff>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel

