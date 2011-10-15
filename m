Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1RF8Og-0007Iz-C4
	for mharc-grub-devel@gnu.org; Sat, 15 Oct 2011 13:51:46 -0400
Received: from eggs.gnu.org ([140.186.70.92]:33222)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <seth.goldberg@oracle.com>) id 1RF8Oe-0007I9-5f
	for grub-devel@gnu.org; Sat, 15 Oct 2011 13:51:45 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <seth.goldberg@oracle.com>) id 1RF8Oc-0007xc-Ml
	for grub-devel@gnu.org; Sat, 15 Oct 2011 13:51:44 -0400
Received: from acsinet15.oracle.com ([141.146.126.227]:62972)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <seth.goldberg@oracle.com>) id 1RF8Oc-0007xX-Bk
	for grub-devel@gnu.org; Sat, 15 Oct 2011 13:51:42 -0400
Received: from acsinet22.oracle.com (acsinet22.oracle.com [141.146.126.238])
	by acsinet15.oracle.com (Switch-3.4.4/Switch-3.4.4) with ESMTP id
	p9FHpcsN032357
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=OK)
	for <grub-devel@gnu.org>; Sat, 15 Oct 2011 17:51:40 GMT
Received: from acsmt358.oracle.com (acsmt358.oracle.com [141.146.40.158])
	by acsinet22.oracle.com (8.14.4+Sun/8.14.4) with ESMTP id
	p9FHpcw2012111
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=NO)
	for <grub-devel@gnu.org>; Sat, 15 Oct 2011 17:51:38 GMT
Received: from abhmt102.oracle.com (abhmt102.oracle.com [141.146.116.54])
	by acsmt358.oracle.com (8.12.11.20060308/8.12.11) with ESMTP id
	p9FHpWNa032431
	for <grub-devel@gnu.org>; Sat, 15 Oct 2011 12:51:33 -0500
Received: from [192.168.2.2] (/98.210.248.164)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Sat, 15 Oct 2011 10:51:32 -0700
Subject: Re: getroot for ZFS without libzfs?
References: <624ACA48-86E4-4ECB-A975-A47B1FB7F7E6@gmail.com>
	<CAOfDtXOFuXCsPQ3A4MrYz1+XjgQOECZqs009ackzi4V2r5=SYw@mail.gmail.com>
From: Seth Goldberg <seth.goldberg@oracle.com>
Content-Type: text/plain;
	charset=us-ascii
X-Mailer: iPad Mail (9A334)
In-Reply-To: <CAOfDtXOFuXCsPQ3A4MrYz1+XjgQOECZqs009ackzi4V2r5=SYw@mail.gmail.com>
Message-Id: <C36D84C7-AF74-4D0F-8EA5-98D761F2C0A1@oracle.com>
Date: Sat, 15 Oct 2011 10:51:32 -0700
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Transfer-Encoding: quoted-printable
Mime-Version: 1.0 (1.0)
X-Source-IP: acsinet22.oracle.com [141.146.126.238]
X-Auth-Type: Internal IP
X-CT-RefId: str=0001.0A090202.4E99C82C.0055:SCFMA922111,ss=1,re=-4.000,fgs=0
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
X-List-Received-Date: Sat, 15 Oct 2011 17:51:45 -0000

Hi again,

  Also: can we please retain the liners usage for those platforms that actua=
lly have it and that would rather use it?  I can certainly understand the de=
sire to eliminate it for platforms that don't have or don't want to port it,=
 but eliminating it from all platforms is overkill.

  Thanks,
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

