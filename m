Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NinBR-00073E-JJ
	for mharc-grub-devel@gnu.org; Sat, 20 Feb 2010 06:07:37 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NinBP-00072C-Qu
	for grub-devel@gnu.org; Sat, 20 Feb 2010 06:07:35 -0500
Received: from [140.186.70.92] (port=50110 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NinBM-0006bj-M2
	for grub-devel@gnu.org; Sat, 20 Feb 2010 06:07:34 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <phcoder@gmail.com>) id 1Nin7m-0008CO-K9
	for grub-devel@gnu.org; Sat, 20 Feb 2010 06:03:53 -0500
Received: from mail-ew0-f228.google.com ([209.85.219.228]:46131)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <phcoder@gmail.com>) id 1Nin7m-0008CE-DR
	for grub-devel@gnu.org; Sat, 20 Feb 2010 06:03:50 -0500
Received: by ewy28 with SMTP id 28so949905ewy.8
	for <grub-devel@gnu.org>; Sat, 20 Feb 2010 03:03:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:subject:references:in-reply-to
	:x-enigmail-version:content-type;
	bh=XX6Tha+lKyQTAdCXak/uzmo4x7SPQVohk9H+GEZHRR0=;
	b=Y+dOlPYPKQxJRUuq/GMaluLKffcgrLVJGEUnfEKmDtGu3Tyy2uLvBiDii6nODYRYRO
	6KNv7ULDazRmmVR0mfugjYCdf0fjJVQo75bH2HZAyl5AzTU1UpwA2i6hFN5XW11yqV68
	z4WOOk/JIAfQ9XB/bzf6r7Un2zbAkf8Lqd3rM=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	b=oKRDAAhafKPEysSq8t1aJL3NGRfQjnS2ama0dhSrfrFcqJyNAEG8hVDAPfs6DLPFeX
	lw6Hrv7J/0KISvOhKKXgDV41IeQlmmcofYJlqmWEtd6xBtEFAsJATgoG5Eg2s5pU2Smh
	6Yq1Z4pWynKW86f00aZfMOJPHNCSD9msykbUU=
Received: by 10.213.97.28 with SMTP id j28mr2033907ebn.44.1266663829499;
	Sat, 20 Feb 2010 03:03:49 -0800 (PST)
Received: from debian.bg45.phnet ([81.62.151.15])
	by mx.google.com with ESMTPS id 14sm708038ewy.7.2010.02.20.03.03.47
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Sat, 20 Feb 2010 03:03:47 -0800 (PST)
Message-ID: <4B7FC18C.7020103@gmail.com>
Date: Sat, 20 Feb 2010 12:03:40 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla-Thunderbird 2.0.0.22 (X11/20091109)
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
References: <29547223.11266392506886.JavaMail.root@wombat>
In-Reply-To: <29547223.11266392506886.JavaMail.root@wombat>
X-Enigmail-Version: 0.95.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig221684F77C376EF7DBDD9C20"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [patch] GRUB possible patches
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sat, 20 Feb 2010 11:07:36 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig221684F77C376EF7DBDD9C20
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

gburanov@gmail.com wrote:
>> First part applied
>>    =20
> Thanks!
>
>  =20
>> Please don't put unrelated patches into single file. Fast look on the
>> joliet.c of mkisofs suggests that it's not the case for its joliet. It=

>> seems there is more to it. Can you find some normative documents?
>>    =20
>
> I searched a bit and found the following information:
> Doc: http://www.transelectro.ru/technology/standard/joliet_spec.htm
> In the documentation:=20
>
> "Simply put, SEPARATOR 1 and SEPARATOR 2 shall be expanded to 16-bits".=

>
> SEPARATOR 2 is ';' - which is used signify the version number of a file=
=2E
>
> About mkisofs - it seems it's just their implementation of joilet, they=
 can use or not use versioning
> See this topic
> http://www.mail-archive.com/cdwrite@other.debian.org/msg03199.html
>
>  =20
Ok, I agree that it should be fixed but I made and applied a slightly
different fix
>> We use only C-style comments
>>    =20
> Ok, I will create new patch soon
>
>  =20


--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enig221684F77C376EF7DBDD9C20
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.10 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org

iF4EAREKAAYFAkt/wZIACgkQNak7dOguQgkLjwD/Tki1piodJfHI8ex0bYj3sB2w
sJHtSWlGAo9JA/ezebwA/0/NwPyU2HRyEMi4T3Ov8OIOY2iNeFRnXMOtinH3sO6H
=da1s
-----END PGP SIGNATURE-----

--------------enig221684F77C376EF7DBDD9C20--


