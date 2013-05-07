Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1UZnpD-0005u8-Cl
	for mharc-grub-devel@gnu.org; Tue, 07 May 2013 15:45:23 -0400
Received: from eggs.gnu.org ([208.118.235.92]:51493)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1UZnp9-0005oE-9I
	for grub-devel@gnu.org; Tue, 07 May 2013 15:45:20 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1UZnp7-0002NB-Tt
	for grub-devel@gnu.org; Tue, 07 May 2013 15:45:19 -0400
Received: from mail-ee0-f54.google.com ([74.125.83.54]:64362)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1UZnp7-0002N5-Gw
	for grub-devel@gnu.org; Tue, 07 May 2013 15:45:17 -0400
Received: by mail-ee0-f54.google.com with SMTP id e49so547557eek.13
	for <grub-devel@gnu.org>; Tue, 07 May 2013 12:45:16 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=x-received:message-id:date:from:user-agent:mime-version:to:subject
	:references:in-reply-to:x-enigmail-version:content-type;
	bh=H5vlebAHB53y6qIAE1w8kg8g0Nf5+nTt9i808Qa5aKQ=;
	b=TMivzdewSC7dtjapHQYiLzoQpU9tRDyD2n50YvR4MYPj4zdfNCXm38rFEc0moNKrgn
	uO+lnoeOX2U9od/GuKbQ3WLvCThc2d+P55Gi433oWCqV/DVjTAScxzXX5yABHe25vu4Y
	tcvhpwCWRecgn3ZHfHnKnSjaq1p1sJPgCYWgTT1QYQru6s/t9EF1IgmrrLBa+bPkB5+i
	UhAhMw0DE69f4fprgM9VAirMzpRydRIwjOh2JL6yjjPX8ZGJ+fF8D+hOK+PyhAaVX/Xc
	BK6B7sFeMu1MM03ASYxJe48eqJ0fV/qmZmgNR6WsD3Zncyhmb6/4c77OpbIBGTfRD+xR
	4JxA==
X-Received: by 10.14.108.1 with SMTP id p1mr8593993eeg.31.1367955916185;
	Tue, 07 May 2013 12:45:16 -0700 (PDT)
Received: from debian.x201.phnet (245-188.1-85.cust.bluewin.ch. [85.1.188.245])
	by mx.google.com with ESMTPSA id m4sm15352426eeu.15.2013.05.07.12.45.15
	for <grub-devel@gnu.org>
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Tue, 07 May 2013 12:45:15 -0700 (PDT)
Message-ID: <518959CA.2010608@gmail.com>
Date: Tue, 07 May 2013 21:45:14 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:10.0.12) Gecko/20130116 Icedove/10.0.12
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: Documentation for (Re: Obtaining the MAC address of the boot
	NIC for a PXE boot)
References: <1367240132.58582.YahooMailNeo@web120204.mail.ne1.yahoo.com>
	<20130501185934.3f2b9c28@opensuse.site>
	<518578B3.5040003@gmail.com> <51857B76.6080001@gmail.com>
	<20130505091708.13b0a8c8@opensuse.site>
	<5188D187.3040302@gmail.com>
	<20130507215020.5771cd87@opensuse.site>
In-Reply-To: <20130507215020.5771cd87@opensuse.site>
X-Enigmail-Version: 1.4.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enigA7BD506A9ED32D80BD0A0E20"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 74.125.83.54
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
X-List-Received-Date: Tue, 07 May 2013 19:45:21 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enigA7BD506A9ED32D80BD0A0E20
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable


> +@item net_default_interface
> +The name of interface that was used to load grub.  Read-only.
> +

It's read-write. Also its value doesn't influence anything other than
net_default_* variables. The real card is determined from routing table
and server.

>  @item net_default_server
> -The default server.  Read-write, although setting this is only useful
> +The default TFTP server.  Read-write, although setting this is only us=
eful
>  before opening a network device.

It's not restricted to tftp. You can do e.g. cat (http)/boot/grub/grub.cf=
g
Other than these 2 problems patch is ok to commit.


--------------enigA7BD506A9ED32D80BD0A0E20
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.12 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAlGJWcoACgkQNak7dOguQgk2HAD/Ub+Ta65+9a3IHkD2lYzwnKX+
eyTdNq1F2BsHxUY36bQBAL6tITIJ3UN6lWwPBvrRQ9DEgGkjwEc3muRpYEUyIma7
=VTTt
-----END PGP SIGNATURE-----

--------------enigA7BD506A9ED32D80BD0A0E20--

