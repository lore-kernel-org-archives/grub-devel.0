Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1K1P6X-0005SH-5a
	for mharc-grub-devel@gnu.org; Wed, 28 May 2008 13:06:25 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1K1P6U-0005Rr-P6
	for grub-devel@gnu.org; Wed, 28 May 2008 13:06:22 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1K1P6T-0005Rb-8g
	for grub-devel@gnu.org; Wed, 28 May 2008 13:06:22 -0400
Received: from [199.232.76.173] (port=55157 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1K1P6T-0005RR-0e
	for grub-devel@gnu.org; Wed, 28 May 2008 13:06:21 -0400
Received: from ug-out-1314.google.com ([66.249.92.174]:33131)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <michael@gorven.za.net>) id 1K1P6S-0005iq-JI
	for grub-devel@gnu.org; Wed, 28 May 2008 13:06:20 -0400
Received: by ug-out-1314.google.com with SMTP id l31so180556ugc.48
	for <grub-devel@gnu.org>; Wed, 28 May 2008 10:06:19 -0700 (PDT)
Received: by 10.67.40.15 with SMTP id s15mr3888834ugj.53.1211994378981;
	Wed, 28 May 2008 10:06:18 -0700 (PDT)
Received: from molech ( [41.241.6.219])
	by mx.google.com with ESMTPS id y7sm15585575ugc.3.2008.05.28.10.06.16
	(version=SSLv3 cipher=RC4-MD5); Wed, 28 May 2008 10:06:18 -0700 (PDT)
From: Michael Gorven <michael@gorven.za.net>
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Wed, 28 May 2008 19:06:00 +0200
User-Agent: KMail/1.9.9
References: <200805221557.00974.michael@gorven.za.net>
	<200805281841.52752.michael@gorven.za.net>
	<483D8F2C.3040903@nic.fi>
In-Reply-To: <483D8F2C.3040903@nic.fi>
MIME-Version: 1.0
Content-Type: multipart/signed; boundary="nextPart10278818.1hW8iYqHJV";
	protocol="application/pgp-signature"; micalg=pgp-sha1
Content-Transfer-Encoding: 7bit
Message-Id: <200805281906.12892.michael@gorven.za.net>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: LUKS Cryptography Support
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
X-List-Received-Date: Wed, 28 May 2008 17:06:23 -0000

--nextPart10278818.1hW8iYqHJV
Content-Type: text/plain;
  charset="utf-8"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline

On Wednesday 28 May 2008 18:58:20 Vesa J=C3=A4=C3=A4skel=C3=A4inen wrote:
> Michael Gorven wrote:
> > On Wednesday 28 May 2008 18:26:09 Vesa J=C3=A4=C3=A4skel=C3=A4inen wrot=
e:
> >> Michael Gorven wrote:
> >>> Numerous ciphers and hashes from libgcrypt: Copyright FSF and LGPL 2.1
> >>> AES cipher from Simon's patch: LGPL 2.1
> >>
> >> If we are to go with libgcrypt way... why you are not using AES from
> >> there? (or is it not available for some reason?)
> >
> > Because Simon had an AES implementation in his patch already. I can
> > replace it with libgcrypt's implementation if necessary.
>
> My point being that, if we have minimal set of dependencies to elsewhere
> it is easier to upgrade code to newer version if there is a need to.
> Also now you only have to monitor one software source for changes. Using
> more common implementation also benefits for some extra eyes looking at
> the code.
>
> I know that ppl here prefer to write code from scratch, but perhaps in
> this case it would be good idea to use another GNU project for
> additional code. Security is not the easiest topic in there to write
> properly.

I agree. I certainly wasn't going to write my own ciphers! I'll replace the=
=20
AES implementation with libgcrypt's.

Michael

=2D-=20
http://michael.gorven.za.net
PGP Key ID 6612FE85
S/MIME Key ID D33AEB31

--nextPart10278818.1hW8iYqHJV
Content-Type: application/pgp-signature; name=signature.asc 
Content-Description: This is a digitally signed message part.

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.6 (GNU/Linux)

iD8DBQBIPZEEO9SWvWYS/oURAvpLAJ9NOW7CwH5PXwNQXNlArT3PnLxxVQCgqpeu
Ifm6XNdW37PIMXCw08nc3Sw=
=Z938
-----END PGP SIGNATURE-----

--nextPart10278818.1hW8iYqHJV--


