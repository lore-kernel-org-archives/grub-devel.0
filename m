Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1R8vBF-0007mQ-34
	for mharc-grub-devel@gnu.org; Wed, 28 Sep 2011 10:32:13 -0400
Received: from eggs.gnu.org ([140.186.70.92]:55984)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1R8vBC-0007mG-Vz
	for grub-devel@gnu.org; Wed, 28 Sep 2011 10:32:12 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1R8vBB-0002T3-Km
	for grub-devel@gnu.org; Wed, 28 Sep 2011 10:32:10 -0400
Received: from mail-ww0-f49.google.com ([74.125.82.49]:42594)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1R8vBB-0002Sy-Ek
	for grub-devel@gnu.org; Wed, 28 Sep 2011 10:32:09 -0400
Received: by wwp14 with SMTP id 14so6817033wwp.30
	for <grub-devel@gnu.org>; Wed, 28 Sep 2011 07:32:08 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	bh=z11hhN9JcmgreOwxEt4fmJlEprzxR23JSiuHhhm59qw=;
	b=G8aZ7YVJP319aemmMmcoPClBOHoBAyZpmB659lTR7KWKkT5USIsgp6f7gMhpUZve6A
	YEfyFhkgsThOo+PQiT7rwqZ1xfotc8T/K/j9otGHey0U6e6bzHY4JMfdY7RI/NjaP7KA
	D4mNjCsGZ0P6rCiIJHKzEEqTrkjFIbSCSk3L4=
Received: by 10.216.181.72 with SMTP id k50mr5916859wem.18.1317220328151;
	Wed, 28 Sep 2011 07:32:08 -0700 (PDT)
Received: from debian.x201.phnet (public-docking-hg-6-173.ethz.ch.
	[129.132.216.173])
	by mx.google.com with ESMTPS id fr18sm40830594wbb.9.2011.09.28.07.32.06
	(version=TLSv1/SSLv3 cipher=OTHER);
	Wed, 28 Sep 2011 07:32:07 -0700 (PDT)
Message-ID: <4E832FE2.80805@gmail.com>
Date: Wed, 28 Sep 2011 16:32:02 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux x86_64; en-US;
	rv:1.9.2.21) Gecko/20110831 Iceowl/1.0b2 Icedove/3.1.13
MIME-Version: 1.0
To: grub-devel@gnu.org
Subject: Re: efi boot, nvidia, macbookair3,1
References: <87fwko3ru7.fsf@research.att.com> <4E832FC6.3010601@gmail.com>
In-Reply-To: <4E832FC6.3010601@gmail.com>
X-Enigmail-Version: 1.1.2
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enigA5BB9882B11CEA121861A185"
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
X-List-Received-Date: Wed, 28 Sep 2011 14:32:12 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enigA5BB9882B11CEA121861A185
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 28.09.2011 16:31, Vladimir '=CF=86-coder/phcoder' Serbinenko wrote:
> On 26.08.2011 21:17, Trevor Jim wrote:
>> Hi, I'm trying to debug nvidia graphics with EFI boot on a
>> MacbookAir3,1.  Any pointers would be appreciated.
>>
>> EFI boots fine to console.  Black screen on xinit with nvidia driver.
>>
>> I hear nouveau is the same, however, the following bug report indicate=
s
>> the problem is that nouveau (and presumably nvidia) expects the bios
>> information in a different location than provided by grub:
>>
>>     https://bugs.freedesktop.org/show_bug.cgi?id=3D35267#c10
>>
>> Where would be the place to fix this?  fakebios/loadbios?  Not grub? :=
-)
> You probably need to load your ACPI tables as well.
Have a look at "acpi" command
>> -T
>>
>> _______________________________________________
>> Grub-devel mailing list
>> Grub-devel@gnu.org
>> https://lists.gnu.org/mailman/listinfo/grub-devel
>>
>


--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enigA5BB9882B11CEA121861A185
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.11 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAk6DL+IACgkQNak7dOguQgmZWgEAwSJriG7wdjFqhBcld+LEt7ld
D2bLtHrrfrJ3BuD5sb0A/1Clso8UupJPJgsm05F4wrKMlexByOyZrbbm+S2eImfe
=sho3
-----END PGP SIGNATURE-----

--------------enigA5BB9882B11CEA121861A185--

