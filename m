Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1S64MA-0004OV-0W
	for mharc-grub-devel@gnu.org; Fri, 09 Mar 2012 13:15:58 -0500
Received: from eggs.gnu.org ([208.118.235.92]:41332)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1S64M6-0004Nu-TU
	for grub-devel@gnu.org; Fri, 09 Mar 2012 13:15:56 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1S64M1-0007Ab-V8
	for grub-devel@gnu.org; Fri, 09 Mar 2012 13:15:54 -0500
Received: from mail-wi0-f177.google.com ([209.85.212.177]:45518)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1S64M1-0007AP-JW
	for grub-devel@gnu.org; Fri, 09 Mar 2012 13:15:49 -0500
Received: by wibhj13 with SMTP id hj13so600013wib.12
	for <grub-devel@gnu.org>; Fri, 09 Mar 2012 10:15:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	bh=bAQMT+MJ8VPgCQmuzR2dsmEQ0wmOkheHVFjZK5yczbI=;
	b=IQIoN9/aAdZJUYimEnH5S+3ZTjggQ+r90lcLJiU1hAcnFLcrPkIvG6qHHhDzzMX8OG
	5XTqfZi0xah9toTr1CkB7654lSoZvReu7CeUkyxiA/CVstT36L4yBVFh7sVl+xqAmTcu
	8eRbgLGnR//wbqns8OCrRXPMM/KKSNVTcwmer4mi+9ima1J8t8w8ZQ5CsMRpPJrBAgtZ
	nfsklI7p4gaLQ2UeLM0nLkjh1m1xR6yV6cTAbIKpYzFYi2cA6yJ06gi0eXZuhyuNv4tz
	dW3oC+aa/0Wi80+KkM/0jZTimS3l1BwpRfP7zw5Aj1IuYfcDvtiXcurdMbNa6zflJ45B
	Gt5A==
Received: by 10.180.76.74 with SMTP id i10mr4464035wiw.2.1331316947329;
	Fri, 09 Mar 2012 10:15:47 -0800 (PST)
Received: from fedora.x201.phnet (60-68.203-62.cust.bluewin.ch. [62.203.68.60])
	by mx.google.com with ESMTPS id n15sm6961169wiw.6.2012.03.09.10.15.45
	(version=TLSv1/SSLv3 cipher=OTHER);
	Fri, 09 Mar 2012 10:15:46 -0800 (PST)
Message-ID: <4F5A48CF.50607@gmail.com>
Date: Fri, 09 Mar 2012 19:15:43 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:10.0) Gecko/20120131 Thunderbird/10.0
MIME-Version: 1.0
To: Lennart Sorensen <lsorense@csclub.uwaterloo.ca>, 
	The development of GRUB 2 <grub-devel@gnu.org>, Marco d'Itri <md@Linux.IT>
Subject: Re: grub-probe seems to be having problems
References: <4F52947C.3010500@gmail.com>
	<20120305200729.GE14853@caffeine.csclub.uwaterloo.ca>
	<4F58F082.1090504@gmail.com>
	<20120308190102.GT14853@caffeine.csclub.uwaterloo.ca>
	<4F590500.3040101@gmail.com>
	<20120308201506.GU14853@caffeine.csclub.uwaterloo.ca>
	<4F594A95.9060103@gmail.com>
	<20120309153907.GX14853@caffeine.csclub.uwaterloo.ca>
	<20120309154342.GY14853@caffeine.csclub.uwaterloo.ca>
	<4F5A2667.1000908@gmail.com>
	<20120309160538.GA14853@caffeine.csclub.uwaterloo.ca>
In-Reply-To: <20120309160538.GA14853@caffeine.csclub.uwaterloo.ca>
X-Enigmail-Version: 1.3.5
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig9497CE2387B78402AD830A34"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 209.85.212.177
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
X-List-Received-Date: Fri, 09 Mar 2012 18:15:56 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig9497CE2387B78402AD830A34
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 09.03.2012 17:05, Lennart Sorensen wrote:
> Attached is the first 512bytes of each disk (so partition table), and
> the first 64k of each partition and I believe the last 64k of each
> partition. The raid meta data appears to be in the first 64k of each
> partition. I have spared the grub-devel list from getting those.=20
The thing is: raid_disks =3D 2 in your metadata. I don't know how this
could be correct or how you could land with such a config.
@md: The problem is following: Lennart has a raid 1 on 3 disks, however
raid_disks in sdd2 is 2 and dev_roles contains only [0, 1, -1, -1, ...],
dev_number is 0
sda2 and sdb2 contain proper raid_disks=3D3, dev_roles=3D[0,1,2,-1,-1,..]=

and dev_number=3D 0 respectively 1. It looks to me as a seriously damaged=

metadata but apparently mdadm has no problem
@Lennart: did you dd one disk to another or done something like this?

root@rceng03new:~# mdadm --detail /dev/md0
/dev/md0:
        Version : 1.2
  Creation Time : Wed Feb  8 14:39:24 2012
     Raid Level : raid1
     Array Size : 976884 (954.15 MiB 1000.33 MB)
  Used Dev Size : 976884 (954.15 MiB 1000.33 MB)
   Raid Devices : 3
  Total Devices : 3
    Persistence : Superblock is persistent

    Update Time : Thu Mar  1 15:02:06 2012
          State : clean
 Active Devices : 3
Working Devices : 3
 Failed Devices : 0
  Spare Devices : 0

           Name : rceng03new:0  (local to host rceng03new)
           UUID : 88d43dc8:2888fece:34c1486f:49caa398
         Events : 74

    Number   Major   Minor   RaidDevice State
       0       8        2        0      active sync   /dev/sda2
       1       8       18        1      active sync   /dev/sdb2
       2       8       50        2      active sync   /dev/sdd2



--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enig9497CE2387B78402AD830A34
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.12 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAk9aSM8ACgkQNak7dOguQgka4QEAuBICzxpiBeXiJKT4gyBTeZyy
R1BdNB5fZ7xaAm86IRIA/irNWJjYI6C7tJj9Dc7mkFlHHvM2JoNZd9J87/AduSwc
=Mbiq
-----END PGP SIGNATURE-----

--------------enig9497CE2387B78402AD830A34--

