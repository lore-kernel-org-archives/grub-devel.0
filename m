Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VaTfV-0001rI-SR
	for mharc-grub-devel@gnu.org; Sun, 27 Oct 2013 12:58:25 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:39551)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VaTfL-0001qP-3G
	for grub-devel@gnu.org; Sun, 27 Oct 2013 12:58:23 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VaTfC-0007oC-Lq
	for grub-devel@gnu.org; Sun, 27 Oct 2013 12:58:15 -0400
Received: from mail-ea0-x22a.google.com ([2a00:1450:4013:c01::22a]:55136)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VaTfC-0007o8-Ek
	for grub-devel@gnu.org; Sun, 27 Oct 2013 12:58:06 -0400
Received: by mail-ea0-f170.google.com with SMTP id q10so1374754eaj.15
	for <grub-devel@gnu.org>; Sun, 27 Oct 2013 09:58:05 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:content-type;
	bh=91+ojG5qz87VIAo+u82VXXtErL8eumMaUSRuLn7Woi4=;
	b=IjBOQy3jkmt0tednK+hIRrHL9XVVw7OIXVU2LblI892rNpxxMB5cIfwngGcEk28Oc0
	4GR9oIK9ykdOxIzssOKQNm7jm2oyAr87iDln83b39+SikNdx3UUcfWi5MOctqETlkP98
	NVdM+3Zd7BCZSzwru0E/nqZhUHXhWXmGQVxZiIq1fszq9k06cc/0W6Rsg7Ib4o+5dEb0
	6L0IJhYcH5yL3BMM8g1ijqnJG3iNPyfxaAV9MFnBHr9e0mSPt5fwVw0uUbkwzBnOSNSI
	FuldZojG4OudFP+eh3+YVdP09hnX8K3qWwCEFL3dLyQkeykfQEHbX3P6mZ8xtFwbZZdq
	4erQ==
X-Received: by 10.15.94.78 with SMTP id ba54mr516721eeb.117.1382893085559;
	Sun, 27 Oct 2013 09:58:05 -0700 (PDT)
Received: from [192.168.1.16] (31-249.1-85.cust.bluewin.ch. [85.1.249.31])
	by mx.google.com with ESMTPSA id j7sm46169935eeo.15.2013.10.27.09.58.04
	for <grub-devel@gnu.org>
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Sun, 27 Oct 2013 09:58:05 -0700 (PDT)
Message-ID: <526D461C.4090406@gmail.com>
Date: Sun, 27 Oct 2013 17:58:04 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:17.0) Gecko/20131005 Icedove/17.0.9
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH] update grub web page with reference to GIT instead of bzr.
References: <526BE17E.1060802@czarc.net> <526BED74.6050502@gmail.com>
	<526C2313.9000703@gmail.com>
	<20131027105404.7bdc8507@opensuse.site>
	<526D2791.9050308@gmail.com>
	<20131027192428.5fe0ef59@opensuse.site>
	<20131027194646.0b4c8428@opensuse.site> <526D3901.10005@gmail.com>
	<20131027201113.2d33a4ff@opensuse.site>
	<526D3DFF.7080608@gmail.com>
In-Reply-To: <526D3DFF.7080608@gmail.com>
X-Enigmail-Version: 1.5.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="----enig2XGBJSKGELQLHGTJADEKF"
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4013:c01::22a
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
X-List-Received-Date: Sun, 27 Oct 2013 16:58:23 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
------enig2XGBJSKGELQLHGTJADEKF
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 27.10.2013 17:23, Bruce Dubbs wrote:
>=20
>>> If you do have commit privs, please do not update the html directly.
>>>
>>
>> I do not know until I try :) Feel free to commit.
>=20
> I'll do that, but would like confirmation.  Vladimir, does this look OK=

> to you?
Yes, it does. Thanks for taking care of this.


------enig2XGBJSKGELQLHGTJADEKF
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.15 (GNU/Linux)
Comment: Using GnuPG with Icedove - http://www.enigmail.net/

iF4EAREKAAYFAlJtRhwACgkQNak7dOguQgllDQD/WuCWsV576UNVJH+XyUsYGuqL
byFQrGXVODbwi/wx5roA/3ThsOBfebbDpZEy+ri5Vwk9VpVPi6KIilcwARHdRG75
=TyJ0
-----END PGP SIGNATURE-----

------enig2XGBJSKGELQLHGTJADEKF--

