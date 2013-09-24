Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VOVDR-0006gV-HO
	for mharc-grub-devel@gnu.org; Tue, 24 Sep 2013 12:11:57 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:60641)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VOVDC-0006fQ-Di
	for grub-devel@gnu.org; Tue, 24 Sep 2013 12:11:55 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VOVD3-0003gT-Va
	for grub-devel@gnu.org; Tue, 24 Sep 2013 12:11:42 -0400
Received: from mail-ea0-x233.google.com ([2a00:1450:4013:c01::233]:40203)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VOVD3-0003gK-OZ
	for grub-devel@gnu.org; Tue, 24 Sep 2013 12:11:33 -0400
Received: by mail-ea0-f179.google.com with SMTP id b10so2557842eae.24
	for <grub-devel@gnu.org>; Tue, 24 Sep 2013 09:11:32 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:content-type;
	bh=nsHJjx0zcK7CvXf/g7z25X8DneqnUarvyyanPZGrblY=;
	b=lVfwLn0YTscSRiVCyDmJudX+AnfhhtaQwkCkrnbP+ZsrsfJjY0/igMoVpKCNlEfAD/
	wyCaG6VmS5hACRxXRXY7suSFgon3Sk6lOtYF/86CFgOeAesiJvYK7MjRS8OJR0E7/BLv
	ejnGgXa0EKFbXLQIjyK2sd3mcrQ9axG8HH6SkRc68Qr7jmKGN0pEE4zeH+B/AcnB+/nD
	iLt+cYGOkQlOanwzrygXfYdOqf2G7vpO4KSLecWmyqv4gWkmTHrNV8u4ZJkFh78gc7UB
	i3YHYHQxUVmvsBSCAdiA4X9V8O+wB3acgLOnHRkYhCfD4pDvjGa/He/KMIIozD5N0z8I
	lv0A==
X-Received: by 10.15.102.71 with SMTP id bq47mr4445032eeb.66.1380039092855;
	Tue, 24 Sep 2013 09:11:32 -0700 (PDT)
Received: from [192.168.1.113] (31-249.1-85.cust.bluewin.ch. [85.1.249.31])
	by mx.google.com with ESMTPSA id
	bn13sm54803508eeb.11.1969.12.31.16.00.00
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Tue, 24 Sep 2013 09:11:32 -0700 (PDT)
Message-ID: <5241B9B3.3000402@gmail.com>
Date: Tue, 24 Sep 2013 18:11:31 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:17.0) Gecko/20130821 Icedove/17.0.8
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: grub2 boot root-on-zfs errors
References: <CAPSTsksxvxjfjRNAKRzuEeb534OxyVE77XjEN1pVAh7Q1Ej4gg@mail.gmail.com>
	<CAPSTskujZ10jENh-mDbKLoEQQXHSk7=z498u1_uiOE87aWWuUA@mail.gmail.com>
In-Reply-To: <CAPSTskujZ10jENh-mDbKLoEQQXHSk7=z498u1_uiOE87aWWuUA@mail.gmail.com>
X-Enigmail-Version: 1.5.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="----enig2IEPMHQHVFISACLFVMMCV"
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4013:c01::233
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
X-List-Received-Date: Tue, 24 Sep 2013 16:11:56 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
------enig2IEPMHQHVFISACLFVMMCV
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 24.09.2013 17:49, Beeblebrox wrote:
> Neither of the above entries work.
Neither of them is correct. Please reread what Andrey said. poolname is
not part of the path.
Also grub 2.00 is not enough for version 5000. You need current trunk


------enig2IEPMHQHVFISACLFVMMCV
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.14 (GNU/Linux)
Comment: Using GnuPG with Icedove - http://www.enigmail.net/

iF4EAREKAAYFAlJBubMACgkQNak7dOguQgmqtgD/RhXKDzyPvFk+Nn2mb4l4cRTJ
W2+ZPcDaXLan10c1lgwA/2Sykg8n9yUbY8wgvx/uFR0DcEpEDFsnoUqU58eTqBDI
=yn0q
-----END PGP SIGNATURE-----

------enig2IEPMHQHVFISACLFVMMCV--

