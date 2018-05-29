Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1fNdG3-0002y3-CB
	for mharc-grub-devel@gnu.org; Tue, 29 May 2018 07:57:43 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:54806)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <mcpain@basealt.ru>) id 1fNdG1-0002xC-Py
	for grub-devel@gnu.org; Tue, 29 May 2018 07:57:42 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <mcpain@basealt.ru>) id 1fNdFx-0006Wa-2W
	for grub-devel@gnu.org; Tue, 29 May 2018 07:57:41 -0400
Received: from air.basealt.ru ([194.107.17.39]:57284)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <mcpain@basealt.ru>) id 1fNdFw-0006VA-N0
	for grub-devel@gnu.org; Tue, 29 May 2018 07:57:37 -0400
Received: by air.basealt.ru (Postfix, from userid 490)
	id 25708589595; Tue, 29 May 2018 11:57:34 +0000 (UTC)
Received: from Work-PC.localdomain (obninsk.basealt.ru [217.15.195.17])
	by air.basealt.ru (Postfix) with ESMTPSA id 9E653589ED9
	for <grub-devel@gnu.org>; Tue, 29 May 2018 11:57:31 +0000 (UTC)
Subject: Re: [PATCH] Enable /dev/mapper/dm-[0-9]-* scanning
To: grub-devel@gnu.org
References: <6ef0e108-9b3c-0bb8-bf28-7fa013f01963@basealt.ru>
	<20180510193551.GL25320@router-fw-old.local.net-space.pl>
	<37013391-18cb-f1f7-6b7a-c6960f77c84b@basealt.ru>
	<20180514171303.GA8760@router-fw-old.local.net-space.pl>
From: Oleg Solovyov <mcpain@basealt.ru>
Openpgp: preference=signencrypt
Message-ID: <348aa32f-a9bc-fe4d-0df5-d4c9982de3ef@basealt.ru>
Date: Tue, 29 May 2018 14:57:28 +0300
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:52.0) Gecko/20100101
	Thunderbird/52.8.0
MIME-Version: 1.0
In-Reply-To: <20180514171303.GA8760@router-fw-old.local.net-space.pl>
Content-Type: multipart/signed; micalg=pgp-sha256;
	protocol="application/pgp-signature";
	boundary="hTyPuNYgg8apZNrpwHd4NoUoFFHiWqoPi"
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
X-List-Received-Date: Tue, 29 May 2018 11:57:42 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--hTyPuNYgg8apZNrpwHd4NoUoFFHiWqoPi
Content-Type: multipart/mixed; boundary="gmwcumBXQJ4HnIMYQul2F4DCcu0pMKg4g";
 protected-headers="v1"
From: Oleg Solovyov <mcpain@basealt.ru>
To: grub-devel@gnu.org
Message-ID: <348aa32f-a9bc-fe4d-0df5-d4c9982de3ef@basealt.ru>
Subject: Re: [PATCH] Enable /dev/mapper/dm-[0-9]-* scanning
References: <6ef0e108-9b3c-0bb8-bf28-7fa013f01963@basealt.ru>
 <20180510193551.GL25320@router-fw-old.local.net-space.pl>
 <37013391-18cb-f1f7-6b7a-c6960f77c84b@basealt.ru>
 <20180514171303.GA8760@router-fw-old.local.net-space.pl>
In-Reply-To: <20180514171303.GA8760@router-fw-old.local.net-space.pl>

--gmwcumBXQJ4HnIMYQul2F4DCcu0pMKg4g
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Content-Language: en-US

Anybody?


14.05.2018 20:13, Daniel Kiper =D0=BF=D0=B8=D1=88=D0=B5=D1=82:
> On Fri, May 11, 2018 at 02:32:48PM +0300, Oleg Solovyov wrote:
>> Thanks for review
>> New version is attached
>>
>> From 19e3f13632a20a0b1be12b6d6ff4c52ba4f3b4d6 Mon Sep 17 00:00:00 2001=

>> From: Oleg Solovyov <mcpain@altlinux.org>
>> Date: Fri, 11 May 2018 13:55:46 +0300
>> Subject: [PATCH] Don't skip /dev/mapper/dm-* devices
>>
>> This patch ensures that grub-probe will find the root device placed in=

>> /dev/mapper/dm-[0-9]+-.*
>> e.g. device named /dev/mapper/dm-0-luks will be found and grub.cfg wil=
l
>> be updated properly, enabling the system to boot.
>>
>> Signed-off-by: Oleg Solovyov <mcpain@altlinux.org>
> Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
>
> If there are no objections I will apply this patch in a week or so.
>
> Next time please use "git send-email" to send the patches.
>
> Daniel
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel



--gmwcumBXQJ4HnIMYQul2F4DCcu0pMKg4g--

--hTyPuNYgg8apZNrpwHd4NoUoFFHiWqoPi
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIyBAEBCAAdFiEEohvh0wuxXF+pZkbSK/jbzM/lrU8FAlsNQDAACgkQK/jbzM/l
rU9wGg/45COeNVnMx0kYgeovKE6N5uO7yGGqY+L8/3vDTCBJgB0+3pr17UkQF2ZI
VloU+FzRumQzMJQohgqBDkJVLPr8MGTAu5Ly5MRwVQeAcAWvi2v3Vjh1OuxDRhI2
oz3gOTWat8Oq185QvHl+AU3y0MPqu7FID4PTBFyZtY8caVOsA3tdG5q+6Eqenvhu
l95qmzcIz8aYRAQQInQa3+rRWttAXFIRtDN5b/Qsi3dzimxGT6WbU5wPPlnwdWO5
ydk/wQG/9TyJ/Ed9uEnrp54Fz1ow5T6BYqTmW25H+cQLgL5+Sa4FgyB6ItexmKwy
oC3EOcEXcM2dkcwfCqZ2ZXJAIM7dknVGobdJEEtKsk7Z7LsnDkiM8IsBTzzASYpg
S6+978dix/LQC14jNG/oGd3XbYfMF7xfFIrsx5uPiBwkz0ILm3RqeILsS1nd0ngp
200O4eA1PSt8+OTOHKHJInSrQHc8VeRIwAgKlmLAOw+9b/sm+oMCtiou3+peEZo8
11r6HxeMqdUuEHJwRdWXdy1w9DOM+IwGHHqUSGpTXr/ftJ70FTzWQZM7SzooHya2
7HY6/0uT7cLmw4+MAVaStitoIRW6ScvrK3hrKwGqUBqZ4IQpjxvDwQFQJoECiEnN
pFYRbGzgJPu3GtlT1L3sbThtE00UWw97LbG2PRV0eeBBSbtkzQ==
=5rd6
-----END PGP SIGNATURE-----

--hTyPuNYgg8apZNrpwHd4NoUoFFHiWqoPi--

