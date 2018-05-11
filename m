Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1fH6I7-0006fk-PJ
	for mharc-grub-devel@gnu.org; Fri, 11 May 2018 07:32:51 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:34647)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <mcpain@basealt.ru>) id 1fH6I5-0006eD-6c
	for grub-devel@gnu.org; Fri, 11 May 2018 07:32:50 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <mcpain@basealt.ru>) id 1fH6I0-0003Q1-9e
	for grub-devel@gnu.org; Fri, 11 May 2018 07:32:49 -0400
Received: from air.basealt.ru ([194.107.17.39]:47596)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <mcpain@basealt.ru>) id 1fH6Hz-0003Pg-T3
	for grub-devel@gnu.org; Fri, 11 May 2018 07:32:44 -0400
Received: by air.basealt.ru (Postfix, from userid 490)
	id 9D8A1589CD1; Fri, 11 May 2018 11:32:42 +0000 (UTC)
Received: from Work-PC.localdomain (obninsk.basealt.ru [217.15.195.17])
	by air.basealt.ru (Postfix) with ESMTPSA id 85753589AA4
	for <grub-devel@gnu.org>; Fri, 11 May 2018 11:32:40 +0000 (UTC)
From: Oleg Solovyov <mcpain@basealt.ru>
Subject: [PATCH] Enable /dev/mapper/dm-[0-9]-* scanning
To: grub-devel@gnu.org
References: <6ef0e108-9b3c-0bb8-bf28-7fa013f01963@basealt.ru>
	<20180510193551.GL25320@router-fw-old.local.net-space.pl>
Openpgp: preference=signencrypt
Message-ID: <37013391-18cb-f1f7-6b7a-c6960f77c84b@basealt.ru>
Date: Fri, 11 May 2018 14:32:48 +0300
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:52.0) Gecko/20100101
	Thunderbird/52.7.0
MIME-Version: 1.0
In-Reply-To: <20180510193551.GL25320@router-fw-old.local.net-space.pl>
Content-Type: multipart/signed; micalg=pgp-sha256;
	protocol="application/pgp-signature";
	boundary="SAM4ReiruE8Je0gGVEE92EUmYTcWcuoub"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x (no
	timestamps) [generic] [fuzzy]
X-Received-From: 194.107.17.39
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 11 May 2018 11:32:50 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--SAM4ReiruE8Je0gGVEE92EUmYTcWcuoub
Content-Type: multipart/mixed; boundary="BS9J3gCge05o7WAqaqUQmzONwriUFSC9g";
 protected-headers="v1"
From: Oleg Solovyov <mcpain@basealt.ru>
To: grub-devel@gnu.org
Message-ID: <37013391-18cb-f1f7-6b7a-c6960f77c84b@basealt.ru>
Subject: [PATCH] Enable /dev/mapper/dm-[0-9]-* scanning
References: <6ef0e108-9b3c-0bb8-bf28-7fa013f01963@basealt.ru>
 <20180510193551.GL25320@router-fw-old.local.net-space.pl>
In-Reply-To: <20180510193551.GL25320@router-fw-old.local.net-space.pl>

--BS9J3gCge05o7WAqaqUQmzONwriUFSC9g
Content-Type: multipart/mixed;
 boundary="------------83A8C18DE16B917359C1B5DC"
Content-Language: en-US

This is a multi-part message in MIME format.
--------------83A8C18DE16B917359C1B5DC
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Thanks for review
New version is attached

--------------83A8C18DE16B917359C1B5DC
Content-Type: text/x-patch;
 name="0001-Don-t-skip-dev-mapper-dm-devices.patch"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: attachment;
 filename="0001-Don-t-skip-dev-mapper-dm-devices.patch"

=46rom 19e3f13632a20a0b1be12b6d6ff4c52ba4f3b4d6 Mon Sep 17 00:00:00 2001
From: Oleg Solovyov <mcpain@altlinux.org>
Date: Fri, 11 May 2018 13:55:46 +0300
Subject: [PATCH] Don't skip /dev/mapper/dm-* devices

