Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KKrbw-0000qs-EX
	for mharc-grub-devel@gnu.org; Mon, 21 Jul 2008 05:23:16 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KKrbu-0000oa-C8
	for grub-devel@gnu.org; Mon, 21 Jul 2008 05:23:14 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KKrbn-0000hq-L3
	for grub-devel@gnu.org; Mon, 21 Jul 2008 05:23:13 -0400
Received: from [199.232.76.173] (port=58956 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KKrbn-0000ha-Br
	for grub-devel@gnu.org; Mon, 21 Jul 2008 05:23:07 -0400
Received: from mammon.gorven.za.net ([78.46.253.195]:54112
	helo=mail.gorven.za.net) by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_AES_256_CBC_SHA1:32) (Exim 4.60)
	(envelope-from <michael@gorven.za.net>) id 1KKrbm-0002KH-MD
	for grub-devel@gnu.org; Mon, 21 Jul 2008 05:23:07 -0400
Received: from mail.gorven.za.net (localhost [127.0.0.1])
	by mail.gorven.za.net (Postfix) with ESMTP id 980FAA172
	for <grub-devel@gnu.org>; Mon, 21 Jul 2008 11:23:02 +0200 (CEST)
DKIM-Signature: v=1; a=rsa-sha1; c=relaxed; d=gorven.za.net; h=from:to
	:subject:date:references:in-reply-to:mime-version:content-type
	:content-transfer-encoding:message-id; s=alpha; bh=cAmojaZbpyCbg
	2ZXgzmmGza5J+Q=; b=FDJYjsb7CXe6m9/ucOJCzy0HdgxSIo4GIhLUCUU+1DXZ2
	b+1POJiRUPydzWzlRI8bB4PtwuHKV3Tp4Mgblpe0hiKUU9rpMq2xWMpEcj3E21KX
	8hPnnikdK7y7HcZsJ8Nb8CH+HvGCCLIaGnY3Phu36qcaHm/45XEyaWvSzpab3o=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gorven.za.net; h=from:to:subject
	:date:references:in-reply-to:mime-version:content-type
	:content-transfer-encoding:message-id; q=dns; s=alpha; b=sJGpqld
	hvHhDcWMglVAY7TYQ/aokzxYO+M1F6hYXLFeKhOyG/sXRhBGSnGn1DQoPeyFxwOL
	6DLeVSfG0g/Yq8bA48cKW05BUAOi+QIW/uJiKFFN23sKay/W/1uz5deUT1g0KiAS
	ED23mUA8a4dvXOuq9Bcz+AbCdx8BWhcAbqNk=
Received: from molech (unknown [196.41.29.54])
	by mail.gorven.za.net (Postfix) with ESMTPSA id 556CDA567
	for <grub-devel@gnu.org>; Mon, 21 Jul 2008 11:23:02 +0200 (CEST)
From: Michael Gorven <michael@gorven.za.net>
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Mon, 21 Jul 2008 11:22:53 +0200
User-Agent: KMail/1.9.9
References: <20080721014952.257d99d4.dn.tlp@gmx.net>
In-Reply-To: <20080721014952.257d99d4.dn.tlp@gmx.net>
MIME-Version: 1.0
Content-Type: multipart/signed; boundary="nextPart4148017.AZ4pE7FDsp";
	protocol="application/pgp-signature"; micalg=pgp-sha1
Content-Transfer-Encoding: 7bit
Message-Id: <200807211122.58744.michael@gorven.za.net>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 1)
Subject: Re: Fw: Re: Strong Crypto Support for GRUB2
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
X-List-Received-Date: Mon, 21 Jul 2008 09:23:15 -0000

--nextPart4148017.AZ4pE7FDsp
Content-Type: text/plain;
  charset="utf-8"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline

On Monday 21 July 2008 01:49:52 Simon Peter wrote:
> I'm still interested in getting strong crypto into grub mainline and
> while it's still not in, I just saw you guys proposed this as a project
> for Google's summer of code. Are you going to point students at the
> code I already produced? Would be a shame if you have someone replicate
> the work already done.

Hi Simon

I've been working on a LUKS module[1] for GRUB, and have used your patch as=
 a=20
starting point. I have added a few extra functions to the crypto module, an=
d=20
implemented CBC in the crypto module itself. I have also added a number of=
=20
ciphers and hashes[2]. I am still waiting for a proper review of my patch,=
=20
and for some license issues to be resolved. I think that my changes have=20
broken the devmapper module, but I intend to implement that functionality i=
n=20
the LUKS module some time.

Michael

[1] http://lists.gnu.org/archive/html/grub-devel/2008-05/msg00127.html
[2] http://lists.gnu.org/archive/html/grub-devel/2008-05/msg00157.html

=2D-=20
http://michael.gorven.za.net
PGP Key ID 6612FE85
S/MIME Key ID D33AEB31

--nextPart4148017.AZ4pE7FDsp
Content-Type: application/pgp-signature; name=signature.asc 
Content-Description: This is a digitally signed message part.

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.6 (GNU/Linux)

iD8DBQBIhFVyO9SWvWYS/oURAmKHAJ0dvX7QmuEFxZ02es3PDgnhTM6rjwCfa2HW
9boWIlPEeVjjW4R4vzjHXFw=
=ALGN
-----END PGP SIGNATURE-----

--nextPart4148017.AZ4pE7FDsp--


