Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1PWeBr-0001mz-NJ
	for mharc-grub-devel@gnu.org; Sat, 25 Dec 2010 19:10:23 -0500
Received: from [140.186.70.92] (port=49981 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1PWeBp-0001lw-0Y
	for grub-devel@gnu.org; Sat, 25 Dec 2010 19:10:21 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1PWeBn-0004Xh-EL
	for grub-devel@gnu.org; Sat, 25 Dec 2010 19:10:20 -0500
Received: from mail-wy0-f169.google.com ([74.125.82.169]:39014)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1PWeBn-0004XW-7x
	for grub-devel@gnu.org; Sat, 25 Dec 2010 19:10:19 -0500
Received: by wyj26 with SMTP id 26so7994818wyj.0
	for <grub-devel@gnu.org>; Sat, 25 Dec 2010 16:10:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:subject:x-enigmail-version:content-type;
	bh=ciG/RcYZcCsNkLXOWR4QbWEd8+bYt+mAJzOe6xy4IGM=;
	b=iBx99B+kCn0/ZloxzwpERgEq+796Kb0GVnBolXYfPQ56Hrxm5y7+zaznGzo7wfP5m/
	SsL6e+Dj/c75pjdgT6GxjcGOiCfIVJu4+Qe2+/b63Dy9aIqVgCFfnYe15B5A86+cTrNq
	ziUi/vRn7xLtkHgs9gdV58HjcXrfxNqKNgbIY=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject
	:x-enigmail-version:content-type;
	b=ohBmx0/SmucHFpDgX/4bCmFYK+kvm2HaqbivBQLdwDih4aWSpV4yB5dSDONbWB5nfl
	NF7ibEROAgu6COEO9/A3HWmp8oe6zOUuU69UG30Hs/T93pEcIGqAflRtobYqD+Ue8wjl
	nu666qIJcISW0GHxyA5ILCtzNEtQ1Hzpf3BJk=
Received: by 10.216.155.75 with SMTP id i53mr5365018wek.27.1293322218225;
	Sat, 25 Dec 2010 16:10:18 -0800 (PST)
Received: from debian.bg45.phnet (12-131.62-81.cust.bluewin.ch [81.62.131.12])
	by mx.google.com with ESMTPS id
	m13sm7256459wbz.21.2010.12.25.16.10.12
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Sat, 25 Dec 2010 16:10:17 -0800 (PST)
Message-ID: <4D1687D3.9070906@gmail.com>
Date: Sun, 26 Dec 2010 01:09:55 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux x86_64; en-US;
	rv:1.9.1.16) Gecko/20101211 Icedove/3.0.11
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>, 
	Christian Franke <Christian.Franke@t-online.de>
X-Enigmail-Version: 1.0.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig6CF7C6D702E70EA607DD2898"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Cc: 
Subject: AHCI, BtrFS, SquashFS, FreeDOS, Plan9 and RomFS in experimental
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
X-List-Received-Date: Sun, 26 Dec 2010 00:10:21 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig6CF7C6D702E70EA607DD2898
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Hello, all. Some new stuff in experimental. Filesystems don't really
need any comment.
ata.mod was splitted into ata.mod and pata.mod since AHCI uses ATA too.
So now it's --disk-module=3D(pata|ahci|native) where native is a special
keyword to include all native disk drivers and dependencies (ahci, pata,
uhci,ohci, usbms currently). To switch from biosdisk to ahci "on the fly"=
:
insmod ahci
prefix=3D(ahciX,Y)/Z
Example of freedos booting:
menuentry "Freedos" {
   root=3Dhd0,msdos1
   freedos /kernel.sys
}
Example of plan9 loading:
menuentry "Plan9" {
          root=3Dhd0,msdos1,plan1
          plan9 -m hd0=3DsdC0 /9pcf 'bootargs=3Dlocal!#S/sdC0/fossil'
'bootdisk=3Dlocal!#S/sdC0/fossil' '*nodumpstack=3D1' '*nomp=3D1' 'dmamode=
=3Dask'
'partition=3Dnew' 'mouseport=3Dps2' 'monitor=3Dxga' 'vgasize=3D640x480x8'=

}
Both Plan9 and FreeDos use BIOS calls so they are restricted to i386-pc.
Both boot protocols are archaic and don't even include a way to pass
memory map.

--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enig6CF7C6D702E70EA607DD2898
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.10 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAk0Wh9MACgkQNak7dOguQglv5gD+JoLKukbijfiNk85ki96QtAJi
dP9Ik/ZUPWlWDbh9F5ABAI9hW6n3Dhcf0Uunrw6qQBzE+bxaR3LKxtL/svH4BM9o
=NwZr
-----END PGP SIGNATURE-----

--------------enig6CF7C6D702E70EA607DD2898--

