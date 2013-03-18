Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1UHfwg-0007sP-1L
	for mharc-grub-devel@gnu.org; Mon, 18 Mar 2013 15:42:10 -0400
Received: from eggs.gnu.org ([208.118.235.92]:56543)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1UHfwb-0007ru-La
	for grub-devel@gnu.org; Mon, 18 Mar 2013 15:42:08 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1UHfwa-0002eP-43
	for grub-devel@gnu.org; Mon, 18 Mar 2013 15:42:05 -0400
Received: from mail-ea0-x233.google.com ([2a00:1450:4013:c01::233]:49909)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1UHfwZ-0002eB-UW
	for grub-devel@gnu.org; Mon, 18 Mar 2013 15:42:04 -0400
Received: by mail-ea0-f179.google.com with SMTP id f15so2646909eak.10
	for <grub-devel@gnu.org>; Mon, 18 Mar 2013 12:42:02 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=x-received:message-id:date:from:user-agent:mime-version:to:subject
	:references:in-reply-to:x-enigmail-version:content-type;
	bh=Id2Crk3Irjwq8ndJTybAWIRpGH06lsITQCWi+F8Xo3w=;
	b=Ed87yDNI4G6evnBcLBtf2WbIXBCl5DrGgv3hnGn2Bj8b3Xm6Q9IycBXwX+WN0YC22v
	tizXKAcI2/Jegau3IFL3Bpm/IGoVdvHogBmSXF9AdanbrAImsWJMQ8yCwhGq6ZFuGW4C
	jX4pgLuJwpHZcAusXx8yOmlsDt8I3RH2GZJJ58SWeprCFpOZlESSPOvBjtdnzn5Do/sr
	yabY0iLHDlVLV3n7DKqYMtvJ4hLMK4O1w2w5LHtOdKh8Y6EksGRFevj8l4vb+Wom4xEj
	29olLu+n0d+9vkOa6+YkIagUBdlCJZsuhFCnq8DlnWD5DKVDoG055gKAjFl9nBRmfzRy
	7Tng==
X-Received: by 10.15.34.198 with SMTP id e46mr51887142eev.27.1363635722614;
	Mon, 18 Mar 2013 12:42:02 -0700 (PDT)
Received: from debian.x201.phnet ([217.193.148.98])
	by mx.google.com with ESMTPS id t4sm29067186eel.0.2013.03.18.12.42.01
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Mon, 18 Mar 2013 12:42:01 -0700 (PDT)
Message-ID: <51476E07.5030000@gmail.com>
Date: Mon, 18 Mar 2013 20:41:59 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:10.0.12) Gecko/20130116 Icedove/10.0.12
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: USB3 3TB HDD boot
References: <20130304191935.GF20462@csclub.uwaterloo.ca>
	<5134F71F.1040300@gmail.com>
	<20130304194307.GJ20462@csclub.uwaterloo.ca>
	<DA9F8AC9-ACE8-4028-A3C6-A699F0402B7E@colorremedies.com>
	<51359D36.1040105@gmail.com>
	<4C3F5BBE-86BD-488F-A5FE-9D834B428189@colorremedies.com>
	<20130315063812.4b84a40f@opensuse.site>
	<F2178D57-BC75-441E-A02C-7CF32A94C0FB@colorremedies.com>
	<20130315145129.GA1271@csclub.uwaterloo.ca>
	<318BCF38-E9A6-4AE3-907B-21F22CC00A4B@colorremedies.com>
	<20130315175343.GB1271@csclub.uwaterloo.ca>
	<2A9C3A6A-24A5-4E5E-B775-7A690447A875@colorremedies.com>
	<CAN+r_444KSB_dZeSd6cRjxqpfeuUWdMaTut=z0obtzBra0rTeQ@mail.gmail.com>
	<7F055B80-FE9D-4094-8415-C033C7D8778B@colorremedies.com>
In-Reply-To: <7F055B80-FE9D-4094-8415-C033C7D8778B@colorremedies.com>
X-Enigmail-Version: 1.4.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enigF3F1DC305D54A04B4C111E02"
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4013:c01::233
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
X-List-Received-Date: Mon, 18 Mar 2013 19:42:09 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enigF3F1DC305D54A04B4C111E02
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 18.03.2013 19:56, Chris Murphy wrote:

>=20
> On Mar 18, 2013, at 12:34 PM, Bob Lemar <forega17@gmail.com> wrote:
>=20
>> Guys, forget about 4K sectors. The problem is starting USB attached dr=
ive.
>=20
> Other USB drives aren't causing the reported problem, including other U=
SB 3TB drives.
>=20
> Maybe the issue is the computer is USB 2.0 and this particular 4Kn driv=
e is in a USB 3.0 enclosure, even if in theory the USB 3.0 drive should j=
ust fallback to 2.0.
>=20

It doesn't matter. I also tried with a 160GB 4Kn native disk. It wasn't
bootable on any BIOS-based system either

>=20
> Chris Murphy
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>=20




--------------enigF3F1DC305D54A04B4C111E02
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.12 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAlFHbggACgkQNak7dOguQgk70wD9HxYu/bWWh2j9obZ7jfdOycAe
xuGktoIkJZ+2joc3xgQA/i67qHPfXFUQJbskZdFsCGCxt5e7eqy+TmK0Q6ONop3Z
=naVN
-----END PGP SIGNATURE-----

--------------enigF3F1DC305D54A04B4C111E02--

