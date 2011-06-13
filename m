Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1QWGas-00042K-Kx
	for mharc-grub-devel@gnu.org; Mon, 13 Jun 2011 19:30:54 -0400
Received: from eggs.gnu.org ([140.186.70.92]:41865)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1QWGap-00041m-9c
	for grub-devel@gnu.org; Mon, 13 Jun 2011 19:30:53 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1QWGak-0006mJ-Vm
	for grub-devel@gnu.org; Mon, 13 Jun 2011 19:30:50 -0400
Received: from mail-iw0-f169.google.com ([209.85.214.169]:35166)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1QWGak-0006li-H1
	for grub-devel@gnu.org; Mon, 13 Jun 2011 19:30:46 -0400
Received: by iwg8 with SMTP id 8so5890211iwg.0
	for <grub-devel@gnu.org>; Mon, 13 Jun 2011 16:30:45 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:message-id:date:from:user-agent:mime-version:to
	:subject:references:in-reply-to:x-enigmail-version:content-type;
	bh=noMtIqEDx6nT2kWDJaU7m2oX90vvw0Wvozqvam3J5fg=;
	b=qYgoS0ouBpb6ecAFkuf6951TJtDfVwaEnZ+Kw8yUosx1yg0PjbFvZGnkR4NCCP3do+
	zxDPXKAmfeqnjWX8DSuVu+sPhDf6hs9WpjI39Tqn1XkncTyhWZBhLfAs5ocrf5RFwBtm
	QqvubSJP3qhQcbulWdAG6SSOy6wtpNDuZEaws=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	b=eR/k418fGweqfIyKlSTsOlvmaUPcoai+Ms0T1x17rhfXKUBwEKAC8b344G6Lm6zS95
	9ncEU+wim9Q9D0e4DM3OuHszzkgVeECiSFKtKXRZfa00dH/o++JrDAyQKVihh944OV2H
	h1Jj+dGG4ilOqJiXKpN9Q6zeBR72j+frvZQzg=
Received: by 10.42.177.202 with SMTP id bj10mr6791892icb.21.1308007845163;
	Mon, 13 Jun 2011 16:30:45 -0700 (PDT)
Received: from debian.x201.phnet ([75.98.19.251])
	by mx.google.com with ESMTPS id y1sm5161765ica.16.2011.06.13.16.30.41
	(version=TLSv1/SSLv3 cipher=OTHER);
	Mon, 13 Jun 2011 16:30:43 -0700 (PDT)
Message-ID: <4DF69D90.5060502@gmail.com>
Date: Mon, 13 Jun 2011 19:30:24 -0400
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux x86_64; en-US;
	rv:1.9.2.17) Gecko/20110606 Iceowl/1.0b2 Icedove/3.1.10
MIME-Version: 1.0
To: grub-devel@gnu.org
Subject: Re: os-prober
References: <mailman.110.1307980830.24685.grub-devel@gnu.org>
	<AFFF3E11-513E-4354-94BF-C3621AD95F9F@yahoo.de>
In-Reply-To: <AFFF3E11-513E-4354-94BF-C3621AD95F9F@yahoo.de>
X-Enigmail-Version: 1.1.2
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enigA4779C03A7F8332222113E23"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 209.85.214.169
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
X-List-Received-Date: Mon, 13 Jun 2011 23:30:53 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enigA4779C03A7F8332222113E23
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 13.06.2011 16:28, Erik Heller wrote:
> Hi all,
>
> I have experienced the same problem for a while on Debian Sid (aptosid)=
 with the latest GRUB 1.99.
> OS-prober can detect my Windows Recovery partition (FAT32) but it doesn=
't detect my partition where Win Vista is installed on.
> So it still seems to be unfixed.
os-prober isn't and never was part of GRUB and is maintained by
debian-boot team instead. So this isn't right place to discuss it.
> Greetings
> Erik
>
>
>
>>   1. os-prober does not detect Windows if there is a /boot folder
>>      in the    Windows partition (yannubuntu@gmail.com)
>> Dear all,
>>
>> do you know if this bug has been corrected in GRUB 1.99 ?
>> https://bugs.launchpad.net/ubuntu/+source/grub2/+bug/796531
>>
>> Regards
>> ~Yann
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>


--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enigA4779C03A7F8332222113E23
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.11 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAk32nZgACgkQNak7dOguQglhbwEAh0pg469OFFBtxquR07W/SyI1
2jrxLTLHSeDWdbj/0qEA/R2WlN7WeKfd/Z083o/QYOgeyAJ5j16tYa4UUfx+j7uE
=0l0b
-----END PGP SIGNATURE-----

--------------enigA4779C03A7F8332222113E23--

