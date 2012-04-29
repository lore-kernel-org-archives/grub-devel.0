Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1SOX4d-0001J3-RK
	for mharc-grub-devel@gnu.org; Sun, 29 Apr 2012 12:34:11 -0400
Received: from eggs.gnu.org ([208.118.235.92]:44313)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1SOX4b-0001Hy-AW
	for grub-devel@gnu.org; Sun, 29 Apr 2012 12:34:10 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1SOX4Z-0001tS-Fn
	for grub-devel@gnu.org; Sun, 29 Apr 2012 12:34:08 -0400
Received: from mail-wi0-f169.google.com ([209.85.212.169]:40237)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1SOX4Z-0001pn-6b
	for grub-devel@gnu.org; Sun, 29 Apr 2012 12:34:07 -0400
Received: by wibhm17 with SMTP id hm17so1744218wib.0
	for <grub-devel@gnu.org>; Sun, 29 Apr 2012 09:34:05 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	bh=MynSA1ATHfwCj7CoQeLWOXrYUthRANqXUK6mnmKzoYI=;
	b=M7N9u5oHpTvyEF5yLCLPG0qE7qoG1X0XCGyKM1U3bV+zZz5UUAqRpTLOorGzA+H7Ck
	xacU2LQEhiSACb0cus33oKytHXEP5B+fBLDrzZgdIjA9JsnWGYcD2jwJXjLKW+xlv9Ju
	5HZeKak4d1vUyhu6Y+cgEgTfrtZQuRdAni0+cE1U968CPu8yTUAjHbtiQpE7u6NNrEyS
	UpqgKGFOHMokDMBWi4l0LVbyu7epbie83bFNAUalllPfYOA2+R587tU6gU7OHbVRb4F5
	B244bhF7Gt0ldInjWBB8OFE4H6DaV9stPEFtnfBr9lFIJJvsCS4eHnauLIeza0VdvYp4
	wZow==
Received: by 10.180.105.194 with SMTP id go2mr13612177wib.22.1335717245232;
	Sun, 29 Apr 2012 09:34:05 -0700 (PDT)
Received: from debian.x201.phnet (226-72.76-83.cust.bluewin.ch. [83.76.72.226])
	by mx.google.com with ESMTPS id 17sm22358344wis.0.2012.04.29.09.34.02
	(version=TLSv1/SSLv3 cipher=OTHER);
	Sun, 29 Apr 2012 09:34:04 -0700 (PDT)
Message-ID: <4F9D6D77.6090604@gmail.com>
Date: Sun, 29 Apr 2012 18:33:59 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:10.0.3) Gecko/20120329 Icedove/10.0.3
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH] bug fix for bootp
References: <CAF-6-Q1eTKB3+fVS2aLeCqTozmzib0m1siHqDzr_NBV7hy8Ssg@mail.gmail.com>
In-Reply-To: <CAF-6-Q1eTKB3+fVS2aLeCqTozmzib0m1siHqDzr_NBV7hy8Ssg@mail.gmail.com>
X-Enigmail-Version: 1.4.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig522D18AD601166A818DBC68A"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 209.85.212.169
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
X-List-Received-Date: Sun, 29 Apr 2012 16:34:10 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig522D18AD601166A818DBC68A
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 29.04.2012 06:17, Bean wrote:
> Hi,
>
> DHCP offer can use multicast address, so instead of comparing the
> target address, we should compare the mac field in the dhcp packet.
Could you adjust this patch to the fact that there may be several
simultaneous bootp active requests from GRUB for different MAC addresses?=

>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel


--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enig522D18AD601166A818DBC68A
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.12 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAk+dbXcACgkQNak7dOguQgn7YgEAtoHWNNK0Eszj3ZIA4/MtGqLN
pHOhxPufkNeiccfXjZYA/0PBCtMAzQgVYp8JnYsRTaZUYgtaCb+CUEPrlEVVCjUu
=jIEK
-----END PGP SIGNATURE-----

--------------enig522D18AD601166A818DBC68A--

