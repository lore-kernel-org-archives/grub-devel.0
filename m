Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1THcyV-0006EX-F4
	for mharc-grub-devel@gnu.org; Fri, 28 Sep 2012 11:59:35 -0400
Received: from eggs.gnu.org ([208.118.235.92]:59738)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1THcyK-00068a-R5
	for grub-devel@gnu.org; Fri, 28 Sep 2012 11:59:34 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1THcyF-0001Zj-3r
	for grub-devel@gnu.org; Fri, 28 Sep 2012 11:59:24 -0400
Received: from mail-we0-f169.google.com ([74.125.82.169]:49718)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1THcyE-0001Z4-Tz
	for grub-devel@gnu.org; Fri, 28 Sep 2012 11:59:19 -0400
Received: by weyu3 with SMTP id u3so1682665wey.0
	for <grub-devel@gnu.org>; Fri, 28 Sep 2012 08:59:18 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	bh=y8bOCjNKUiXeTu2RXgMuht/T4m9Vk32s3tSw1X+ObBs=;
	b=znQqeZ9OWWW/5Hd1bH02y4v9Hfwz+bvpneLt7dXdQIyS7xGJosiSQw1JBjLl3VwJbN
	m/xYGg3ebcnkevdWgzIyLVceiY3rcqYeT22cEQ9jJYeuoKsTABpgdOdbAKAyEbSKJyDy
	V9HgpjvTCGmQPFrmUG0GZqu5EIGyJo/Iagsl0EtJpnQmR0RnRqidXojSMH+o2BLjasKo
	ZUZIvhzI7LPTr5CHD2nwiczPLoOneOu3dO9xH8ch3C+g8IQCm/PPBDo58S2pOs/ES6tn
	uppQBJvkauVWQ7DG2pQjav953GEF4MI3wz5aVWzTBfXO/W/fWCfpU71aSLfUxjHquz1F
	n6Rg==
Received: by 10.216.71.135 with SMTP id r7mr3566758wed.41.1348847957929;
	Fri, 28 Sep 2012 08:59:17 -0700 (PDT)
Received: from debian.x201.phnet (27-232.197-178.cust.bluewin.ch.
	[178.197.232.27])
	by mx.google.com with ESMTPS id fb20sm20877wid.1.2012.09.28.08.59.15
	(version=TLSv1/SSLv3 cipher=OTHER);
	Fri, 28 Sep 2012 08:59:16 -0700 (PDT)
Message-ID: <5065C944.7000607@gmail.com>
Date: Fri, 28 Sep 2012 17:59:00 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:10.0.7) Gecko/20120922 Icedove/10.0.7
MIME-Version: 1.0
To: grub-devel@gnu.org
Subject: Re: CPU MSR register "tweak" module?
References: <506597CE.9030703@kernelconcepts.de>
In-Reply-To: <506597CE.9030703@kernelconcepts.de>
X-Enigmail-Version: 1.4.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enigB7F260FA10A6883DA53C071A"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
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
X-List-Received-Date: Fri, 28 Sep 2012 15:59:34 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enigB7F260FA10A6883DA53C071A
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable


> I did search through the docs and also had a brief look at the Grub
> source but could not find something like that.


This isn't done as of now. But it's easy to code. I'd recommend plunging
forward and coding it.

--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko


--------------enigB7F260FA10A6883DA53C071A
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.12 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAlBlyU0ACgkQNak7dOguQgl6TQD/XEvUGsFS0uaqRXUsMrkToTbT
IeI6An1utJL5JZH99WkA/20BqfPhzBNdNZO+U0lsRZQsyjNeiqkeykZwbavkpmKV
=D77A
-----END PGP SIGNATURE-----

--------------enigB7F260FA10A6883DA53C071A--

