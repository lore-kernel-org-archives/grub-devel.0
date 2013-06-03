Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1UjMzt-0002us-7u
	for mharc-grub-devel@gnu.org; Mon, 03 Jun 2013 01:07:57 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:34057)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1UjMzm-0002te-1h
	for grub-devel@gnu.org; Mon, 03 Jun 2013 01:07:55 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1UjMzg-0007mh-Dq
	for grub-devel@gnu.org; Mon, 03 Jun 2013 01:07:49 -0400
Received: from mail-lb0-f171.google.com ([209.85.217.171]:35791)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1UjMib-0002au-Cg
	for grub-devel@gnu.org; Mon, 03 Jun 2013 00:50:05 -0400
Received: by mail-lb0-f171.google.com with SMTP id v5so579243lbc.30
	for <grub-devel@gnu.org>; Sun, 02 Jun 2013 21:50:04 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=date:from:to:subject:message-id:in-reply-to:references:x-mailer
	:mime-version:content-type;
	bh=DBQMxigdpjj+LDUdg/BK2wxamaSgPre/7vjwxLxwmDg=;
	b=QBFbdl301V/4byj4z/xsQP3W78dPstKn2aJgavLk/wLLmWRgFYy9tGREia3fI3BsDQ
	82IX7eHEUf/ffZ3jskyQrwrDqeDDgbUJyjtno561Fy4e8QaVXjbwN0KpoFixJX3r5M6Q
	T4hTOSER43V88nSrlyOvduggsIVF50F8CJ6bc2OPgXPeLpfdlYotiA0WW0We4/kA3vSR
	8aVpasV3SXzaW6bS6tAgXjLynwIMAwUlg5AAByplWVC231YTpTbjSx/xdimGpBvMw5TI
	c0HIs0seXZvzsaFZ5XNXJkAYgTh8DjO5krfzNbbROL5CWF2SIPoigNWmZerizbsHXbHN
	iD+Q==
X-Received: by 10.152.2.233 with SMTP id 9mr10136285lax.34.1370234565626;
	Sun, 02 Jun 2013 21:42:45 -0700 (PDT)
Received: from opensuse.site (ppp79-139-160-84.pppoe.spdop.ru. [79.139.160.84])
	by mx.google.com with ESMTPSA id x3sm23646336lag.6.2013.06.02.21.42.44
	for <grub-devel@gnu.org> (version=SSLv3 cipher=RC4-SHA bits=128/128);
	Sun, 02 Jun 2013 21:42:45 -0700 (PDT)
Date: Mon, 3 Jun 2013 08:42:41 +0400
From: Andrey Borzenkov <arvidjaar@gmail.com>
To: grub-devel@gnu.org
Subject: Re: [RFC] Dedicated LVM volume as alternative to embedding
Message-ID: <20130603084241.495befc5@opensuse.site>
In-Reply-To: <51ABF0BF.6050508@gmail.com>
References: <CAFzhf4pWu1Pbz7hYT7vXcCKZemjC8p-rMFgkiBRygm8VSQ0G1A@mail.gmail.com>
	<51ABF0BF.6050508@gmail.com>
X-Mailer: Claws Mail 3.9.0 (GTK+ 2.24.18; x86_64-suse-linux-gnu)
Mime-Version: 1.0
Content-Type: multipart/signed; micalg=PGP-SHA1;
	boundary="Sig_/RVthqs_FNdv89oaGoogbdBb";
	protocol="application/pgp-signature"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 209.85.217.171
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
X-List-Received-Date: Mon, 03 Jun 2013 05:07:55 -0000

--Sig_/RVthqs_FNdv89oaGoogbdBb
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

=D0=92 Mon, 03 Jun 2013 03:26:23 +0200
Vladimir '=CF=86-coder/phcoder' Serbinenko <phcoder@gmail.com> =D0=BF=D0=B8=
=D1=88=D0=B5=D1=82:

> This solution wouldn't play well with LVM layers. A better solution is
> being jointly developped with lvm guys.

Do you have pointers to this discussion?

--Sig_/RVthqs_FNdv89oaGoogbdBb
Content-Type: application/pgp-signature; name=signature.asc
Content-Disposition: attachment; filename=signature.asc

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v2.0.19 (GNU/Linux)

iEYEARECAAYFAlGsHsQACgkQR6LMutpd94z/+wCggBLEIT0K8ICjW3GyoCBBTukE
lMwAn0TujGb2ItjTKVRqkNlSv9xXu/xU
=9I86
-----END PGP SIGNATURE-----

--Sig_/RVthqs_FNdv89oaGoogbdBb--

