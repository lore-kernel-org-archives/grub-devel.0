Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Q6zpG-0000Fh-1Z
	for mharc-grub-devel@gnu.org; Tue, 05 Apr 2011 02:33:18 -0400
Received: from [140.186.70.92] (port=52690 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Q6zpD-0000CS-2h
	for grub-devel@gnu.org; Tue, 05 Apr 2011 02:33:17 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <seth.goldberg@oracle.com>) id 1Q6zpB-0003Kr-NZ
	for grub-devel@gnu.org; Tue, 05 Apr 2011 02:33:14 -0400
Received: from rcsinet10.oracle.com ([148.87.113.121]:19460)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <seth.goldberg@oracle.com>) id 1Q6zpB-0003K3-Ht
	for grub-devel@gnu.org; Tue, 05 Apr 2011 02:33:13 -0400
Received: from rcsinet13.oracle.com (rcsinet13.oracle.com [148.87.113.125])
	by rcsinet10.oracle.com (Switch-3.4.2/Switch-3.4.2) with ESMTP id
	p356X9BC025931
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=OK)
	for <grub-devel@gnu.org>; Tue, 5 Apr 2011 06:33:10 GMT
Received: from acsmt358.oracle.com (acsmt358.oracle.com [141.146.40.158])
	by rcsinet13.oracle.com (Switch-3.4.2/Switch-3.4.1) with ESMTP id
	p356X8tJ021412
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=NO)
	for <grub-devel@gnu.org>; Tue, 5 Apr 2011 06:33:08 GMT
Received: from abhmt002.oracle.com (abhmt002.oracle.com [141.146.116.11])
	by acsmt358.oracle.com (8.12.11.20060308/8.12.11) with ESMTP id
	p356X72S028434
	for <grub-devel@gnu.org>; Tue, 5 Apr 2011 01:33:07 -0500
Received: from [192.168.2.13] (/108.13.152.23)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Mon, 04 Apr 2011 23:33:07 -0700
References: <202218.1487.qm@web120001.mail.ne1.yahoo.com>
In-Reply-To: <202218.1487.qm@web120001.mail.ne1.yahoo.com>
Mime-Version: 1.0 (iPad Mail 8G4)
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain;
	charset=us-ascii
Message-Id: <620C372B-B2A3-40DE-BA70-2475DF052A89@oracle.com>
Cc: "grub-devel@gnu.org" <grub-devel@gnu.org>
X-Mailer: iPad Mail (8G4)
From: Seth Goldberg <seth.goldberg@oracle.com>
Date: Mon, 4 Apr 2011 23:32:51 -0700
To: The development of GNU GRUB <grub-devel@gnu.org>
X-Source-IP: acsmt358.oracle.com [141.146.40.158]
X-Auth-Type: Internal IP
X-CT-RefId: str=0001.0A090202.4D9AB7A4.00AF:SCFSTAT5015188,ss=1,fgs=0
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
X-Received-From: 148.87.113.121
Subject: Re: Grub2 EFI: Image loading from USB takes too long
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 05 Apr 2011 06:33:17 -0000

It's not just USB.  Loading large files via UEFI with GRUB2 takes an extreme=
ly long time.  One of the things phcoder suggested was changing the cache si=
ze, which you've done.  Od love to see a larger cache committed to the trunk=
 so UEFI platforms can benefit when large files need to be read by GRUB2 (as=
suming no other side effects)!

  --S

On Apr 4, 2011, at 10:33 PM, Aravind Srinivasan <aravind_s_873@yahoo.com> wr=
ote:

>=20
> Hi,
>=20
> I am trying Grub2 EFI - this is on a custom platform. On 1.99-rc1, compare=
d to=20
> Legacy grub, loading image, in particular initrd image from a USB takes a v=
ery=20
> long.  Our initrd image is about 160M and it is taking about 2 mins to loa=
d this=20
> image. Turning on "set debug=3Dall" in the grub.cfg file, I see that all t=
he time=20
> is being spent in reading the USB. Looking at the source, I think the issu=
e is=20
> the value set for GRUB_DISK_CACHE_SIZE in include/grub/disk.h
> Currently this is what it is set to:
>=20
> include/grub/disk.h
> <snip>
> /* The size of a disk cache in sector units.  */
> #define GRUB_DISK_CACHE_SIZE   8=20
> #define GRUB_DISK_CACHE_BITS   3      =20
> <snip>
>=20
> I tried changing this value to 8192 - and the time it took to load the sam=
e=20
> image came down to 10 secs !=20
> /* The size of a disk cache in sector units.  */
> #define GRUB_DISK_CACHE_SIZE   8192=20
> #define GRUB_DISK_CACHE_BITS   13      =20
>=20
> I am not sure of the reason for setting the cache size to a low value and a=
ny=20
> possible issues in increasing this size. Appreciate any input on this.
>=20
> Thanks,
> -Aravind
> Insert mode
>=20
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel

