Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1R0zz3-0004bE-Rr
	for mharc-grub-devel@gnu.org; Tue, 06 Sep 2011 14:02:53 -0400
Received: from eggs.gnu.org ([140.186.70.92]:46584)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1R0zyv-0004RD-QB
	for grub-devel@gnu.org; Tue, 06 Sep 2011 14:02:51 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1R0zym-0001q9-IH
	for grub-devel@gnu.org; Tue, 06 Sep 2011 14:02:45 -0400
Received: from mail-ww0-f49.google.com ([74.125.82.49]:39989)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1R0zym-0001p9-Di
	for grub-devel@gnu.org; Tue, 06 Sep 2011 14:02:36 -0400
Received: by wwf10 with SMTP id 10so5197824wwf.30
	for <grub-devel@gnu.org>; Tue, 06 Sep 2011 11:02:33 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	bh=oBpKo4Kj8MwqhYLVBg4fXfmmiGT5vTjjxrsucEV7L1Q=;
	b=n+FhlHYPkCTNrpFQK0J3c9fKEmfThHR9Nc2cKhozvXSPf0VLgQBiZFNT4WYA2NLG7I
	1OdXAHthw9elkMWxPdWQfLSWINarai3ILiw4fs0PoVud6E6RJgi5qSP2sGvopvnv5U76
	VoKXcOAgN5ptSmSoqXY3d7UOgcyFDfsPDONew=
Received: by 10.227.134.73 with SMTP id i9mr5436657wbt.72.1315332153832;
	Tue, 06 Sep 2011 11:02:33 -0700 (PDT)
Received: from debian.x201.phnet (vpn-global-dhcp1-51.ethz.ch [129.132.208.51])
	by mx.google.com with ESMTPS id fq9sm839283wbb.15.2011.09.06.11.02.30
	(version=TLSv1/SSLv3 cipher=OTHER);
	Tue, 06 Sep 2011 11:02:31 -0700 (PDT)
Message-ID: <4E66602C.7070207@gmail.com>
Date: Tue, 06 Sep 2011 22:02:20 +0400
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux x86_64; en-US;
	rv:1.9.2.20) Gecko/20110820 Iceowl/1.0b2 Icedove/3.1.12
MIME-Version: 1.0
To: grub-devel@gnu.org
Subject: Re: no -o option for grub-mkrescue although grub manual 1.99 says
	there is
References: <1315331060.2928.1.camel@localhost>
In-Reply-To: <1315331060.2928.1.camel@localhost>
X-Enigmail-Version: 1.1.2
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig673A3753E1B5721DB9000A40"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 74.125.82.49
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
X-List-Received-Date: Tue, 06 Sep 2011 18:02:52 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig673A3753E1B5721DB9000A40
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 06.09.2011 21:44, Drake Donahue
wrote:phcoder@debian.x201.phnet:~/compile$ grub-mkrescue -o
grub.isoEnabling BIOS support ...
Enabling x86_64-efi support ...
GNU xorriso 0.5.5 : RockRidge filesystem manipulator, libburnia project.

Drive current: -outdev 'stdio:grub.iso'
Media current: stdio file, overwriteable
Media status : is blank
Media summary: 0 sessions, 0 data blocks, 0 data, 3902m free
Added to ISO image: directory '/'=3D'/tmp/tmp.dj0bpBDi4Q'
xorriso : UPDATE : 420 files added in 1 seconds
xorriso : UPDATE : 420 files added in 1 seconds
xorriso : NOTE : Copying to System Area: 29221 bytes from file
'/tmp/tmp.IbskYK40ea'
ISO image produced: 4114 sectors
Written to media  : 4288 sectors at LBA 32
Writing to 'stdio:grub.iso' completed sucessfully.

phcoder@debian.x201.phnet:~/compile$ kvm -cdrom grub.iso

>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>


--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enig673A3753E1B5721DB9000A40
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.11 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAk5mYDQACgkQNak7dOguQgkgoQD/ac7cCcn5N2ia6uGQ/MBkiKqo
DqQtseXvvsOpUPj2bt4BAKaGGMB1rX5V4RgbbTr7M3hNX0JrDzCjM3rtPkf3jnVa
=bcJJ
-----END PGP SIGNATURE-----

--------------enig673A3753E1B5721DB9000A40--

