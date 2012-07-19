Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Srz14-0005rd-9D
	for mharc-grub-devel@gnu.org; Thu, 19 Jul 2012 18:16:14 -0400
Received: from eggs.gnu.org ([208.118.235.92]:54601)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <martin.jansa@gmail.com>) id 1Srz12-0005rS-4l
	for grub-devel@gnu.org; Thu, 19 Jul 2012 18:16:13 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <martin.jansa@gmail.com>) id 1Srz10-0007X6-Tw
	for grub-devel@gnu.org; Thu, 19 Jul 2012 18:16:12 -0400
Received: from mail-wg0-f49.google.com ([74.125.82.49]:64310)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <martin.jansa@gmail.com>) id 1Srz10-0007Wy-NM
	for grub-devel@gnu.org; Thu, 19 Jul 2012 18:16:10 -0400
Received: by wgbez12 with SMTP id ez12so2290031wgb.30
	for <grub-devel@gnu.org>; Thu, 19 Jul 2012 15:16:09 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=date:from:to:subject:message-id:references:mime-version
	:content-type:content-disposition:in-reply-to:user-agent;
	bh=jxnhxTDEhozRXCib+WXHDHuuxqVlYsGfB/j2eBWJuqE=;
	b=Tnsh3nxphBzlMD9hoBXy/Z1u7HaXHNbXJY7+ngLanA5KkipKv59wI9yWwMlX6+GS/w
	m9mHx1xV+0EROoB53+rqOS3cg3ElVS/Vdc3YkdihUYBUqtsNkJbPT7A+ExGOJew3nlwj
	iKMy5HZp/8lTXCO/bjkm0UfDmvXkQPKbfUpUs0X5uHNoTHMu3h13EG5XGpdmX7Xnq882
	P1OMOyg/A4m6SSdjtDHFdSFR7TpcwqJtbwjpKctY+coHUkHyUivtVBa+DHMa6oJFPJYd
	bSjIhnjVDO88fZepOyxdQzDWA1Bs8WybKNpJGRJxdHs+fnCveqfHQ9g8HyVGPQ7aEsAn
	qbdw==
Received: by 10.180.106.137 with SMTP id gu9mr8181090wib.20.1342736169542;
	Thu, 19 Jul 2012 15:16:09 -0700 (PDT)
Received: from localhost ([94.230.152.246])
	by mx.google.com with ESMTPS id l5sm9487497wix.5.2012.07.19.15.16.07
	(version=TLSv1/SSLv3 cipher=OTHER);
	Thu, 19 Jul 2012 15:16:08 -0700 (PDT)
Date: Fri, 20 Jul 2012 00:16:19 +0200
From: Martin Jansa <martin.jansa@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: grub-2.00 build problem (gets)
Message-ID: <20120719221619.GA3534@jama.jama.net>
References: <5008774D.3010307@gmail.com>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha1;
	protocol="application/pgp-signature"; boundary="IJpNTDwzlM2Ie8A6"
Content-Disposition: inline
In-Reply-To: <5008774D.3010307@gmail.com>
User-Agent: Mutt/1.5.21 (2010-09-15)
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 74.125.82.49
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
X-List-Received-Date: Thu, 19 Jul 2012 22:16:13 -0000


--IJpNTDwzlM2Ie8A6
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Thu, Jul 19, 2012 at 04:08:29PM -0500, Bruce Dubbs wrote:
> I ran into a minor problem building GRUB-2.00 with glibc-2.16.0.  I had=
=20
> to run a simple command to bypass the problem:
>=20
> sed -i -e '/gets is a security/d' grub-core/gnulib/stdio.in.h
>=20
> This may already be fixed, but I thought I'd post just in case.  This=20
> has also been showing up in several other packages.

http://lists.gnu.org/archive/html/grub-devel/2012-07/msg00007.html

Cheers,

--=20
Martin 'JaMa' Jansa     jabber: Martin.Jansa@gmail.com

--IJpNTDwzlM2Ie8A6
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: Digital signature

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v2.0.19 (GNU/Linux)

iEYEARECAAYFAlAIhzMACgkQN1Ujt2V2gBxZxwCgglg81QQ6gPRh3ncPFPr/0JUv
cqoAnjEdg483t71n4uzjXpZDAWiFbmMY
=JNiA
-----END PGP SIGNATURE-----

--IJpNTDwzlM2Ie8A6--

