Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1QBqNw-000725-5R
	for mharc-grub-devel@gnu.org; Mon, 18 Apr 2011 11:29:08 -0400
Received: from eggs.gnu.org ([140.186.70.92]:43465)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1QBqNt-0006xB-Ci
	for grub-devel@gnu.org; Mon, 18 Apr 2011 11:29:06 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1QBqNs-0005Eo-Au
	for grub-devel@gnu.org; Mon, 18 Apr 2011 11:29:05 -0400
Received: from mail-wy0-f169.google.com ([74.125.82.169]:36901)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1QBqNr-0005Ei-VE
	for grub-devel@gnu.org; Mon, 18 Apr 2011 11:29:04 -0400
Received: by wyf19 with SMTP id 19so4915593wyf.0
	for <grub-devel@gnu.org>; Mon, 18 Apr 2011 08:29:02 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:message-id:date:from:user-agent:mime-version:to
	:subject:references:in-reply-to:x-enigmail-version:content-type;
	bh=CRevVGu9ZLAsRfuND7Jm3IgaI26ikq8y18bzM6CyYNg=;
	b=dz0D2EukszUgy0gLZHZOECTDxgAGlV0VFv0cx8JDT8VqhskeDrQiDE3mD+ltSCLQrl
	xP7uvrrJCFvqKq1O7tvh+NVpF9yWbLmFR+dXrtHUPsA+AQNx/foS90BDwQmne7U9y2lo
	27bFeGJPn6wYqHscx8n77LOqkezb5b3S5TXrY=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	b=IkJ8f8OcMiobzXo16q/EioYaf7KFanX6DvqY8Q+IiWF2dhOxGJxnSz/4iIDQXOgmzd
	6YPNZGcEzgBIT4JouAaiSDMv1ykliId+NCyGejNiAflQH2iQ3L8WTSslAFDM85w3ABif
	wNKqvEuRsykCFFmyABjue9H3LIoC+kEcgOk8I=
Received: by 10.227.210.136 with SMTP id gk8mr5385233wbb.79.1303140542500;
	Mon, 18 Apr 2011 08:29:02 -0700 (PDT)
Received: from debian.x201.phnet (gprs31.swisscom-mobile.ch [193.247.250.31])
	by mx.google.com with ESMTPS id
	e13sm3334433wbi.40.2011.04.18.08.29.00
	(version=TLSv1/SSLv3 cipher=OTHER);
	Mon, 18 Apr 2011 08:29:01 -0700 (PDT)
Message-ID: <4DAC58B9.6090609@gmail.com>
Date: Mon, 18 Apr 2011 17:28:57 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux x86_64; en-US;
	rv:1.9.2.15) Gecko/20110402 Iceowl/1.0b2 Icedove/3.1.9
MIME-Version: 1.0
To: grub-devel@gnu.org
Subject: Re: How can write the menu grub on the right in arabic language?
References: <BANLkTimrTgPAK0dkH-i77Kytf0ph+M=X_A@mail.gmail.com>
In-Reply-To: <BANLkTimrTgPAK0dkH-i77Kytf0ph+M=X_A@mail.gmail.com>
X-Enigmail-Version: 1.1.2
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig0EDA5F6420A90523B5E5E629"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 74.125.82.169
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 18 Apr 2011 15:29:06 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig0EDA5F6420A90523B5E5E629
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 18.04.2011 12:16, Elham Rastgoo wrote:
> >  When I write the menu grub in arabic language and move title to  the=

> > right
> >    in grub.cfg , it just stays on  the left :(
> >    Whereas I can move english title to the left or right !!!
> >    why??
Easy: you put the spaces before, so they are rendered to the *right* of
the text, not to the left.
as for the theme, I'll retest it. Have you tried with apebox theme?

--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enig0EDA5F6420A90523B5E5E629
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.11 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAk2sWLkACgkQNak7dOguQgkJsAD/bYfJGFsOwwjhd68CP0GlQGT5
SAwVYzwu3axOI0XLjA0A/1ck1G5AzdYGJeQNJp/gXU8sABkd9cAXLf0IDJevN0x1
=cx6L
-----END PGP SIGNATURE-----

--------------enig0EDA5F6420A90523B5E5E629--

