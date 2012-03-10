Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1S6Oji-0000FO-DB
	for mharc-grub-devel@gnu.org; Sat, 10 Mar 2012 11:01:38 -0500
Received: from eggs.gnu.org ([208.118.235.92]:54318)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1S6Ojd-0000BY-Uw
	for grub-devel@gnu.org; Sat, 10 Mar 2012 11:01:35 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1S6Ojc-0000zF-1i
	for grub-devel@gnu.org; Sat, 10 Mar 2012 11:01:33 -0500
Received: from mail-wi0-f169.google.com ([209.85.212.169]:56883)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1S6Ojb-0000z7-Mj
	for grub-devel@gnu.org; Sat, 10 Mar 2012 11:01:31 -0500
Received: by wibhm17 with SMTP id hm17so1452692wib.0
	for <grub-devel@gnu.org>; Sat, 10 Mar 2012 08:01:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	bh=DlyHCArBUlY640P87ANGHu1KXBa7xdSc5wc5kS9U5hw=;
	b=i/vyO/fWF20jTQICvQKZyz3x1q04RVNnMwUB2t2v2anMJ8WkWT8ILvhQLeBBkeDgnE
	Dy2UdqBUCLBhd0jmjv+LmCNuBzi561ySKFSRNI9vdejenOrrniAslarTwsouhS0jFUYM
	VE4itGmVe4cHG9BlZZhl8smgBJ8qHiHn9VZkapiPi9MFMIitKxVmiUFG8hkc2YEibN6K
	bJDRDDN/CEJS1W0sgTG+pVlu/5BBy3WdcaWylixafwcBkyBkVMc81i0nT+MIcOa2B1nT
	Z9gHjKECR8MhOfKMGORlaVxFVZ0iJ9UhKPGG1ycUtfjnyMycC7XeBjkFEPwZOcZkTMFF
	mCNA==
Received: by 10.180.85.70 with SMTP id f6mr13918494wiz.5.1331395289602;
	Sat, 10 Mar 2012 08:01:29 -0800 (PST)
Received: from fedora.x201.phnet (60-68.203-62.cust.bluewin.ch. [62.203.68.60])
	by mx.google.com with ESMTPS id n15sm15549390wiw.6.2012.03.10.08.01.27
	(version=TLSv1/SSLv3 cipher=OTHER);
	Sat, 10 Mar 2012 08:01:28 -0800 (PST)
Message-ID: <4F5B7AD6.2050705@gmail.com>
Date: Sat, 10 Mar 2012 17:01:26 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:10.0) Gecko/20120131 Thunderbird/10.0
MIME-Version: 1.0
To: grub-devel@gnu.org
Subject: Re: Remaining ZFS Changes for 2.00 (Was: Re: Freeze on 27 February)
References: <4F43C25C.2040106@gmail.com>
	<1329888906.16648.134.camel@watermelon.coderich.net>
	<4F45DDF0.2090908@gmail.com>
	<1330033617.3895.26.camel@watermelon.coderich.net>
	<4F4AC782.1090402@gmail.com>
	<1330322499.2901.5.camel@watermelon.coderich.net>
	<4F4BC95C.5040706@gmail.com>
	<1330371970.2901.34.camel@watermelon.coderich.net>
	<1331247110.6821.26.camel@watermelon.coderich.net>
	<4F5B597A.8030508@gmail.com>
	<1331394694.23327.147.camel@watermelon.coderich.net>
In-Reply-To: <1331394694.23327.147.camel@watermelon.coderich.net>
X-Enigmail-Version: 1.3.5
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig76B95639F5B8525B2A9AF778"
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
X-List-Received-Date: Sat, 10 Mar 2012 16:01:35 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig76B95639F5B8525B2A9AF778
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 10.03.2012 16:51, Richard Laager wrote:
> On Sat, 2012-03-10 at 14:39 +0100, Vladimir '=CF=86-coder/phcoder' Serb=
inenko
> wrote:
>> Please, don't forget xen counterpart in the future. It's not the first=

>> time I have to fix your patches for them
> I didn't realize the Linux code was duplicated for Xen. That seems
> sub-optimal. Can that be avoided somehow?
Yes, it can be moved to some common file but not during the freeze.
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel


--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enig76B95639F5B8525B2A9AF778
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.12 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAk9betYACgkQNak7dOguQglyuAD+Nk2yB9HfjSQVz4P95Sb0TCx6
aqC1hvc9UDEGKlj4RZ4A/3CVlmqnvD+0Yks6IGv1ISdfWWhA/nhfKwKo/JJQFpe7
=12hJ
-----END PGP SIGNATURE-----

--------------enig76B95639F5B8525B2A9AF778--

