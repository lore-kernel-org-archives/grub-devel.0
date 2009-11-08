Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1N7AeK-0002tc-P2
	for mharc-grub-devel@gnu.org; Sun, 08 Nov 2009 11:29:56 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1N7AeI-0002tF-NV
	for grub-devel@gnu.org; Sun, 08 Nov 2009 11:29:54 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1N7AeI-0002sr-3j
	for grub-devel@gnu.org; Sun, 08 Nov 2009 11:29:54 -0500
Received: from [199.232.76.173] (port=42717 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1N7AeH-0002so-Q2
	for grub-devel@gnu.org; Sun, 08 Nov 2009 11:29:53 -0500
Received: from mail-ew0-f228.google.com ([209.85.219.228]:62992)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1N7AeH-0001M9-Fk
	for grub-devel@gnu.org; Sun, 08 Nov 2009 11:29:53 -0500
Received: by mail-ew0-f228.google.com with SMTP id 28so2683473ewy.42
	for <grub-devel@gnu.org>; Sun, 08 Nov 2009 08:29:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:subject:references:in-reply-to
	:x-enigmail-version:content-type;
	bh=JyeEPucadY36+3czGAKFgBf+2aCQbozP067CfXZnmvQ=;
	b=WK16hLtxqbRT57/HFkeLMSg6LN8phf6oZAnI/uEx5/x32H/20I0CKRpYZNREk1ea+i
	yyjUpE9gAgoCTBSr60oFLBuQAWmvDEgHQdS/RFxdk07kCitg8e9P8bLSabOXx/jfdzU0
	cCpyTy5c2U/X5GRTHSppwuWZpp1wbETopH0nw=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	b=dPTJO4h8a7/sPphHjavn1de0Ahuicp9S/CHMjOVOiBmxdpHnndm/ByhGzQEvCvcxiJ
	yHNLzMjGHzr0/K0/La4njA5ZR7ix0Zj5hORNyGMTATGghGcXbq7FJ48cqt5+42lGxjRF
	8uAFNFHA5hntPc58QJkvzeQ4OitvriOxkiu80=
Received: by 10.213.25.66 with SMTP id y2mr6076403ebb.93.1257697793031;
	Sun, 08 Nov 2009 08:29:53 -0800 (PST)
Received: from debian.bg45.phnet (24-106.76-83.cust.bluewin.ch [83.76.106.24])
	by mx.google.com with ESMTPS id 7sm3811205eyg.33.2009.11.08.08.29.51
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Sun, 08 Nov 2009 08:29:52 -0800 (PST)
Message-ID: <4AF6F1CF.9060606@gmail.com>
Date: Sun, 08 Nov 2009 17:29:03 +0100
From: Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>
User-Agent: Mozilla-Thunderbird 2.0.0.22 (X11/20090701)
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
References: <42ef9b290911080823x2441eae1sd7dc179be06e9db@mail.gmail.com>
In-Reply-To: <42ef9b290911080823x2441eae1sd7dc179be06e9db@mail.gmail.com>
X-Enigmail-Version: 0.95.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enigD03E153B4332132BEA438FA0"
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Urgend help needed: grub2 overwrote my encrypted hd0 mbr
 installing ubuntu 9.10 on a USB stick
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
X-List-Received-Date: Sun, 08 Nov 2009 16:29:55 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enigD03E153B4332132BEA438FA0
Thomas H=C3=B6henleitner wrote: 

> Yes, yes yes - it is my fault and very sorry sorry asking for your
> attention.
>
This mailing list isn't for help request. If you want help, especially
urgently come to #grub on IRC
>
>     * I told Ubuntu not to touch my hd0
>     * I did not check the default setting and this way grub2 went on
>       my encrypted hd0 (probably only the mbr was overwritten)
>     * The USB stick does not boot now (what is out of interest right
>       now) - but I can access it with the help of the live CD
>     * I can not access my pc anymore because of the overwritten mbr
>     * I did not found a backup copy of my hd0 mbr on the usb stick
>     * I was looking in the grub2 doc and man
>     * I searched this mailing list archive for mbr
>
>
> HERE IS MY QUESTION: Does grub2 save the overwritten mbr anyhow so
> that I can write it back with dd? Please please could you give me a
> hint if there is a backup of the mbr.
>
>
> I need my pc tomorrow morning for my work. So it is really urgent.
>
>
>
> Thomas
>
>
> -----------------------------------------------------------------------=
-
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>  =20


--=20
Regards
Vladimir 'phcoder' Serbinenko
Personal git repository: http://repo.or.cz/w/grub2/phcoder.git=20



--------------enigD03E153B4332132BEA438FA0
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.10 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org

iF4EAREKAAYFAkr28f4ACgkQNak7dOguQglvqQD8CjlT0z0BCBKAfxWGvSUiRa7l
G7ZYqVb4gtdJOLfPvc4A/1CWZehquyP+gZI/AubmeNu6xaD5pgiOg4iRWc3MebgC
=o0zT
-----END PGP SIGNATURE-----

--------------enigD03E153B4332132BEA438FA0--


