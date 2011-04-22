Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1QDP1R-0006TJ-KZ
	for mharc-grub-devel@gnu.org; Fri, 22 Apr 2011 18:40:21 -0400
Received: from eggs.gnu.org ([140.186.70.92]:52806)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1QDP1P-0006TD-Sz
	for grub-devel@gnu.org; Fri, 22 Apr 2011 18:40:20 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1QDP1O-0002Yk-UR
	for grub-devel@gnu.org; Fri, 22 Apr 2011 18:40:19 -0400
Received: from mail-wy0-f169.google.com ([74.125.82.169]:47684)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1QDP1O-0002Yg-OA
	for grub-devel@gnu.org; Fri, 22 Apr 2011 18:40:18 -0400
Received: by wyf19 with SMTP id 19so816659wyf.0
	for <grub-devel@gnu.org>; Fri, 22 Apr 2011 15:40:17 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:message-id:date:from:user-agent:mime-version:to
	:subject:references:in-reply-to:x-enigmail-version:content-type;
	bh=j487JKKmeeEjwGtPGgi82mcIIEKnofDW2NtjxBIMrhc=;
	b=VlkdMUtw7wplK5FXvbbKDl41eQZJ92b0C/Id0AbUWf0OeYM9yr8cQwC44ccCxttOeX
	F74FOwo7ug8nZcdwpuhyL92bszYBQHp3vxkQCdgV5qRpfjyS32QGV6B9Nqgq1v8NLMkE
	GXgDlqEddaCwqMuxp7tKMy6VDsdw+vdSBZ10o=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	b=ZtrtZkAaSdN3kUYg+vTCLZBFcpIXGsZCtCUzdtHHR+sbw+buk9XbTA47uw8AKgoa2M
	U9Dnw0IQkW0ipnymGVvg34FlvfIFfqsTZB/hkHZOhicoCGRurNeZrrD3wjZdP+E4wcO7
	nNDXRzCvjtHOlJWk8wO57rlqh2/rxCb669Hb8=
Received: by 10.216.121.208 with SMTP id r58mr1072912weh.61.1303512017760;
	Fri, 22 Apr 2011 15:40:17 -0700 (PDT)
Received: from debian.x201.phnet (84-89.203-62.cust.bluewin.ch [62.203.89.84])
	by mx.google.com with ESMTPS id t5sm1585085wes.9.2011.04.22.15.40.16
	(version=TLSv1/SSLv3 cipher=OTHER);
	Fri, 22 Apr 2011 15:40:16 -0700 (PDT)
Message-ID: <4DB203CF.5010403@gmail.com>
Date: Sat, 23 Apr 2011 00:40:15 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux x86_64; en-US;
	rv:1.9.2.15) Gecko/20110402 Iceowl/1.0b2 Icedove/3.1.9
MIME-Version: 1.0
To: grub-devel@gnu.org
Subject: Re: Question: how to add new menu functionality
References: <1303466621.24395.8.camel@localhost.localdomain>	<20110422114056.GD9163@riva.ucam.org>
	<1303511126.24395.25.camel@localhost.localdomain>
In-Reply-To: <1303511126.24395.25.camel@localhost.localdomain>
X-Enigmail-Version: 1.1.2
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig21AE9E250806AC8B96389B31"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 74.125.82.169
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
X-List-Received-Date: Fri, 22 Apr 2011 22:40:20 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig21AE9E250806AC8B96389B31
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable


> 1. This relates to the use of the kvm for testing a grub2 iso. How do
> you scroll up and down in the view in the kvm window?
>
pager=3D1
> 2. How do you do unblocking I/O from stdin? There are ways to do it wit=
h
> the select system call but it seems that there are only grub functions
> that are substituted for system calls.
>
grub_checkkey
> 3. How do you call a  standard C library routine or system call to work=

> in grub? For example called read().
>
You don't. You're in an inter-OS space and the only functions you have
are the ones you have in your oxygen bottles.

--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enig21AE9E250806AC8B96389B31
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.11 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAk2yA88ACgkQNak7dOguQgkivQD/TkE4S/BMM7NXejLFWHqLZ48J
ur/iCmVWHY1mpfTNgSEA/2VJSoAMNLd1i9a73X/Cm3/Jih/i5Y09r67RYkSRzfGv
=CK56
-----END PGP SIGNATURE-----

--------------enig21AE9E250806AC8B96389B31--

