Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1X0grS-0003CZ-7O
	for mharc-grub-devel@gnu.org; Fri, 27 Jun 2014 20:51:22 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:38149)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <sevenbitstech@gmail.com>) id 1X0grL-0003Bz-T2
	for grub-devel@gnu.org; Fri, 27 Jun 2014 20:51:21 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <sevenbitstech@gmail.com>) id 1X0grF-0006dS-Fo
	for grub-devel@gnu.org; Fri, 27 Jun 2014 20:51:15 -0400
Received: from mail-qg0-x22d.google.com ([2607:f8b0:400d:c04::22d]:45285)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <sevenbitstech@gmail.com>) id 1X0grF-0006dM-Am
	for grub-devel@gnu.org; Fri, 27 Jun 2014 20:51:09 -0400
Received: by mail-qg0-f45.google.com with SMTP id a108so112101qge.4
	for <grub-devel@gnu.org>; Fri, 27 Jun 2014 17:51:08 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=from:content-type:message-id:mime-version:subject:date:references
	:to:in-reply-to;
	bh=9QhNtXjaChyEWz2h4frBGAVVsUgTrw1HAYk0aynQzv4=;
	b=H5EGHEqaVRxb/wvSEW1H5TS9znDd+Z/um1HlxY9WefXw5mdnZyYqPr1uBssDeNJ0lo
	6cOyU8CFwjgKHONzL7Zf0xBqL5iLwST58LNVOJz7xj0Vii6PkyznF12WARH8X+Q2NmkL
	EoOz5NIkd+ivDxm5EyTozWB35ePuoi0uSIxEXFPBs6jH7Me+h3IaISgE4AFuqTctJ6M4
	3qcRbq0k9EU7iasfp8YJxQ/fQUhmIppBmH9APmiiLfEyGV8F4ckaSmS/65qt7iCWp61B
	gBo5pecl8LFnkRGqykkpnqT5v0OY8scmVQnXxV+ag8R7aBpRLcH1wafKmVJJQsfYbr0y
	tBCQ==
X-Received: by 10.140.40.163 with SMTP id x32mr36509850qgx.20.1403916668569;
	Fri, 27 Jun 2014 17:51:08 -0700 (PDT)
Received: from [10.0.0.7] (c-76-119-159-108.hsd1.nh.comcast.net.
	[76.119.159.108]) by mx.google.com with ESMTPSA id
	q12sm19028534qad.40.2014.06.27.17.51.07 for <grub-devel@gnu.org>
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Fri, 27 Jun 2014 17:51:07 -0700 (PDT)
From: SevenBits <sevenbitstech@gmail.com>
Content-Type: multipart/signed;
	boundary="Apple-Mail=_41D433F3-ED91-40FD-92E7-42D1D27870CB";
	protocol="application/pgp-signature"; micalg=pgp-sha512
Message-Id: <97B7F0D0-CD04-47EA-915A-8C8D03272CFD@gmail.com>
Mime-Version: 1.0 (Mac OS X Mail 7.3 \(1878.2\))
Subject: Re: GRUB 2 design document
Date: Fri, 27 Jun 2014 20:51:05 -0400
References: <CAL6_ogBF8tmbGzchH_vKw-Tpt2mO0jnKqu3NfgTz_dpBzJZ-9A@mail.gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
In-Reply-To: <CAL6_ogBF8tmbGzchH_vKw-Tpt2mO0jnKqu3NfgTz_dpBzJZ-9A@mail.gmail.com>
X-Mailer: Apple Mail (2.1878.2)
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:400d:c04::22d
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
X-List-Received-Date: Sat, 28 Jun 2014 00:51:21 -0000


--Apple-Mail=_41D433F3-ED91-40FD-92E7-42D1D27870CB
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain;
	charset=windows-1252

On Jun 27, 2014, at 6:36 PM, Wenwei Weng <weweng@gmail.com> wrote:

> hello, I'm new to GRUB 2. Since this is re-design totally from =
scratch, I wonder where can I find design/architecture document for me =
to understand the whole context. Thanks. Wenwei

I don=92t know if there is one, unfortunately. What do you want to know?

> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel


--Apple-Mail=_41D433F3-ED91-40FD-92E7-42D1D27870CB
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment;
	filename=signature.asc
Content-Type: application/pgp-signature;
	name=signature.asc
Content-Description: Message signed with OpenPGP using GPGMail

-----BEGIN PGP SIGNATURE-----
Version: GnuPG/MacGPG2 v2.0.20 (Darwin)
Comment: GPGTools - http://gpgtools.org

iQEcBAEBCgAGBQJTrhF6AAoJEFbRvtGxmFPE73YH/R2aCkqWnYN2tGYitim+XG3c
YWHAKX9fGYRWtC8xpQzmZ7fOTkNh9ZyC6+6NszqA8a1H2hRXHTKsqpm1s10WwP9t
x82+TCAKAWBDJ9g8qi9BP3BPCar0pvxTVCrHx227Zoa+DS6Z6ASOMtnGjLYMPU8s
IcBd/d3t8FhBtd4hfrFocvw//lDlSR/lXuKmnpycSvXqOnbbd/MZi4q6FhfLyrJg
eqx5yS9n/Ng4iYpQ7zD9ipE+EI1bOyvsOt29hYkGBDpdIXPC02ZK0SODDqx2TrJE
lN2dcMgaqCBC/RjPfFD/+uSj9qFaULbFcKErK5+OxbdlxqAGjESs3PisdQpW74Y=
=3oLo
-----END PGP SIGNATURE-----

--Apple-Mail=_41D433F3-ED91-40FD-92E7-42D1D27870CB--

