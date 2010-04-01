Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NxRO3-0000jx-3B
	for mharc-grub-devel@gnu.org; Thu, 01 Apr 2010 16:53:11 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NxRO1-0000ht-Fj
	for grub-devel@gnu.org; Thu, 01 Apr 2010 16:53:09 -0400
Received: from [140.186.70.92] (port=48875 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NxRO0-0000g0-79
	for grub-devel@gnu.org; Thu, 01 Apr 2010 16:53:09 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <phcoder@gmail.com>) id 1NxRNw-0007P4-Q7
	for grub-devel@gnu.org; Thu, 01 Apr 2010 16:53:08 -0400
Received: from mail-fx0-f227.google.com ([209.85.220.227]:46279)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <phcoder@gmail.com>) id 1NxRNw-0007Of-IZ
	for grub-devel@gnu.org; Thu, 01 Apr 2010 16:53:04 -0400
Received: by fxm27 with SMTP id 27so741113fxm.8
	for <grub-devel@gnu.org>; Thu, 01 Apr 2010 13:53:03 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:subject:references:in-reply-to
	:x-enigmail-version:content-type;
	bh=ehn29GwKV53MzYM8hw5U1OtStnGRgXqYK8pXSlCWSMo=;
	b=M8kQ9seXRsph2G9p7zaviSDjRJkSxla7wH0CPCh/838IzE6fYZLcmBCL93C2l6Y+kh
	/WYH1mHrEuI/SQ3kJgLJR5oLfdkqENW4NxKiRqV5m8vuNBtiVdT6x88XeAl2tezZMPGf
	AgBecLMbVRP8wCcivNu88czgUrqfS7PcyK+ts=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	b=A51JL2Hbw4n0epUSHaTeIFFkjecuYWMTe1WUjIUqw9JG3eudWpiDrwlGghQkKAflur
	bJiQtZw1l2TrvGKz0xrf+LxpEKHyELowfH5rcb752WRDG8rEJon2QDDOSkXazLzUQWkP
	Kcw5zVZUdOw3ejZE5qL4GrHOZs0ZnUjmU16es=
Received: by 10.223.60.148 with SMTP id p20mr1163028fah.54.1270155183427;
	Thu, 01 Apr 2010 13:53:03 -0700 (PDT)
Received: from debian.bg45.phnet (89-37.203-62.cust.bluewin.ch [62.203.37.89])
	by mx.google.com with ESMTPS id 1sm18626946fks.24.2010.04.01.13.53.02
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Thu, 01 Apr 2010 13:53:02 -0700 (PDT)
Message-ID: <4BB507A7.9000004@gmail.com>
Date: Thu, 01 Apr 2010 22:52:55 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla-Thunderbird 2.0.0.22 (X11/20091109)
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
References: <1270150090.5654.3.camel@oddman.donahues.us.>
	<105802505211081@192.168.2.69>
In-Reply-To: <105802505211081@192.168.2.69>
X-Enigmail-Version: 0.95.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enigE23ADC780110F08C5EB5AD4C"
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
X-List-Received-Date: Thu, 01 Apr 2010 20:53:09 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enigE23ADC780110F08C5EB5AD4C
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Thomas Schmitt wrote:
>>>   mkisofs -V "$volid" -o xxx.iso -R -b boot/grub/stage2_eltorito
>>> -no-emul-boot -boot-load-size 4 -boot-info-table somedir
>>>      =20
>
> Is that GRUB2 or GRUB-Legacy ?
> (I'd like to support both. But GRUB2 is of
>  course first goal.)
>  =20
GRUB Legacy isn't developed anymore. As a matter of fact we don't even
support it anymore.
GRUB Legacy is off-topic on this list in most cases.



--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enigE23ADC780110F08C5EB5AD4C
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.10 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org

iF4EAREKAAYFAku1B60ACgkQNak7dOguQglHmAD9FHsif05CX7z+8nTPzTFZgaPw
jH8UjT2tpkpJDXTq7m4A/A6Dy5mUi8clT0i4hmhPbzl5Go63/ZamG7iOTJ83VIa7
=abUd
-----END PGP SIGNATURE-----

--------------enigE23ADC780110F08C5EB5AD4C--


