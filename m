Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1YNOrx-00005d-Sj
	for mharc-grub-devel@gnu.org; Mon, 16 Feb 2015 11:50:01 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:46468)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <tsoome@me.com>) id 1YNJR4-0008GN-86
	for grub-devel@gnu.org; Mon, 16 Feb 2015 06:01:58 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <tsoome@me.com>) id 1YNJQz-0003lo-8i
	for grub-devel@gnu.org; Mon, 16 Feb 2015 06:01:54 -0500
Received: from nk11p03mm-asmtpout001.mac.com ([17.158.232.236]:62847
	helo=nk11p03mm-asmtp001.mac.com)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <tsoome@me.com>) id 1YNJQz-0003l1-2d
	for grub-devel@gnu.org; Mon, 16 Feb 2015 06:01:49 -0500
Received: from 72-11-196-88.dyn.estpak.ee
	(72-11-196-88.dyn.estpak.ee [88.196.11.72]) by
	nk11p03mm-asmtp001.mac.com
	(Oracle Communications Messaging Server 7.0.5.35.0 64bit (built Dec 4
	2014))
	with ESMTPSA id <0NJV00BSB2MS3N20@nk11p03mm-asmtp001.mac.com> for
	grub-devel@gnu.org; Mon, 16 Feb 2015 11:01:44 +0000 (GMT)
X-Proofpoint-Virus-Version: vendor=fsecure
	engine=2.50.10432:5.13.68,1.0.33,0.0.0000
	definitions=2015-02-16_01:2015-02-14, 2015-02-15,
	1970-01-01 signatures=0
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 spamscore=0
	suspectscore=11 phishscore=0 adultscore=0 bulkscore=0 classifier=spam
	adjust=0
	reason=mlx scancount=1 engine=7.0.1-1412110000
	definitions=main-1502160109
Content-type: text/plain; charset=utf-8
MIME-version: 1.0 (Mac OS X Mail 8.2 \(2070.6\))
Subject: Re: latest grub2 & unaligned pointer in gfxmenu
From: Toomas Soome <tsoome@me.com>
In-reply-to: <54E1A6E8.7070902@gmail.com>
Date: Mon, 16 Feb 2015 13:01:39 +0200
Content-transfer-encoding: quoted-printable
Message-id: <388FE64A-7A5B-4126-A52A-1CB1DF9D8EE8@me.com>
References: <6DC188A9-830D-4B44-8444-83A52B768F4A@me.com>
	<01167E52-2B3A-4BAB-AFED-7DAACBCBE3D8@me.com>
	<54E1A6E8.7070902@gmail.com>
To: =?utf-8?Q?Vladimir_=27=CF=86-coder/phcoder=27_Serbinenko?=
	<phcoder@gmail.com>
X-Mailer: Apple Mail (2.2070.6)
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 17.158.232.236
X-Mailman-Approved-At: Mon, 16 Feb 2015 11:50:00 -0500
Cc: The development of GRUB 2 <grub-devel@gnu.org>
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
X-List-Received-Date: Mon, 16 Feb 2015 11:01:58 -0000


> On 16.02.2015, at 10:14, Vladimir '=CF=86-coder/phcoder' Serbinenko =
<phcoder@gmail.com> wrote:
>=20
> On 15.02.2015 16:57, Toomas Soome wrote:
>>=20
>> ah, nevermind the gfxmenu;
>>=20
>> the bug was triggered by [ -s filename ] test, with non-existing =
file. what happens is that grub_zfs_open() will get an error,  calls =
zfs_unmount and returns error code. then grub_file_open() jumps to fail_ =
label, calls grub_file_close(), which in turn gets back to zfs_unmount() =
and you get null pointer dereferences.=20
>>=20
>> so, the bug is about zfs_unmount() function and the fix is also =
simple, zfs_unmount should return if data =3D=3D NULL.
>>=20
> Sorry, it doesn't make any sense. In kern/file.c at fail label you =
have:
>  if (device)
>    grub_device_close (device);
>=20
>  /* if (net) grub_net_close (net);  */
>=20
>  grub_free (file);
>=20
>  grub_memcpy (grub_file_filters_enabled, grub_file_filters_all,
> 	       sizeof (grub_file_filters_enabled));
>=20
> Which has only grub_free, no grub_file_close call. Do you see sth
> different there?
> What kind of ZFS is it? Is it a simple one-device one or something =
more
> complicated?


ah, damn, i forgot to check against master branch, yes indeed, =
kern/file.c is different, apparently I have messed it up somehow:D with =
current version from master it makes more sense;) time to double check =
the git diff master;)

the zfs layout itself does not matter, the defect appeared on both =
single disk and raidz, as the root cause was the an attempt to =
dereference NULL pointer as an result of second call to zfs_unmount. but =
as we already established, somehow the grub_file_open() code itself was =
missing update and current code should help to prevent it (altho I would =
still have NULL pointer check in zfs_unmount() ;)

so, sorry for noise:)

rgds,
toomas=

