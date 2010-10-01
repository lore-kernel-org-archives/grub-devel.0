Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1P1lJf-0000iF-Cr
	for mharc-grub-devel@gnu.org; Fri, 01 Oct 2010 15:30:47 -0400
Received: from [140.186.70.92] (port=37735 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1P1kkb-0001go-61
	for grub-devel@gnu.org; Fri, 01 Oct 2010 14:54:35 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1P1kap-00019a-2H
	for grub-devel@gnu.org; Fri, 01 Oct 2010 14:44:32 -0400
Received: from mail-fx0-f41.google.com ([209.85.161.41]:49884)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1P1kao-00018N-OQ
	for grub-devel@gnu.org; Fri, 01 Oct 2010 14:44:27 -0400
Received: by fxm10 with SMTP id 10so2959077fxm.0
	for <grub-devel@gnu.org>; Fri, 01 Oct 2010 11:44:26 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:subject:references:in-reply-to
	:x-enigmail-version:content-type;
	bh=dnPLvavUCc6nmUhdNNyrNAQRDIMgj6xEXtMW4i4xeq8=;
	b=gbqPqcFJWcZNbfRWb2N+uacGEd7MzyOTdOJdziXMKcejUawJ7FEqTPS1t2iJt/lP5/
	IBoUPkuJipJRPo1qvKUmIZynSNokHAxCC1bPEg9SZNCOV6v0AglOa7B5vKBN8TBvc/aa
	ZdDMZhmbBWk60/uCJK5kNmFXO2EC4Sg06i6LY=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	b=b9Fk+yactx/EtYLkdtjNp8vD3TgU3jpe6anDYPq6J5Il8GH9+RDhp/qY1xiDycvR9h
	jNsNTj/fdzJ2D8pl/sQZBZqP/ABEuqiB2prgjLNv8OWDjvLZ5N0MzzdoDnWwGPy3NQAx
	iMbE/w89MWVp4HTdvKg3r4M87IwdLPg6JVyzA=
Received: by 10.223.123.14 with SMTP id n14mr5807026far.106.1285958665947;
	Fri, 01 Oct 2010 11:44:25 -0700 (PDT)
Received: from debian.bg45.phnet (156-70.203-62.cust.bluewin.ch
	[62.203.70.156])
	by mx.google.com with ESMTPS id b36sm802706faq.11.2010.10.01.11.44.17
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Fri, 01 Oct 2010 11:44:18 -0700 (PDT)
Message-ID: <4CA62C00.9010205@gmail.com>
Date: Fri, 01 Oct 2010 20:44:16 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux x86_64; en-US;
	rv:1.9.1.11) Gecko/20100805 Icedove/3.0.6
MIME-Version: 1.0
To: grub-devel@gnu.org
References: <AANLkTi=7y2O9JFpNzXVp3tkP9q_jszmefRN1cNk+5EW+@mail.gmail.com>
In-Reply-To: <AANLkTi=7y2O9JFpNzXVp3tkP9q_jszmefRN1cNk+5EW+@mail.gmail.com>
X-Enigmail-Version: 1.0.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enigD0665D9982450D4DFC1C0005"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Reverse video highlighting oddity under grub EFI 64-bit
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 01 Oct 2010 19:30:43 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enigD0665D9982450D4DFC1C0005
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Please retest the trunk
On 09/02/2010 07:29 AM, meta tech wrote:
> Hi,
>
> I compiled grub2 from bzr for EFI 64-bit and installed it.
> The command line mode works normally, but the menu selection has some
> graphical oddity.
> When a line is selected, its characters should normally be video revers=
ed.
> However, instead of that, each normal letter is replaced by two dark
> grey solid character boxes (each has the size of the character box of
> a single character).
> Each space character is replaced by a middle grey solid character box
> (the colour is correct for the video reversed mode).
> When moving up one entry, the entry that becomes unselected stays with
> the dark grey solid boxes and is not redisplayed in non-video reverse
> mode.
> When moving down one entry, the entry that becomes unselected comes
> back to the normal non-video reverse mode.
>
> Apart from the visual problem, the menu entries work fine.
> I installed grub in a separate directory using the instructions on
> http://grub.enbug.org/TestingOnMacbook
> Version 1.98 has not the problem.
>
> I hope you can visualise my explanation.
> If you wish more information, do not hesitate to ask.
>
> Regards,
>
> metatech
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>
>  =20


--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enigD0665D9982450D4DFC1C0005
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.10 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAkymLAAACgkQNak7dOguQgkCywD9EheYiImo9l8JdalpjjYGa0YT
jp7r88PR6in/5gUASC4A/1DkIUZflYocDr7zjrWFxahjvdtKII242qQceY1uT7BS
=NUiR
-----END PGP SIGNATURE-----

--------------enigD0665D9982450D4DFC1C0005--

