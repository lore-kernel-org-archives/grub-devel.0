Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OnwOL-0001A8-6R
	for mharc-grub-devel@gnu.org; Tue, 24 Aug 2010 12:30:29 -0400
Received: from [140.186.70.92] (port=59629 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OnwOH-00016q-4A
	for grub-devel@gnu.org; Tue, 24 Aug 2010 12:30:26 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <phcoder@gmail.com>) id 1OnwOF-0002qp-Ta
	for grub-devel@gnu.org; Tue, 24 Aug 2010 12:30:25 -0400
Received: from mail-bw0-f41.google.com ([209.85.214.41]:57548)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <phcoder@gmail.com>) id 1OnwOF-0002qa-PB
	for grub-devel@gnu.org; Tue, 24 Aug 2010 12:30:23 -0400
Received: by bwz6 with SMTP id 6so6394284bwz.0
	for <grub-devel@gnu.org>; Tue, 24 Aug 2010 09:30:23 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:subject:references:in-reply-to
	:x-enigmail-version:content-type;
	bh=qD6Th5/wlTWNHhdI4xMeDr81XaXODyVgwDejMWu9vDs=;
	b=lCr6CKQW8XTp7Ii5dDW25ljyPT+lwBq6yoyo9Va6Rdo0hlrLkBUGL/i/6K03ZMrd+P
	IOvw0sMXeZOIafUSAcEYpRzOCZQs3JIh7wOaL3kGIc7flI3lCmhDRH7YXPZnsB/A4AC6
	MMH18Hj986j1gZj5COAKm5UN3azKY5z8Il1iY=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	b=v1hrT1Eltg4D2ZYAdwZF/D8X0J7FrsyrAZWoFABL+L0iqmMi6yLuAxF/s3rxCSNOdI
	FaXKIL+ZJtoeQDoiUNKdm7jYChVXiRGwZ6bjE78NAZLTngahm87X1ZLa/f71BogBnJQJ
	J9Ha44+Gj298xwpzHghLNc4Dx4f6xlks8XYXk=
Received: by 10.204.61.145 with SMTP id t17mr5042967bkh.25.1282667423050;
	Tue, 24 Aug 2010 09:30:23 -0700 (PDT)
Received: from debian.bg45.phnet (gprs05.swisscom-mobile.ch [193.247.250.5])
	by mx.google.com with ESMTPS id y19sm232338bkw.18.2010.08.24.09.30.19
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Tue, 24 Aug 2010 09:30:22 -0700 (PDT)
Message-ID: <4C73F399.5090208@gmail.com>
Date: Tue, 24 Aug 2010 18:30:17 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux x86_64; en-US;
	rv:1.9.1.11) Gecko/20100805 Icedove/3.0.6
MIME-Version: 1.0
To: grub-devel@gnu.org
References: <AANLkTik3JNoyx=PFgJZyJTWzParZOmF7+TDnAWRn1hRd@mail.gmail.com>	<AANLkTinKiF0fjx8S5Wvjz0KLiKW9uwFLpChLXLmL7ui9@mail.gmail.com>	<AANLkTikn-inWp0DakoDxasUnHc2Y5tTML0NJFBa6GmT6@mail.gmail.com>	<20100824105447.GY21862@riva.ucam.org>
	<AANLkTi=05-O8gp8GY0ByirUMdJb44FtAS3Nz_Zb3T-TR@mail.gmail.com>
In-Reply-To: <AANLkTi=05-O8gp8GY0ByirUMdJb44FtAS3Nz_Zb3T-TR@mail.gmail.com>
X-Enigmail-Version: 1.0.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enigF18CE5B0099CE0731590CCD4"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Automake build system merge into mainline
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
X-List-Received-Date: Tue, 24 Aug 2010 16:30:26 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enigF18CE5B0099CE0731590CCD4
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable


> I am sorry, but I am not well versed with all the legal issues
> concerning licenses. But that was the main reason you guys created
> grub-extras, because of licensing issues right.
Only for cases when legal status is sufficiently clear, redistribuable
but not confirmed by a written document.
>  Thats also the reason
> why zfs is in grub-extras instead of being in the main repo, because
> of CDDL license.
>  =20
zfs code in grub-extras is based on zfs code released by Sun under
GPLv2+ in their version of grub-legacy.
>  =20
>> (I'd love to, since Surbhi is a colleague of mine and she's worked har=
d
>> on this, but we would be in breach of various people's licences by doi=
ng
>> so without permission.)
>>
>> --
>> Colin Watson                                       [cjwatson@ubuntu.co=
m]
>>
>> _______________________________________________
>> Grub-devel mailing list
>> Grub-devel@gnu.org
>> http://lists.gnu.org/mailman/listinfo/grub-devel
>>
>>    =20
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>
>  =20


--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enigF18CE5B0099CE0731590CCD4
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.10 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAkxz85kACgkQNak7dOguQglkawD/TKjH03haHVIyd4LC2p4ugsi7
du/qaKb9Q6bUmaonFJ0A/RkQwquXwpweNDd8E+Qxaqc1ZjBMbYp9Jw33N0ZgkE8L
=7kpO
-----END PGP SIGNATURE-----

--------------enigF18CE5B0099CE0731590CCD4--

