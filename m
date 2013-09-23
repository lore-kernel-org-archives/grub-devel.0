Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VO8oR-0008PY-Tk
	for mharc-grub-devel@gnu.org; Mon, 23 Sep 2013 12:16:39 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:41844)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VO8oH-0008N9-NK
	for grub-devel@gnu.org; Mon, 23 Sep 2013 12:16:38 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VO8o9-0004uf-9r
	for grub-devel@gnu.org; Mon, 23 Sep 2013 12:16:29 -0400
Received: from mail-ea0-x22a.google.com ([2a00:1450:4013:c01::22a]:46951)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VO8o8-0004uJ-Sn
	for grub-devel@gnu.org; Mon, 23 Sep 2013 12:16:21 -0400
Received: by mail-ea0-f170.google.com with SMTP id h14so1863421eak.29
	for <grub-devel@gnu.org>; Mon, 23 Sep 2013 09:16:20 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:cc:subject
	:references:in-reply-to:content-type;
	bh=YGjnouN5CEDnZVMIJEOvxqNCuWPo494nLEOPYq7/5ls=;
	b=j+CCMphRGyJ8Fdy4vrPe24e9nlJfZDYwi2L3yxWgZe+hmjVZYEW7UhlO2C3p8Fm/03
	ivyMvskWP/AA2Pw8SYi4PoQduKmFX1haFN9/xxIew0MdcEFBL8ZA6O6DYZLakk7zbTd4
	5HLzJMG3+kNtadU8hHrL2uoSTyXRrE8oT/wdGe9Xp0M3DaTPt2rJEWJ7C2mPAyBS01a/
	YfO1nsa4A0hv/KArumMNLQE5YcyKy0JeZW6ezFEmFtD/7VuWgzXVppVSiLaBOmouRtSe
	rq4t1ZUfKCUfmqr31QCct6Ivw9YmpR2IWwEHQzcaOjhaKYd7JSz10LQfWsWcq9CQb+zK
	DMdQ==
X-Received: by 10.14.225.199 with SMTP id z47mr38678883eep.24.1379952979964;
	Mon, 23 Sep 2013 09:16:19 -0700 (PDT)
Received: from [192.168.42.121] (246-236.197-178.cust.bluewin.ch.
	[178.197.236.246])
	by mx.google.com with ESMTPSA id h45sm34731461eeg.5.1969.12.31.16.00.00
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Mon, 23 Sep 2013 09:16:18 -0700 (PDT)
Message-ID: <5240694F.7080300@gmail.com>
Date: Mon, 23 Sep 2013 18:16:15 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:17.0) Gecko/20130821 Icedove/17.0.8
MIME-Version: 1.0
To: Ilya Bakulin <Ilya_Bakulin@genua.de>
Subject: Re: GRUB2 on OpenBSD 5.3-amd64: linking problem
References: <201308091537.37473.Ilya_Bakulin@genua.de>
	<5220D779.9040106@cpan.org> <52399352.2020705@gmail.com>
	<201309231759.57631.Ilya_Bakulin@genua.de>
In-Reply-To: <201309231759.57631.Ilya_Bakulin@genua.de>
X-Enigmail-Version: 1.5.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="----enig2PPGKLXMDGGLBJPDAJLJX"
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4013:c01::22a
Cc: grub-devel@gnu.org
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
X-List-Received-Date: Mon, 23 Sep 2013 16:16:38 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
------enig2PPGKLXMDGGLBJPDAJLJX
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 23.09.2013 17:59, Ilya Bakulin wrote:
> Hi Vladimir,
> So I'm preparing a OpenBSD port of GRUB2. I have chosen a revision 5152=

> for the initial version of the port.
I already did couple revisions ago. After that I made further
simplifications to multi-OS mess and it's possible that there is minor
brokenness
The issue I didn't solve yet is OpenBSD using double/float in the
headers (but you can comment out those 2 lines in Makefile.common).
Other than that it should work.
Checking out r5152 and porting it would be you duplicating my work,
please don't.
Rather help us testing, look into a way to avoid double/float for sure
on OpenBSD and identify which other features are needed/helpful for
OpenBSD (RAID? LFS?)



------enig2PPGKLXMDGGLBJPDAJLJX
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.14 (GNU/Linux)
Comment: Using GnuPG with Icedove - http://www.enigmail.net/

iF4EAREKAAYFAlJAaVAACgkQNak7dOguQglAFQEAvfg2Py0Js0N6C7yLLDA34T7d
WYea05nTcXe/1JChEmMA/2BnL+BbPgNLuVU1qmqABzP3Uv5gwzScp6ARtu7szxQ2
=gXTQ
-----END PGP SIGNATURE-----

------enig2PPGKLXMDGGLBJPDAJLJX--

