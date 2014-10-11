Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1XcsLe-0007fU-Pg
	for mharc-grub-devel@gnu.org; Sat, 11 Oct 2014 04:48:22 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:47775)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1XcsLY-0007e3-Me
	for grub-devel@gnu.org; Sat, 11 Oct 2014 04:48:21 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1XcsLS-00046o-5t
	for grub-devel@gnu.org; Sat, 11 Oct 2014 04:48:16 -0400
Received: from mail-wi0-x230.google.com ([2a00:1450:400c:c05::230]:35722)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1XcsLR-00046g-Uk
	for grub-devel@gnu.org; Sat, 11 Oct 2014 04:48:10 -0400
Received: by mail-wi0-f176.google.com with SMTP id hi2so3887699wib.15
	for <grub-devel@gnu.org>; Sat, 11 Oct 2014 01:48:09 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:content-type;
	bh=eSyZxver+efPj0hWF74YdT972o22Yg4g7O+LS5si8Xw=;
	b=GZgq/lb6rGmY5TOcJaVsh/NiyWnAF++8j+7B8nAOz/2dllNoRhlVou9Xh2SQG9ktH3
	jCTnoYfKowjfgpZMfBCToPUIC4ZUcZ5rGW2i7jXmmiy/9JScrnoihS0msRuth+p1XeLd
	Am4ENJtOckOmGcncp+7HK/QK8OaefyttY6CQsCDXQR1ateYv66wSrwDrvaz24VZtZxwO
	7WLAHLzqmE28kGLM2H1MUJjbDy3R2Zu7VYnqqAqbt9dPOQLkb+vaLDaRnKGgmeI0BUQy
	N6s+4gw4pFjKiN6QgTnHzlWTludaImcDHt3AmylvZ8NhY1Ymfo8oedWBA9atvhjQ+/cP
	zYpQ==
X-Received: by 10.180.99.163 with SMTP id er3mr9137817wib.23.1413017289060;
	Sat, 11 Oct 2014 01:48:09 -0700 (PDT)
Received: from [192.168.42.73] (212-226.197-178.cust.bluewin.ch.
	[178.197.226.212])
	by mx.google.com with ESMTPSA id ky3sm9442434wjb.39.2014.10.11.01.48.07
	for <grub-devel@gnu.org>
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Sat, 11 Oct 2014 01:48:08 -0700 (PDT)
Message-ID: <5438EEB0.70308@gmail.com>
Date: Sat, 11 Oct 2014 10:47:44 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:31.0) Gecko/20100101 Icedove/31.0
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: How can I submit patch for bug #42944 ?
References: <1695065850.111988.1412959479763.JavaMail.yahoo@jws100192.mail.ne1.yahoo.com>	<20141010212345.GA23552@riva.ucam.org>
	<CAN9vWDJoZZmz-Wq_zD178rb4P4n9FWaGyTBGOsfGLWhZXOPPYA@mail.gmail.com>
In-Reply-To: <CAN9vWDJoZZmz-Wq_zD178rb4P4n9FWaGyTBGOsfGLWhZXOPPYA@mail.gmail.com>
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="xb8pnSWqnqHpjwcXKDHJRPnIluhJDXk8K"
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c05::230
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
X-List-Received-Date: Sat, 11 Oct 2014 08:48:21 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--xb8pnSWqnqHpjwcXKDHJRPnIluhJDXk8K
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

On 11.10.2014 09:41, Michael Zimmermann wrote:
> @Colin I dunno if it's worth it for GRUB but did u ever think about a
> gerrit instance?
> It simplifies review a lot.
>=20
It doesn't. It only simplifies approval. I'd be opposed to gerrit unless
there is a way to forbid non-admins to edit other people patches.
> On Fri, Oct 10, 2014 at 11:23 PM, Colin Watson <cjwatson@ubuntu.com
> <mailto:cjwatson@ubuntu.com>> wrote:
>=20
>     On Fri, Oct 10, 2014 at 04:44:39PM +0000, Rigoberto Corujo wrote:
>     > I attached a patch to bug #42944 and would like to know how I wou=
ld go about getting it committed to the source tree?
>     > https://savannah.gnu.org/bugs/?42944
>=20
>     I'd suggest attaching the patch to a mail here (not encased in a zi=
p
>     file).  It's usually easier to get public review that way.
>=20
>     --
>     Colin Watson                                    =20
>      [cjwatson@ubuntu.com <mailto:cjwatson@ubuntu.com>]
>=20
>     _______________________________________________
>     Grub-devel mailing list
>     Grub-devel@gnu.org <mailto:Grub-devel@gnu.org>
>     https://lists.gnu.org/mailman/listinfo/grub-devel
>=20
>=20
>=20
>=20
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>=20



--xb8pnSWqnqHpjwcXKDHJRPnIluhJDXk8K
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1

iF4EAREKAAYFAlQ47rAACgkQmBXlbbo5nOsCyAEAo++uFksooAY15qrXJ7okkh8n
S8gijhiFcC/N05YxZxQA/06QJtBInqLzfhJAH4VRKbx+lWG7CqPPPuFdn3xGvueT
=09sy
-----END PGP SIGNATURE-----

--xb8pnSWqnqHpjwcXKDHJRPnIluhJDXk8K--

