Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VwxQs-0001jw-0p
	for mharc-grub-devel@gnu.org; Sat, 28 Dec 2013 12:12:14 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:41100)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VwxQo-0001jW-UQ
	for grub-devel@gnu.org; Sat, 28 Dec 2013 12:12:11 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VwxQm-0007am-S6
	for grub-devel@gnu.org; Sat, 28 Dec 2013 12:12:10 -0500
Received: from mail-wi0-x22f.google.com ([2a00:1450:400c:c05::22f]:61580)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VwxQm-0007ZN-Ky
	for grub-devel@gnu.org; Sat, 28 Dec 2013 12:12:08 -0500
Received: by mail-wi0-f175.google.com with SMTP id hi5so15177865wib.2
	for <grub-devel@gnu.org>; Sat, 28 Dec 2013 09:12:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:content-type;
	bh=Zktdz6jSbHYT29GKeUcgTJV7LA6XWPXt2f756ffFzA4=;
	b=IFYjHWu1wzmJvSqtZ5JiH0vAjg9AziLwd10UERw9Z03tYvRNzqY1L/9HZpX+t8loD6
	o82nGBpwUGez0Y2KsDT5wfCzqLpruUKtnu+AEoUwE0TOrm4zIfCxotms3B7HpUl9p+23
	Gm6TlWwI/mgRRTkWD9mqOs8+5JM3l1GCzO/npPY+X8aLKilp3rPj7AC2v24GUSPujHws
	Z+iBFSSTCR4L7QrLg80/slD8vFhuhIAP27haWYBK6ougHwf1OYF+CHKfjs8XQfI3nUEx
	0aRyE0d3BccXXpINUfp7Dvp/9cDnpiuSn2HxzFNsab566yg7UCEZrXTXLzudMRmcUlfT
	5uYg==
X-Received: by 10.180.95.162 with SMTP id dl2mr38071658wib.17.1388250727776;
	Sat, 28 Dec 2013 09:12:07 -0800 (PST)
Received: from ?IPv6:2001:67c:20a1:1068:3e97:eff:fe6a:16ab?
	([2001:67c:20a1:1068:3e97:eff:fe6a:16ab])
	by mx.google.com with ESMTPSA id mt2sm60572903wic.7.2013.12.28.09.12.05
	for <grub-devel@gnu.org>
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Sat, 28 Dec 2013 09:12:05 -0800 (PST)
Message-ID: <52BF0657.806@gmail.com>
Date: Sat, 28 Dec 2013 18:11:51 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:17.0) Gecko/20131103 Icedove/17.0.10
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: aarch64: relocation 0x105 is not implemented yet.
References: <1388171255.918.80.camel@opensuse.site>
In-Reply-To: <1388171255.918.80.camel@opensuse.site>
X-Enigmail-Version: 1.6
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="rWihiEIVmsviVed4xb5t08j5bw9kE3sDG"
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c05::22f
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
X-List-Received-Date: Sat, 28 Dec 2013 17:12:11 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--rWihiEIVmsviVed4xb5t08j5bw9kE3sDG
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 27.12.2013 20:07, Andrey Borzenkov wrote:
> I tried to build RPM for aarch64; it fails building image with
>=20
> [ 1273s] + ./grub-mkimage -O arm64-efi -o grub.efi --prefix=3D -d
> grub-core all_video boot cat chain configfile echo efinet font gfxmenu
> gfxterm gzio halt iso9660 jpeg minicmd normal part_apple part_msdos
> part_gpt password_pbkdf2 png reboot search search_fs_uuid search_fs_fil=
e
> search_label sleep test video fat loadenv linux ext2 btrfs ext2 xfs jfs=

> reiserfs efinet tftp mdraid09 mdraid1x lvm
> [ 1273s] ./grub-mkimage: error: relocation 0x105 is not implemented yet=
=2E
>=20
This shouldn't happen as those relocation assume 32-bit range. Is
-mcmodel=3Dlarge properly passed?
> Tools are
>=20
> gcc48-4.8.2+r203692-2.1
> binutils-2.24-1.1
>=20
> This is native build, no cross.
>=20
> [  420s] checking build system type... aarch64-unknown-linux-gnu
> [  420s] checking host system type... aarch64-unknown-linux-gnu
> [  420s] checking target system type... aarch64-suse-linux-gnu
>=20
>=20
> I do not have access to build system itself (OBS) only logs are
> available.
>=20
>=20
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>=20



--rWihiEIVmsviVed4xb5t08j5bw9kE3sDG
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.15 (GNU/Linux)
Comment: Using GnuPG with Icedove - http://www.enigmail.net/

iF4EAREKAAYFAlK/BmQACgkQmBXlbbo5nOuqaQD9G0Th2JMK/az830O/4u8sUh6A
25pgbRx7GtIgO3+9iVIBAKZLDtyBFNqHds10PxH+A7tOyAKyfUPseQN+s1GysSsT
=26kO
-----END PGP SIGNATURE-----

--rWihiEIVmsviVed4xb5t08j5bw9kE3sDG--

