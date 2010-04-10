Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1O0ZnF-0003Pm-Oj
	for mharc-grub-devel@gnu.org; Sat, 10 Apr 2010 08:28:09 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1O0ZnE-0003P1-JC
	for grub-devel@gnu.org; Sat, 10 Apr 2010 08:28:08 -0400
Received: from [140.186.70.92] (port=45092 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1O0ZnD-0003OU-D1
	for grub-devel@gnu.org; Sat, 10 Apr 2010 08:28:08 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <phcoder@gmail.com>) id 1O0ZnB-0003Nx-Vs
	for grub-devel@gnu.org; Sat, 10 Apr 2010 08:28:07 -0400
Received: from mail-fx0-f212.google.com ([209.85.220.212]:56303)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <phcoder@gmail.com>) id 1O0ZnB-0003Nk-Q5
	for grub-devel@gnu.org; Sat, 10 Apr 2010 08:28:05 -0400
Received: by fxm4 with SMTP id 4so3503931fxm.26
	for <grub-devel@gnu.org>; Sat, 10 Apr 2010 05:28:04 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:subject:references:in-reply-to
	:x-enigmail-version:content-type;
	bh=FhnSpzbkm6oe7T/TpGpwdlKOXeS9x/P+Zmj+SbYiToU=;
	b=n4YMBWLq0zlGzg9Ju/lhWMfLk1ayQI87GxnFmZjh9FySOXvQFjR+HmS7ytMY8jOcxY
	qSK7yPSiqQzc/+FsZCYXpa8A7Uv40fm3el8s1p+HPY0gL6+aYxtFRa0wBEaVvoc449PW
	vf/13BHUo8ZaZi6cjA675Fmb9VW513VN3MgOE=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	b=r4Ukmg03LNLNUvxx0GHH6MdxR6FP73x2Yo8pg4PWeS5nHfmCeC6vHRWLYc8W41y5he
	no1zzDUf41vT37PICw/WisYT3O7ww6gkVxQueJuBpBe9ptK9JW0PJJ/jHoPOYo+BtrtL
	TH87OVv+GdGxkVXwurmBL58fPNMNKlkuYWc1Q=
Received: by 10.223.143.9 with SMTP id s9mr1308725fau.52.1270902484577;
	Sat, 10 Apr 2010 05:28:04 -0700 (PDT)
Received: from debian.bg45.phnet ([81.62.19.134])
	by mx.google.com with ESMTPS id p9sm4896497fkb.33.2010.04.10.05.28.00
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Sat, 10 Apr 2010 05:28:04 -0700 (PDT)
Message-ID: <4BC06EC6.50207@gmail.com>
Date: Sat, 10 Apr 2010 14:27:50 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla-Thunderbird 2.0.0.22 (X11/20091109)
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
References: <4BC05C52.6010000@gmail.com> <10636033477393@192.168.2.69>
In-Reply-To: <10636033477393@192.168.2.69>
X-Enigmail-Version: 0.95.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig3AEBF6C98D923C09A0F6FF48"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: How to prepare an ISO 9660 CD for booting via GRUB ?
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
X-List-Received-Date: Sat, 10 Apr 2010 12:28:09 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig3AEBF6C98D923C09A0F6FF48
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Thomas Schmitt wrote:
> Hi,
>
>  =20
>> I've tested it on FreeBSD and grub-mkrescue worked fine with xorrisofs=

>> except:
>> 1) you need to use gmake instead of make
>>    =20
>
> What FreeBSD version is this ?
>  =20
8.0
> I test building of xorriso on own FreeBSD 8 and
> remotely on FreeBSD 6. My own ones are quite
> vanilla. Especially the 8-STABLE.
>
> Do you have a proposal how i could care for
> this by configure.ac ?
>
>
>  =20
It's not anything in source, just the instructions. It's:
=2E/configure && gmake
instead of
=2E/configure && make
source is fine
>> libisofs/util.c:116: warning: passing argument 2 of 'libiconv' from
>> incompatible pointer type
>> #define ICONV_CONST const
>>    =20
>
> Directly in libisofs/util.c ?
> (Or somewhere else in the autotools jungle ?)
>
>  =20
I tested it with a change directly.
> I know the complaint. It is harmless.
>  =20
I know, just wanted to make sure you're aware about this.


--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enig3AEBF6C98D923C09A0F6FF48
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.10 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org

iF4EAREKAAYFAkvAbswACgkQNak7dOguQgm6bAD/cEox0Ng4XJz8ssUfuIjrGc+5
uZZWnlrxVcgTmzP4gzwA+gPISWFNu/MTtoyGLCQvu8l5lQZbqd90F8zLpMszyEjf
=U8uH
-----END PGP SIGNATURE-----

--------------enig3AEBF6C98D923C09A0F6FF48--


