Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1WrUYc-0006w0-Jg
	for mharc-grub-devel@gnu.org; Mon, 02 Jun 2014 11:53:54 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:59600)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1WrUYW-0006u9-Kg
	for grub-devel@gnu.org; Mon, 02 Jun 2014 11:53:53 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1WrUYR-0004WS-Lw
	for grub-devel@gnu.org; Mon, 02 Jun 2014 11:53:48 -0400
Received: from mail-la0-x22a.google.com ([2a00:1450:4010:c03::22a]:42552)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1WrUYR-0004WF-8r
	for grub-devel@gnu.org; Mon, 02 Jun 2014 11:53:43 -0400
Received: by mail-la0-f42.google.com with SMTP id el20so2731893lab.15
	for <grub-devel@gnu.org>; Mon, 02 Jun 2014 08:53:42 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=date:from:to:cc:subject:message-id:in-reply-to:references
	:mime-version:content-type;
	bh=z8yinxxldQTaVKHDWxeK8071tdJCd42AR6kqkehaDBs=;
	b=noFTT10a6/GUJYW1W+wYUukqBAKAWAnjC9PPZ398zBhKHTl8o3xmgj6v/cbhUPoT5F
	CRXwYi3PANvzEv/Fwib+DwOPOCc76qtuU+imlWVkUqqIEnmz7qEWpMGWe+jJOZaAW0yx
	rc34g0I7W6g+aWvpdum6wwG5pbNayF/MHtbQALmij63/f49OmOnvzDqE8rlVLsm7r3Ju
	3uPg0xsYIFpaIH9OMdcTLpm3uMRmu8oT7XsU+SSn6/chLcxyQAFHjwzqFANtfLCLAdVf
	zuRD/eA8MF1yD2KNPiTtOLO0tlFkp/21JmsI75Ky2tR918hg1uEJHlBrBu/sZA2s6ouX
	zlnw==
X-Received: by 10.112.154.74 with SMTP id vm10mr28044876lbb.47.1401724422042; 
	Mon, 02 Jun 2014 08:53:42 -0700 (PDT)
Received: from opensuse.site (ppp37-190-15-130.pppoe.spdop.ru. [37.190.15.130])
	by mx.google.com with ESMTPSA id u4sm11487651lal.8.2014.06.02.08.53.40
	for <multiple recipients>
	(version=SSLv3 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Mon, 02 Jun 2014 08:53:41 -0700 (PDT)
Date: Mon, 2 Jun 2014 19:53:40 +0400
From: Andrey Borzenkov <arvidjaar@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH 2/2] Add emdedded-config hidden option to grub-install.
Message-ID: <20140602195340.16fd3f21@opensuse.site>
In-Reply-To: <20140527013222.1caa4c9f@crass-Ideapad-Z570>
References: <20140519020307.2763ac7d@crass-Ideapad-Z570>
	<537DA831.6030006@gmail.com>
	<20140527013222.1caa4c9f@crass-Ideapad-Z570>
X-Mailer: Claws Mail 3.9.2 (GTK+ 2.24.22; x86_64-suse-linux-gnu)
Mime-Version: 1.0
Content-Type: multipart/signed; micalg=PGP-SHA1;
	boundary="Sig_/YHtfpXvk57W4qslc_mRZpA/";
	protocol="application/pgp-signature"
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4010:c03::22a
Cc: development@efficientek.com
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
X-List-Received-Date: Mon, 02 Jun 2014 15:53:53 -0000

--Sig_/YHtfpXvk57W4qslc_mRZpA/
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

=D0=92 Tue, 27 May 2014 01:32:22 -0500
Glenn Washburn <development@efficientek.com> =D0=BF=D0=B8=D1=88=D0=B5=D1=82:

> On Thu, 22 May 2014 09:33:05 +0200
> Vladimir '=CF=86-coder/phcoder' Serbinenko <phcoder@gmail.com> wrote:
>=20
> > On 19.05.2014 09:03, Glenn Washburn wrote:
> > > One thing to note with this patch is that the supplied embedded
> > > config file is appended to the normally generated one.  I did this
> > > to allow the default root and prefix to be generated and
> > > subsequently overridden if desired.
> > >=20
> > embed config isn't meant to hold user-supplied command. Normal config
> > is for this. If you want to change root/prefix, why not just install
> > to the location where the desired prefix is?
>=20
> This is currently needed to set the root to (memdisk) when supplying a
> memdisk.  But I generally like the flexibility it offers.=20

Embedded config runs before normal is loaded, basically in rescue
environment. There is very little you can do in it, so it hardly
offers any more flexibility.


--Sig_/YHtfpXvk57W4qslc_mRZpA/
Content-Type: application/pgp-signature; name=signature.asc
Content-Disposition: attachment; filename=signature.asc

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v2.0.22 (GNU/Linux)

iEYEARECAAYFAlOMngQACgkQR6LMutpd94zmdgCgorcE6OABrNq1N4EDOyjzXgVA
F+MAn188zfJN1w4iVw3lNtLoCZyLqoop
=KCPy
-----END PGP SIGNATURE-----

--Sig_/YHtfpXvk57W4qslc_mRZpA/--