This patch ensures that grub-probe will find the root device placed in
/dev/mapper/dm-[0-9]+-.*
e.g. device named /dev/mapper/dm-0-luks will be found and grub.cfg will
be updated properly, enabling the system to boot.

Signed-off-by: Oleg Solovyov <mcpain@altlinux.org>
---
 grub/grub-core/osdep/unix/getroot.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/grub/grub-core/osdep/unix/getroot.c b/grub/grub-core/osdep/u=
nix/getroot.c
index 4bf37b0..41d6574 100644
--- a/grub/grub-core/osdep/unix/getroot.c
+++ b/grub/grub-core/osdep/unix/getroot.c
@@ -428,8 +428,10 @@ grub_find_device (const char *dir, dev_t dev)
 	{
 #ifdef __linux__
 	  /* Skip device names like /dev/dm-0, which are short-hand aliases
-	     to more descriptive device names, e.g. those under /dev/mapper */
-	  if (ent->d_name[0] =3D=3D 'd' &&
+	     to more descriptive device names, e.g. those under /dev/mapper
+	     Also, don't skip devices under /dev/mapper */
+	  if (strcmp (dir, "/dev") =3D=3D 0 &&
+	      ent->d_name[0] =3D=3D 'd' &&
 	      ent->d_name[1] =3D=3D 'm' &&
 	      ent->d_name[2] =3D=3D '-' &&
 	      ent->d_name[3] >=3D '0' &&
--=20
2.10.2








--------------83A8C18DE16B917359C1B5DC
Content-Type: application/pgp-keys;
 name="0x2BF8DBCCCFE5AD4F.asc"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: attachment;
 filename="0x2BF8DBCCCFE5AD4F.asc"

-----BEGIN PGP PUBLIC KEY BLOCK-----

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
PA=3D=3D
=3DgEQo
-----END PGP PUBLIC KEY BLOCK-----

--------------83A8C18DE16B917359C1B5DC--

--BS9J3gCge05o7WAqaqUQmzONwriUFSC9g--

--SAM4ReiruE8Je0gGVEE92EUmYTcWcuoub
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAEBCAAdFiEEohvh0wuxXF+pZkbSK/jbzM/lrU8FAlr1f2IACgkQK/jbzM/l
rU/fyQ/9GfaDJsCpRLxmycjm8XsjHw47kUgaKEpqRYhNFKrvk+oRJKZpuV62Do0t
wT8FUPirvfVAL1wSD3wP5x3bXJsMOgb9HDa+lxdRZtd0/uv9/q6YoKmR2wM1DnrA
bi6cG5vpHcm3TyGuLwFV7ARFmUDxDltLTPAZk7SuZg6igBg1sDiRtWzzXhRw8j82
oj7bpz7G1k1BpBHvllh26+EU7Q7WZNxswpwrDR6taoA91yhbrP/IMJtyT8rdoxUx
8bMa81hU8LNy8+tjk63Oh9VBnTTGHy0kniuapBO6ZEJjRJtkNBHM5waJDE+DKDCW
M9VRzwtlPYtZfOCD6hYdO41C6aZL5zqK3khgm7ahcJpot2E0pJ4LhjyO/mX5VGbs
mpZYFMxNOGUNAZwz8URHcNVX0UVitq6zuGZZycQQPD2pWqTdCH3FlHZ/mitBeywf
5gD7mnDTnrdlGyJFos6HkBcIabTHJFknr6RNgVpBBnVD2BCdmztYpJ+xfW6bbkx8
840jbdbS953omnd84aM+P4Miqt6UOd+wjfPDugjM3pCMbAlTwhJbX4eRNUVYmAl/
v8jCQ5AM3zKU398br5nzxFyXzBGWl+eXzhi+hqMVtFVg2KuOzbGu8mkvH3njYS41
S2R8Drm/GUv7Xw4hsSznhJW8SeV39hFqMDSS6x9SPRKhp+DneRo=
=g/KP
-----END PGP SIGNATURE-----

--SAM4ReiruE8Je0gGVEE92EUmYTcWcuoub--

