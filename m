Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1QM1iS-0000p9-1Z
	for mharc-grub-devel@gnu.org; Mon, 16 May 2011 13:36:24 -0400
Received: from eggs.gnu.org ([140.186.70.92]:43744)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1QM1iP-0000ku-On
	for grub-devel@gnu.org; Mon, 16 May 2011 13:36:22 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1QM1iO-0003Ha-Sl
	for grub-devel@gnu.org; Mon, 16 May 2011 13:36:21 -0400
Received: from mail-wy0-f169.google.com ([74.125.82.169]:42568)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>)
	id 1QM1iL-0003Fz-9A; Mon, 16 May 2011 13:36:17 -0400
Received: by wyf19 with SMTP id 19so4495195wyf.0
	for <multiple recipients>; Mon, 16 May 2011 10:36:16 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:message-id:date:from:user-agent:mime-version:to
	:subject:references:in-reply-to:x-enigmail-version:content-type;
	bh=nXNXxc902vbp/ARssMH2HCKc1IlVgeHLBc+MYXWGFdA=;
	b=DgR0QL0XXtczQCbcS9gCk/oHtI68S2omsG0uMcCZ46beuqzabv9Y5/eSKwjwuYpHD7
	ChKB3iq5vr8dqmbqXVr7WEPN9VH6o2eL2vAkr/sXwJJYaz6BGC9E9HlkU8JNEW2lz3fU
	J5samjMxjpH85m/E//hlppeE0bt53vZvsDhmI=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	b=mwmoUmh1VJV3E9FQ2gxPPhQsSW+Qd3PwO3YaIh2vXlJCKT4Br604Tc1CH4DgucToQf
	23UvaK3gt6tW7nBc4sr0DJQuLcnvPPHig/hZeGpp/C8IZsyQ/iaskzbEcK7u6R5J+f4P
	PaDSfNTtcX9EeTI/5C5FFClS/bgpjY+BVBIyM=
Received: by 10.227.167.132 with SMTP id q4mr1267959wby.87.1305567376026;
	Mon, 16 May 2011 10:36:16 -0700 (PDT)
Received: from debian.x201.phnet (gprs13.swisscom-mobile.ch [193.247.250.13])
	by mx.google.com with ESMTPS id
	bd8sm3282314wbb.31.2011.05.16.10.36.14
	(version=TLSv1/SSLv3 cipher=OTHER);
	Mon, 16 May 2011 10:36:15 -0700 (PDT)
Message-ID: <4DD1608A.20600@gmail.com>
Date: Mon, 16 May 2011 19:36:10 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux x86_64; en-US;
	rv:1.9.2.15) Gecko/20110402 Iceowl/1.0b2 Icedove/3.1.9
MIME-Version: 1.0
To: gnewsense-dev <gnewsense-dev@nongnu.org>, 
	rms / fsf sysadmin / fsf volunteers / lemote <lemote@gnu.org>,
	loongson-dev@googlegroups.com, 
	The development of GRUB 2 <grub-devel@gnu.org>,
	Danny Clark <djbclark@freedomincluded.com>
Subject: Re: Fuloong liberated
References: <4DD0EA8A.4080301@gmail.com>
In-Reply-To: <4DD0EA8A.4080301@gmail.com>
X-Enigmail-Version: 1.1.2
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig33C59A93A95A1A1F9AD67A26"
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
X-List-Received-Date: Mon, 16 May 2011 17:36:22 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig33C59A93A95A1A1F9AD67A26
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

> Be sure to have backup chip before
> flashing.
I really mean it. Failed flashing or failed image (since as of now there
is no release with fuloong support, so you have to use development
branch). Compatible chip is SST-39VF040. You can get them from Mouser
(USA) or Distrelec (Switzerland). I don't know about other countries.
Flashrom.org has instructions on how to do so called hot-swap flashing
which is the easiest way to create backup chip (also the way I used to
develop this piece of software in the first place).


--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enig33C59A93A95A1A1F9AD67A26
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.11 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAk3RYIoACgkQNak7dOguQgmmTQD8DiQpfobNbc145EzD1llF5IAb
P6XKNYUercXvAk0wJaIA/AmR8O57P8h0AUdh++6pFKYf+U7l8WyfJsmb5FmK1bg2
=MpaZ
-----END PGP SIGNATURE-----

--------------enig33C59A93A95A1A1F9AD67A26--

