Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Me4nS-0000E9-3Z
	for mharc-grub-devel@gnu.org; Thu, 20 Aug 2009 06:23:06 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Me4nQ-0000AB-7i
	for grub-devel@gnu.org; Thu, 20 Aug 2009 06:23:04 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Me4nN-00005q-TS
	for grub-devel@gnu.org; Thu, 20 Aug 2009 06:23:03 -0400
Received: from [199.232.76.173] (port=58121 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Me4nN-00005R-NT
	for grub-devel@gnu.org; Thu, 20 Aug 2009 06:23:01 -0400
Received: from mammon.mene.za.net ([78.46.253.195]:51289 helo=mail.mene.za.net)
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_AES_256_CBC_SHA1:32) (Exim 4.60)
	(envelope-from <michael@gorven.za.net>) id 1Me4nN-0000Et-96
	for grub-devel@gnu.org; Thu, 20 Aug 2009 06:23:01 -0400
Received: from mail.mene.za.net (localhost [127.0.0.1])
	by mail.mene.za.net (Postfix) with ESMTP id 20AAF7E2F6
	for <grub-devel@gnu.org>; Thu, 20 Aug 2009 12:22:59 +0200 (SAST)
DKIM-Signature: v=1; a=rsa-sha1; c=relaxed; d=gorven.za.net; h=from:to
	:subject:date:references:in-reply-to:mime-version:content-type
	:content-transfer-encoding:message-id; s=alpha; bh=faeHymG5nxR9i
	Fkiyq6Co4wBjqM=; b=Gp9aKENnnNjkHMUDtVgxcgV3NtqhtP4yvMqnaZ9AyehJe
	IpKkM/orjpJK+yCPmJlD/C6kE1ecLVHSlEkePjBKYzt/qgvHeEqgF+RX2slm+PqC
	3jpQYjZGS0YIFjOdHHxY/FbbEjXOHBh3gCEO9jXEvlYze300jF2yR7bbx+1uAs=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gorven.za.net; h=from:to
	:subject:date:references:in-reply-to:mime-version:content-type
	:content-transfer-encoding:message-id; q=dns; s=alpha; b=gjRFHpy
	wCmpLa2jvkKjTmJDz3CM/ZPNmaASa5vHmD6MIzkbJPiqsiBH6i5Op8GNxSkt1Gf6
	bz/CplGBRSYAmoiqL4NmiP4GWl2THljIMQvjy0EvrqRUBg7Gb82M+2Q+q3Ob1lcF
	J7hEqZA1h31ehUlQy/r5flX5QiqOGdnIcfeE=
Received: from molech (dsl-241-125-225.telkomadsl.co.za [41.241.125.225])
	by mail.mene.za.net (Postfix) with ESMTPSA id A0D207E2EE
	for <grub-devel@gnu.org>; Thu, 20 Aug 2009 12:22:58 +0200 (SAST)
From: Michael Gorven <michael@gorven.za.net>
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Thu, 20 Aug 2009 12:22:42 +0200
User-Agent: KMail/1.9.10
References: <4A8BDB5B.5000407@labri.fr>
	<200908200938.26095.michael@gorven.za.net>
	<d7ead6de0908200315w75fb7e48wf95786f446f2976d@mail.gmail.com>
In-Reply-To: <d7ead6de0908200315w75fb7e48wf95786f446f2976d@mail.gmail.com>
MIME-Version: 1.0
Content-Type: multipart/signed; boundary="nextPart3811293.622fRC4fld";
	protocol="application/pgp-signature"; micalg=pgp-sha1
Content-Transfer-Encoding: 7bit
Message-Id: <200908201222.49118.michael@gorven.za.net>
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: TPM support status ?
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 20 Aug 2009 10:23:04 -0000

--nextPart3811293.622fRC4fld
Content-Type: text/plain;
  charset="utf-8"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline

On Thursday 20 August 2009 12:15:42 Vladimir 'phcoder' Serbinenko wrote:
> On Thu, Aug 20, 2009 at 9:38 AM, Michael Gorven<michael@gorven.za.net>=20
wrote:
> > On Wednesday 19 August 2009 22:25:00 Vladimir 'phcoder' Serbinenko wrot=
e:
> >> > 99% of people with this use case are not going to put their BIOS chip
> >> > in concrete. Configuring a TPM chip a lot easier.
> >>
> >> 98% of people in this case don't really care if they are secure or not.
> >
> > I said "with this use case".
>
> It's also what I meant. Most sysadmins just need someone to blame if
> it goes wrong.

Oh great, so all we need to provide is someone to blame! Problem solved!

=2D-=20
http://michael.gorven.za.net
PGP Key ID 1E016BE8
S/MIME Key ID AAF09E0E

--nextPart3811293.622fRC4fld
Content-Type: application/pgp-signature; name=signature.asc 
Content-Description: This is a digitally signed message part.

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.6 (GNU/Linux)

iQIVAwUASo0j+IOxIz1l+OmhAQrEuRAArZBaA3LEAQxrfvlShPSlkdNngb7h7Tdd
/Qj1xDZ7adZKp+3P7DWqqRHhixGSjN1p6ZNqaVTfU/O8lXUOO3WzVhioPnNBTdC+
zANykOkBCh676C7eoXemRgH28q363OL2iKTkcZDroEvFQXff5giS8LCTrpruMyW7
Ov3c20IAEVkfp+zO/uVbM1aC1orRkRVSSmo7bZb8jLSveGuRI90Mg3p2KECgv6FF
zKyBDz9ZZPVh9kLzh1kOHtEAw+m1jlbpwkK9GzK4K4VgVuXae6tAb4eazwZ2K9aS
tmSscUmZloyBE8/CaApyWx3qNFTRltqmAzSoFykpZ+N4BDIwEt7Zgi6sWOK4z1hz
HItCbn0i+PML/b6H+H+tYP6+/jRD5x5L62MJD1W3TVkKdGevsPza49h/1Kuen4KK
jNA9lUcGPTdO37spGi6hoM3JBu0RhCNkWHIOSmj48I8cpNVDn7Bo+wjIu//77xwy
zQAj+2Ea7F9luLqDMZPPGI6cBIMOyTQ2NolyF/B275hdozRXNHXTCUwqOZucpTH0
gk20crX7fFURS3AC58Bp0ni3poB4K1kecsfguwec+hqoW1pzth5B77+LVb0RTVru
UDHEXksbe+d/eBcbMtzBD/KqGU3XllqStbBcgJoyjXE2pAo9NXav0QdaDwYaunqY
DR6SSlukNiA=
=S/62
-----END PGP SIGNATURE-----

--nextPart3811293.622fRC4fld--


