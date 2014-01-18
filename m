Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1W4ZSG-0005v1-2f
	for mharc-grub-devel@gnu.org; Sat, 18 Jan 2014 12:13:08 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:52493)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1W4ZS5-0005fj-Vg
	for grub-devel@gnu.org; Sat, 18 Jan 2014 12:13:06 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1W4ZRx-0000c9-74
	for grub-devel@gnu.org; Sat, 18 Jan 2014 12:12:57 -0500
Received: from mail-ee0-x231.google.com ([2a00:1450:4013:c00::231]:44430)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1W4ZRx-0000bx-0U
	for grub-devel@gnu.org; Sat, 18 Jan 2014 12:12:49 -0500
Received: by mail-ee0-f49.google.com with SMTP id d17so2669033eek.8
	for <grub-devel@gnu.org>; Sat, 18 Jan 2014 09:12:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:content-type;
	bh=Sv1RsSINIc1wInWR5nOURXcwNG5oz5fA/aVDLyavWYY=;
	b=v7QwcrgRVTtKUbW8ROyWWrpY1aRhzswFr+96g4r7LC5BzFVVkUGD24o2Ztl2ewB3FA
	jZh30EJoKluXDSNIoFyMHgNtUHFcErsY3LQCHdj6cZ7r2JGYQOmbgRsEdTEa37HODS/U
	jD0E9IHZt32IKmhkSJ09y54Cn3Uva8VNcJYTSl/w3SWpLr0Srn23UITwz8OOjLhYcIWj
	Roh2SNrlNjEGzMjAzkLNOleN59vBTEpWLhFoKF9Km2VHmFftN7JJKBZBtzqoGXPungt9
	0U8XlGDDrNMIG3zUk9lxQEu7VuacQZ7Vj4TesfJ6DEZ4RdHuZgsOO3/7sWVHf980TimS
	6joQ==
X-Received: by 10.14.111.73 with SMTP id v49mr529181eeg.94.1390065168304;
	Sat, 18 Jan 2014 09:12:48 -0800 (PST)
Received: from [192.168.1.16] (85-188.196-178.cust.bluewin.ch.
	[178.196.188.85])
	by mx.google.com with ESMTPSA id w4sm36781584eef.20.2014.01.18.09.12.47
	for <grub-devel@gnu.org>
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Sat, 18 Jan 2014 09:12:47 -0800 (PST)
Message-ID: <52DAB60E.7030106@gmail.com>
Date: Sat, 18 Jan 2014 18:12:46 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:24.0) Gecko/20100101 Icedove/24.2.0
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: conflicting types for 'grub_list_push' on MinGW (include loop)
References: <20140113221705.4fa58f60@opensuse.site>	<20140113183341.GA16811@riva.ucam.org>	<20140113234455.0dfb7b9b@opensuse.site>	<52D4620F.5000805@gmail.com>
	<20140115221412.721dbd2e@opensuse.site>
In-Reply-To: <20140115221412.721dbd2e@opensuse.site>
X-Enigmail-Version: 1.6
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="Lw3fQGVqdNsTHaLdXVP38mnNvcDB3oLwC"
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4013:c00::231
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
X-List-Received-Date: Sat, 18 Jan 2014 17:13:06 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--Lw3fQGVqdNsTHaLdXVP38mnNvcDB3oLwC
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 15.01.2014 19:14, Andrey Borzenkov wrote:
> + *  Copyright (C) 2014  Free Software Foundation, Inc.
please preserve copyright years when copying code around (just copying
whole string and adding 2104 is fine)
Otherwise, go ahead.


--Lw3fQGVqdNsTHaLdXVP38mnNvcDB3oLwC
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1
Comment: Using GnuPG with Icedove - http://www.enigmail.net/

iF4EAREKAAYFAlLatg4ACgkQmBXlbbo5nOthfAEAgMSC8c5rSPle6S3yBIN0kmpv
TlkDihaGjRO7tgdo6McA/3vm6Mukf9IuNvCWZYQf1RYZu8SthHM6LMtrndP8fsaO
=0Gch
-----END PGP SIGNATURE-----

--Lw3fQGVqdNsTHaLdXVP38mnNvcDB3oLwC--

