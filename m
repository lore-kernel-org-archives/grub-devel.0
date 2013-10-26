Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Va6iO-0006QS-N0
	for mharc-grub-devel@gnu.org; Sat, 26 Oct 2013 12:27:52 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:50341)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Va6iI-0006Oz-78
	for grub-devel@gnu.org; Sat, 26 Oct 2013 12:27:51 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Va6iC-0005Da-Sa
	for grub-devel@gnu.org; Sat, 26 Oct 2013 12:27:46 -0400
Received: from mail-ea0-x232.google.com ([2a00:1450:4013:c01::232]:39659)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Va6iC-0005DS-Lm
	for grub-devel@gnu.org; Sat, 26 Oct 2013 12:27:40 -0400
Received: by mail-ea0-f178.google.com with SMTP id a15so1308770eae.23
	for <grub-devel@gnu.org>; Sat, 26 Oct 2013 09:27:39 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:cc:subject
	:references:in-reply-to:content-type;
	bh=ikG1Pi6bhoiOPvtuL4QBChuQal2hwh4THvZAOFefj44=;
	b=EyQY8P8aj3fuUpaLi8d/+6GfNvOWhQZIDsY2u0d/otOuOZzvwtmZ+SVwIdcXwb492+
	g9OpY+v/+xa0rfkAkcMaFW29WE9hgcJ3IIQ4iMndxjdV+fTht/5xP3Uv5gmcoDR1ui6d
	wmtxAR89IUyreiouROMDYGvqCzkRlN2Fc6b/YW/bK6b7VEAXaClig4f6U1HwTkMmqg+e
	b1xwvLOeBP51uUhyQgAIioRXRqA5w4jJW/TbeTpFQ0xdi4rWAbZaSWcDDUR/z6lfxIBp
	ebb3Hi4S8+MetaxmeawCq0Nt9/BpFkDUd4upj0GlDeZ28nH/hxZkvU8tpkIJqzfUSJ0h
	ejVg==
X-Received: by 10.15.53.132 with SMTP id r4mr13587893eew.5.1382804859234;
	Sat, 26 Oct 2013 09:27:39 -0700 (PDT)
Received: from [192.168.42.74] (121-236.197-178.cust.bluewin.ch.
	[178.197.236.121])
	by mx.google.com with ESMTPSA id k7sm32759531eeg.13.2013.10.26.09.27.35
	for <multiple recipients>
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Sat, 26 Oct 2013 09:27:38 -0700 (PDT)
Message-ID: <526BED74.6050502@gmail.com>
Date: Sat, 26 Oct 2013 18:27:32 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:17.0) Gecko/20131005 Icedove/17.0.9
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: BUGS: btrfs multi-device support fixes
References: <526BE17E.1060802@czarc.net>
In-Reply-To: <526BE17E.1060802@czarc.net>
X-Enigmail-Version: 1.5.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="----enig2FVXFOBCPMFXJVLVDFPCH"
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4013:c01::232
Cc: Chris Murphy <bugzilla@colorremedies.com>,
	Gene Czarcinski <gczarcinski@gmail.com>, Gene Czarcinski <gene@czarc.net>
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
X-List-Received-Date: Sat, 26 Oct 2013 16:27:51 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
------enig2FVXFOBCPMFXJVLVDFPCH
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Rejected, similar patches is in trunk since some time.
On 26.10.2013 17:36, Gene Czarcinski wrote:
> There are two patches needed in grub2 to support multi-device btrfs
> volumes.
>=20
> This first patch (previously submitted) involves the parameters passed
> to grub2-probe.  If not correctly passed, grub2-probe issues an error
> message.  The related problem report is:
>   https://bugzilla.redhat.com/show_bug.cgi?id=3D890955
>=20
> The second problem involves having a multi-device btrfs volume with
> /boot being on the btrfs volume either as part of the root subvolume or=

> as a separate subvolume.  The result is an error messare at boot time:
>     error: no such device: root.
>     hit any key to continue
>=20
> The solution is to modify grub-probe.c so that " " is issued rather tha=
n
> "\n" for a hint.   The related problem report is:
>   https://bugzilla.redhat.com/show_bug.cgi?id=3D1023161
>=20
> To minimize problems, the two patches have been attached rather than
> provided inline.
>=20
> Peter, I cc'ed you so you would be aware of these bug reports.  It woul=
d
> be nice if this was applied to both Fedora 20 and 19.
>=20
> Gene
>=20
>=20
>=20
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>=20



------enig2FVXFOBCPMFXJVLVDFPCH
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.15 (GNU/Linux)
Comment: Using GnuPG with Icedove - http://www.enigmail.net/

iF4EAREKAAYFAlJr7XQACgkQNak7dOguQglC1AEAjwqLFAAIdXm3E0XqWBserczZ
FRYN1Ml2+bspJvxHkWcA/jwxjxf8lQKpxuJPlvrJxgTpCmC+1o5U6PRfnuI9+tSF
=rTE8
-----END PGP SIGNATURE-----

------enig2FVXFOBCPMFXJVLVDFPCH--

