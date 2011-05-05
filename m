Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1QI7by-000406-GP
	for mharc-grub-devel@gnu.org; Thu, 05 May 2011 19:05:34 -0400
Received: from eggs.gnu.org ([140.186.70.92]:39979)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1QI7bv-0003zx-Hx
	for grub-devel@gnu.org; Thu, 05 May 2011 19:05:32 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1QI7bu-0007LK-AJ
	for grub-devel@gnu.org; Thu, 05 May 2011 19:05:31 -0400
Received: from mail-wy0-f169.google.com ([74.125.82.169]:63587)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1QI7bu-0007LG-5d
	for grub-devel@gnu.org; Thu, 05 May 2011 19:05:30 -0400
Received: by wyf19 with SMTP id 19so2474584wyf.0
	for <grub-devel@gnu.org>; Thu, 05 May 2011 16:05:29 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:message-id:date:from:user-agent:mime-version:to
	:cc:subject:references:in-reply-to:x-enigmail-version:content-type;
	bh=SGN4oIJCQi9MS7o5rI3l4xduvQygfdsnXvNxw1diFac=;
	b=MrSxG4rCvUXQAilt/RsLCYukXZsQ01SagFrB5ARPvVYrbmLhjl9rRLducVKw4wqDn/
	qNtObXeOSntg1iw4tNfN4knlNhTsXJvRFHZiZ5Nu8EcRoLsOkbC4Mi+fe8hwdkgDAK+N
	VjpHm78gZEAMsPZoDkL7scW7mV0yxrl062Dv8=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:cc:subject
	:references:in-reply-to:x-enigmail-version:content-type;
	b=lZqAzafVK4SVLWpjgD6nqIjrY7+tEANUhpe4I24T2hb/tZOpFXD5gB9Pp0PTIFkM0r
	+/vs4iBjWiaD9zVH8w1wsWr1F4Atf37pC/CZy2c8JrEHFNMZUZlzadrVAUtpx0OO0v25
	Mk58Wo+ftEfG6jGocmaDqRxhmSadNkf5JTQGo=
Received: by 10.216.221.206 with SMTP id r56mr1888577wep.28.1304636728940;
	Thu, 05 May 2011 16:05:28 -0700 (PDT)
Received: from debian.x201.phnet (gprs21.swisscom-mobile.ch [193.247.250.21])
	by mx.google.com with ESMTPS id
	o23sm1644741wbc.10.2011.05.05.16.05.26
	(version=TLSv1/SSLv3 cipher=OTHER);
	Thu, 05 May 2011 16:05:27 -0700 (PDT)
Message-ID: <4DC32D2A.6020801@gmail.com>
Date: Fri, 06 May 2011 01:05:14 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux x86_64; en-US;
	rv:1.9.2.15) Gecko/20110402 Iceowl/1.0b2 Icedove/3.1.9
MIME-Version: 1.0
To: Feiran Zheng <famcool@gmail.com>
Subject: Re: [PATCH] MINIX file system version 3 support
References: <AANLkTik2U7FRO=+Wy9R9PFakOdeNG7Xftoor=gxXPGPe@mail.gmail.com>
	<4DA1F948.4020506@gmail.com>
	<BANLkTikUruaW6dJ2uAo94fwY-4UGdv4-+w@mail.gmail.com>
	<BANLkTi=1oCvkjNVP3=o24f0BK_3F=q5K9Q@mail.gmail.com>
In-Reply-To: <BANLkTi=1oCvkjNVP3=o24f0BK_3F=q5K9Q@mail.gmail.com>
X-Enigmail-Version: 1.1.2
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig6E6D2DF91C6199CF978FE444"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 74.125.82.169
Cc: The development of GNU GRUB <grub-devel@gnu.org>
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
X-List-Received-Date: Thu, 05 May 2011 23:05:32 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig6E6D2DF91C6199CF978FE444
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 06.05.2011 00:59, Feiran Zheng wrote:
> Hi Vladimir,
>
> What's the status of minix3 fs patch now, please? Anything else I can d=
o?
>
it's to be applied after 1.99 is released. Does grub compiles and works
well under minix?
>>> I've cleaned it up. Could you test it and point me as to where I can =
get
>>> an minix3 image for my own tests?
>


--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enig6E6D2DF91C6199CF978FE444
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.11 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAk3DLTUACgkQNak7dOguQgnKsAD/QBJf+nZ/pGMSj6yncQxrMqzk
tx70O7xe79KxwSWkFOcA/27Z2lfJdxijproPXq0I6Ox/Upkl74U9wawn98vA6n4W
=tk1T
-----END PGP SIGNATURE-----

--------------enig6E6D2DF91C6199CF978FE444--

