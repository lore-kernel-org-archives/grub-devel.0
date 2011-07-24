Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1QkmYS-0001Qr-SA
	for mharc-grub-devel@gnu.org; Sat, 23 Jul 2011 20:28:24 -0400
Received: from eggs.gnu.org ([140.186.70.92]:33384)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1QkmYQ-0001Ot-3w
	for grub-devel@gnu.org; Sat, 23 Jul 2011 20:28:22 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1QkmYP-0002J2-5E
	for grub-devel@gnu.org; Sat, 23 Jul 2011 20:28:22 -0400
Received: from mail-ww0-f49.google.com ([74.125.82.49]:57467)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1QkmYO-0002Iy-W2
	for grub-devel@gnu.org; Sat, 23 Jul 2011 20:28:21 -0400
Received: by wwf22 with SMTP id 22so2536422wwf.30
	for <grub-devel@gnu.org>; Sat, 23 Jul 2011 17:28:20 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	bh=k+pWjj2mVPgMQn/SJtIsiRmEv2yIbKpn3HEJ89njzb0=;
	b=g4aOmb3qzOeFBUB2PJg3EZjlXc2nySDKlurJbQWdDN0bb2DXZdD7V5R7YgpkdSTp9r
	LiHYf1W8s5xnxZys7SeT4m0ihRa4Vn52qLSGMvQmRnoNUxWgOMFQNiR4/0Q7D2gcmfC3
	4yNgizRDyVr8F9UriU8H7xKNLicgBmMnRDjrk=
Received: by 10.216.132.214 with SMTP id o64mr2429746wei.75.1311467224477;
	Sat, 23 Jul 2011 17:27:04 -0700 (PDT)
Received: from debian.x201.phnet (92-41.62-81.cust.bluewin.ch [81.62.41.92])
	by mx.google.com with ESMTPS id w8sm2463418wec.0.2011.07.23.17.27.02
	(version=TLSv1/SSLv3 cipher=OTHER);
	Sat, 23 Jul 2011 17:27:03 -0700 (PDT)
Message-ID: <4E2B66D3.8080709@gmail.com>
Date: Sun, 24 Jul 2011 02:26:59 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux x86_64; en-US;
	rv:1.9.2.18) Gecko/20110626 Iceowl/1.0b2 Icedove/3.1.11
MIME-Version: 1.0
To: devkral <devkral@web.de>, The development of GRUB 2 <grub-devel@gnu.org>
Subject: Re: encrypted partitions aren't recognized in a good way
References: <1311164827.2359.13.camel@archal> <4E26EB0E.4040903@gmail.com>	
	<1311277164.1790.12.camel@archal> <4E28834B.9020200@gmail.com>
	<1311463612.1769.4.camel@archal>
In-Reply-To: <1311463612.1769.4.camel@archal>
X-Enigmail-Version: 1.1.2
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig70C0ADADB7E7A4D573A828C8"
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
X-List-Received-Date: Sun, 24 Jul 2011 00:28:23 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig70C0ADADB7E7A4D573A828C8
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Keep the list CC'ed. It's not difficult
On 24.07.2011 01:26, devkral wrote:
> Am Donnerstag, den 21.07.2011, 21:51 +0200 schrieb Vladimir
> '=CF=86-coder/phcoder' Serbinenko:
>> Please keep the list CC'ed.
>> On 21.07.2011 21:39, devkral wrote:
>>> sorry, I don't understand the uuid-LUKS logic of grub-probe and dmset=
up
>>> doesn't support this check.
>> dmsetup info /dev/mapper/mycrypt gives:
>> ...
>> UUID: CRYPT-LUKS1-xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx-mycrypt_unformatted=

>> And with grub-probe -t cryptodisk_uuid /mnt/crypt
>> you have:
>> xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx
>> Where xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx is the unique UUID which is als=
o
>> used in /dev/disk/by-uuid/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx, just
>> formatted differently.
>> The patch as is unnecessarily uses a heavily different codepath than
>> non-crypt ones. From maintainance point of view this is unacceptable.
>>
> thx, here the new patch. Sorry for the delay.


--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enig70C0ADADB7E7A4D573A828C8
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.11 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAk4rZtMACgkQNak7dOguQgm43wD/Vk1GFyyfECxvn29PONm2n2Ar
6w3DSWR/zc8jqi1EV3cBALo8eDOUAoXvmtN1Gm9Bvx7M2huNQFt2fiEx+ofYq7+U
=T8AS
-----END PGP SIGNATURE-----

--------------enig70C0ADADB7E7A4D573A828C8--

