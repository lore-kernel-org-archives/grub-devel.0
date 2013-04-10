Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1UPuFe-0008QI-SM
	for mharc-grub-devel@gnu.org; Wed, 10 Apr 2013 08:35:46 -0400
Received: from eggs.gnu.org ([208.118.235.92]:41349)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <me@massimo-maggi.eu>) id 1UPuFW-0008HZ-B0
	for grub-devel@gnu.org; Wed, 10 Apr 2013 08:35:43 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <me@massimo-maggi.eu>) id 1UPuFS-00052T-O1
	for grub-devel@gnu.org; Wed, 10 Apr 2013 08:35:38 -0400
Received: from mmserver.massimo-maggi.eu ([94.23.66.90]:53053)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <me@massimo-maggi.eu>) id 1UPuFS-000525-Em
	for grub-devel@gnu.org; Wed, 10 Apr 2013 08:35:34 -0400
Received: from [192.168.42.141] (unknown [91.252.12.61])
	by mmserver.massimo-maggi.eu (Postfix) with ESMTPSA id C67ED338;
	Wed, 10 Apr 2013 14:35:30 +0200 (CEST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=massimo-maggi.eu;
	s=mmserver; t=1365597331;
	bh=IN+EMGEYHq0rEcSBZjTm5lamJfceX7TpVNJbWUzpE5w=;
	h=Date:From:To:CC:Subject:References:In-Reply-To;
	b=K2Xz0m/jvO3x1dfH6rnq4Ml4/YBwnfskV62rA068EODRV9etRs+YIR+2F4TeS10kG
	D6iRDpyniAPWFyw9eF1hEIJJ+Dza2uMm02s20LwCfpBhCNbd+mSseiPSio88CMCHdA
	xmrvf0riLlNQvz7oUJbspx2V0k5vJd5AfQeBYJfE=
Message-ID: <51655C8B.90603@massimo-maggi.eu>
Date: Wed, 10 Apr 2013 14:35:23 +0200
From: Massimo Maggi <me@massimo-maggi.eu>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:17.0) Gecko/20130224 Thunderbird/17.0.3
MIME-Version: 1.0
To: grub-devel@gnu.org
Subject: Re: [PATCH 0/5] ZFS Feature flags and LZ4 compression support
References: <510F9696.4040608@massimo-maggi.eu>
In-Reply-To: <510F9696.4040608@massimo-maggi.eu>
X-Enigmail-Version: 1.5.1
Content-Type: multipart/signed; micalg=pgp-sha1;
	protocol="application/pgp-signature";
	boundary="----enig2TOVDDGCJOSBREUPMGUIW"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x
X-Received-From: 94.23.66.90
Cc: dajhorn@vanadac.com, christopher.siden@delphix.com, skiselkov.ml@gmail.com,
	ryao@cs.stonybrook.edu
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
X-List-Received-Date: Wed, 10 Apr 2013 12:35:43 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
------enig2TOVDDGCJOSBREUPMGUIW
Content-Type: text/plain; charset=windows-1252
Content-Transfer-Encoding: quoted-printable

On 04/02/2013 12:08, Massimo Maggi wrote:
> Massimo Maggi (5):
>   Fix reporting of RAIDZ vdevs in zfsinfo
>   Accept pool version 5000 for feature flags
>   Refactoring of function nvlist_find_value
>   Check for feature flags needed to read from the pool.
>   LZ4 compression in ZFS

Dear Sirs,
I'm writing here to ask public clarifications from the licensing point
of view about the code that I've ported from Grub1 in IllumOS to Grub2.
The original code is contained in those two commits:
https://hg.openindiana.org/upstream/illumos/illumos-gate/rev/2889e2596bd6=
 [Patch
2/5; 3/5; 4/5]
https://github.com/illumos/illumos-gate/commit/a6f561b4aee75d0d028e7b36b1=
51c8ed8a86bc76
[Patch 5/5].
Respectively authored by Christopher Siden and Sa=9Ao Kiselkov.
The code in the patch 1/5 "Fix reporting of RAIDZ vdevs in zfsinfo" is
originally written by me.
I've used only code under the path " usr/src/grub/grub-0.97/".
Those files include the license header "This program is free software;
you can redistribute it and/or modifyit under the terms of the GNU
General Public License as published bythe Free Software Foundation;
either version 2 of the License, or(at your option) any later version."
or include the BSD 2-clause license
(usr/src/grub/grub-0.97/stage2/zfs_lz4.c).
This fact made me assume that there are no licensing problems, however
to ease the merging procedure, a public statement (on the grub-devel
mailing list, as requested from the mantainer) from the original authors
of the code about the legality of this porting would be greatly appreciat=
ed.
Regards,
Massimo Maggi


------enig2TOVDDGCJOSBREUPMGUIW
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v2.0.19 (GNU/Linux)
Comment: Using GnuPG with Thunderbird - http://www.enigmail.net/

iQEcBAEBAgAGBQJRZVyUAAoJEEO073X3hHDOQ0oH/ijRcaZModd2RIp7aOAKlzb7
sVX4BWmh5o/1oWeEj8ks7T9OLwwBlMA5icBEkC8WCxUkx0IVGcP5n7TKFj9Dwjz+
O7CKNfp0zpNDHSxWS+uszHHRQQC4wf54VX0jbejIylGRHGn9qPE6vOL6stdgG6Eh
6UQeXsCyazuDNy+JAKxWAV4R1wL/YmLM48Jz6btoN3qpjRqaWRc7uDrZ/UVQxZ2Z
1igyNE1QRwkBq2nLnoZ2a8FZ3BSPHIzDP8RuHEFtQgWpb41xdFqGaKrEUZeHZpV7
abUtil36t7LgcHqogzL0pC/+ATeLWuNYx3a8w0d2ipAaFaDm6vphZt/XMgXSroI=
=wM0r
-----END PGP SIGNATURE-----

------enig2TOVDDGCJOSBREUPMGUIW--

