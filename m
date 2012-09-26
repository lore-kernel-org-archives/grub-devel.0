Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1TGiG2-0002PD-Oz
	for mharc-grub-devel@gnu.org; Tue, 25 Sep 2012 23:25:54 -0400
Received: from eggs.gnu.org ([208.118.235.92]:55718)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkg@fifthhorseman.net>) id 1TGiG0-0002Ow-7Q
	for grub-devel@gnu.org; Tue, 25 Sep 2012 23:25:53 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkg@fifthhorseman.net>) id 1TGiFy-0007c5-Rk
	for grub-devel@gnu.org; Tue, 25 Sep 2012 23:25:52 -0400
Received: from che.mayfirst.org ([209.234.253.108]:43914)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkg@fifthhorseman.net>) id 1TGiFy-0007ZS-JY
	for grub-devel@gnu.org; Tue, 25 Sep 2012 23:25:50 -0400
Received: from [192.168.13.75] (lair.fifthhorseman.net [108.58.6.98])
	by che.mayfirst.org (Postfix) with ESMTPSA id 7A9BEF970;
	Tue, 25 Sep 2012 23:25:48 -0400 (EDT)
Message-ID: <50627598.7000803@fifthhorseman.net>
Date: Tue, 25 Sep 2012 23:25:12 -0400
From: Daniel Kahn Gillmor <dkg@fifthhorseman.net>
User-Agent: Mozilla/5.0 (X11; Linux i686;
	rv:10.0.6esrpre) Gecko/20120817 Icedove/10.0.6
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: pxe failing on grub 2.00 for files larger than 50KiB
References: <876272dja0.fsf@pip.fifthhorseman.net>
	<alpine.GSO.2.00.1209251200280.1611@oretfbsg>
In-Reply-To: <alpine.GSO.2.00.1209251200280.1611@oretfbsg>
X-Enigmail-Version: 1.5a1pre
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig06B2BCC77AC4D16614E9FA95"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 1)
X-Received-From: 209.234.253.108
Cc: Seth Goldberg <seth.goldberg@oracle.com>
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
X-List-Received-Date: Wed, 26 Sep 2012 03:25:53 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig06B2BCC77AC4D16614E9FA95
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 09/25/2012 03:09 PM, Seth Goldberg wrote:
>  Is it possible that debian mismerged some changes from 2.00? =20

no, i don't think so.  the tarball that debian's 2.00-5 package i used
has this sha1 sum:

274d91e96b56a5b9dd0a07accff69dbb6dfb596b  ../grub2_2.00.orig.tar.xz

which is the same as the upstream tarball i find at

 ftp://ftp.gnu.org/gnu/grub/grub-2.00.tar.xz

and that has a date of June 28, while r4505 has a date of June 22nd.

> There is
> code in tftp.c that stalls TFTP responses if >=3D 50 packets are queued=
 by
> the network driver.  That packet count is increased by one each time
> grub_net_put_packet is called and decreased by one each time
> grub_net_receive_packet is called.  Those packet count changes went int=
o
> revision 4505 (Implement flow control for tftp).

hmm, r4505 introduces a hard limit of 200 in grub-core/net/tftp.c, but
the grub tarball seems to have a hard limit of 50, apparently introduced
in r4508.

come to think of it, i see grub_net_put_packet() (which increments
packs.count) in grub-core/net/tftp.c, but i see no evidence that
grub_net_remove_packet() ever gets called there.

is there something else i should look into?

	--dkg


--------------enig06B2BCC77AC4D16614E9FA95
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.12 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iQJ8BAEBCgBmBQJQYnWYXxSAAAAAAC4AKGlzc3Vlci1mcHJAbm90YXRpb25zLm9w
ZW5wZ3AuZmlmdGhob3JzZW1hbi5uZXQwRUU1QkU5NzkyODJEODBCOUY3NTQwRjFD
Q0QyRUQ5NEQyMTczOUU5AAoJEMzS7ZTSFznp3CQQAJDjCQHSuRDIBIomwHZ6nEHy
FrUpnLwY0lOUOt2SN0FXU7erBAyTHzFXrFAuDIKWujzDKvL1hPGiw05s6ReqD3ZF
KJB5iFPLAcylfz6Gk34cG8IUKAltYHG5oXW5dTwXU/1d6DIbcktl5PZ5/G6y4JJP
QkgTprL4NOWx/L41Rq3TasGqYSIm4OpBZpqa3I/36EFRIgLCNOFtRP44RALjpAxO
PCgRNkoQkaNZigqkHSzhyUMLUC/oeF68Jl0EkHpmqs8OCaRckyrRtg/Y8tOl18hO
HvWQCvXek9jBQRw89uXt+Wu7tzF9Wpbu0HHIZSYZ0y/Geh0203KYszpFR6N6Dkws
vXtfILa5TnojIKFEl7o5jSslU/gqmz5JQUlH0clK5RTlKrQT5tfMY7V1zF0HIPKE
BmkixEu3VfzO0qeWbQG2iybIRR04pPFo+nuVPh9MybOcUDsUub9t2LchrhtkLm6k
culOgcftd0JKO/0+ibJD3jdyIuHduEj+AojEdrbs85gOPDaslPm3GVwIPeXT2lpw
pMFh96MI3ThF4/olMML0O0klzi71q8BpRrKrYykiTRFVMGxgdI+iNTykhefIMo3l
FpuXAhKDx5FxMphMVURUtuyN7Cqr9Bqz4nhR1RQI+mxlIBKyPVF4wzNRirUIaKve
H170U6C/iX7ElOTmQ9ok
=7sYm
-----END PGP SIGNATURE-----

--------------enig06B2BCC77AC4D16614E9FA95--

