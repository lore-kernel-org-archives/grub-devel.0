Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KTEfq-0006mb-CO
	for mharc-grub-devel@gnu.org; Wed, 13 Aug 2008 07:37:54 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KTEfo-0006lm-CP
	for grub-devel@gnu.org; Wed, 13 Aug 2008 07:37:52 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KTEfl-0006kc-Hb
	for grub-devel@gnu.org; Wed, 13 Aug 2008 07:37:51 -0400
Received: from [199.232.76.173] (port=38302 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KTEfl-0006kK-0c
	for grub-devel@gnu.org; Wed, 13 Aug 2008 07:37:49 -0400
Received: from ik-out-1112.google.com ([66.249.90.177]:32433)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <lordhabbit@gmail.com>) id 1KTEfk-0005Xt-E8
	for grub-devel@gnu.org; Wed, 13 Aug 2008 07:37:49 -0400
Received: by ik-out-1112.google.com with SMTP id c21so3436767ika.2
	for <grub-devel@gnu.org>; Wed, 13 Aug 2008 04:37:46 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:subject:from:to:in-reply-to
	:references:content-type:date:message-id:mime-version:x-mailer;
	bh=9i4fR1cLbsMRV3QkQb3wKh9p1ae184mrX42iqBumH8c=;
	b=T7Cs20ftgW7s1DiST7stZn0rDUu18tR/aVxccJrD9kGnYxg6Igdx2jKzW25V2wwIWZ
	9p2HppFwAwzcuXMkIp/IjUm6rG5cOZc/Df93JNS0UojtzHkDXl6JNeBWxiV029kNSSXi
	TALq1KCiOf9V+QlCXRS071VpMyI2ZniL/EKlI=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=subject:from:to:in-reply-to:references:content-type:date:message-id
	:mime-version:x-mailer;
	b=k15Nfg9ALoRo6M5SJ+p/US9sKKlIyhqNAGM6/VIaHIBFawWJwJV8GSrx8Q5anbyXgr
	NxMOu11k6yLoYSyaEO6eabTt9/MVvImtwQVpdwcgxbG90wMXMMMmoMFrnoUcelFF+wMR
	/ZlGJzbzRrjfd36v4DxHeykMusqPLtaJyp8Xs=
Received: by 10.210.51.18 with SMTP id y18mr11734419eby.160.1218627466603;
	Wed, 13 Aug 2008 04:37:46 -0700 (PDT)
Received: from ?192.168.1.100? ( [213.37.137.93])
	by mx.google.com with ESMTPS id y37sm163929iky.8.2008.08.13.04.37.44
	(version=SSLv3 cipher=RC4-MD5); Wed, 13 Aug 2008 04:37:45 -0700 (PDT)
From: Javier =?ISO-8859-1?Q?Mart=EDn?= <lordhabbit@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <20080813105002.GA23361@thorin>
References: <20080721180723.GC7501@pina.cat>
	<20080805120200.GA15143@pina.cat> <8763qfeh54.fsf@xs4all.nl>
	<20080806183131.GA5815@pina.cat> <87abfh9q5y.fsf@xs4all.nl>
	<20080813105002.GA23361@thorin>
Content-Type: multipart/signed; micalg=pgp-sha1;
	protocol="application/pgp-signature";
	boundary="=-1e/aY9Bqynnb9Xerud/Y"
Date: Wed, 13 Aug 2008 13:38:27 +0200
Message-Id: <1218627507.8757.16.camel@localhost>
Mime-Version: 1.0
X-Mailer: Evolution 2.22.3.1 
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: [PATCH] Home-End keys in menu
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 13 Aug 2008 11:37:52 -0000


--=-1e/aY9Bqynnb9Xerud/Y
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

El mi=C3=A9, 13-08-2008 a las 12:50 +0200, Robert Millan escribi=C3=B3:
> On Wed, Aug 13, 2008 at 12:15:37PM +0200, Marco Gerards wrote:
> > Hi,
> >=20
> > Carles Pina i Estany <carles@pina.cat> writes:
> >=20
> > [...]
> >=20
> > > 2008-08-06  Carles Pina i Estany  <carles@pina.cat>
> > >
> > > 	* menu/normal.c (run_menu): Add Home and End keys in grub-menu.
> >=20
> >=20
> > This looks fine to me at first sight.  Do others have problems with
> > this?  Otherwise it can be committed.
>=20
> Why don't we use PgUp / PgDn instead?  That's more intuitive.
>=20
Users with long menu lists may expect PgUp/PgDn to take them exactly
_one_ page up or down, not the whole list... I personally think that
Home/End are more intuitive for this particular UI interaction.

--=-1e/aY9Bqynnb9Xerud/Y
Content-Type: application/pgp-signature; name=signature.asc
Content-Description: Esta parte del mensaje =?ISO-8859-1?Q?est=E1?= firmada
	digitalmente

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.6 (GNU/Linux)

iQIVAwUASKLHsqSl+Fbdeo72AQKPcA/5AfJeM3FKA2lvOtjgDl9d9mjawxdG5qN3
tyZJkVpa1m5komkLm0pgmCQDczQJhnmST2ZcO7Ohd8vnDWHz4ituTtJafmwTSkbv
WCYBWX7V6ZKAnbkC5J6GNlOvX0IyiJpZRT3Hl86DrUBstWHLlrjuAbB0AJ0wEiNB
vxgNSl4HH5F9WblKB1mFQN7jzXYMG+XC4YGO4OXOF7EtbK1o5GAI4A8F843WmYGC
4w2TKU4Anowilm67HMVnlZGiWnQHGJSUEQEDZiakkxq0sHcjR3lFVKwchLzfg7uT
jhTRYL+TdJ/IAvUSMawwMl0NL2VOYfyudnkzRVo5IxcMN60A8dp6jck7f6a9vzZq
XkNXz2pXyazp9dQkMN8MBl1R+yt6CT1KvfOCBfbkEv1pUmtY8aZd7K56Np7zYH4I
0vj67ojCdW2m117ZDH7VPFQvvfb/4HrGjCYRksG+aQTifcX5sr+2Y03owT+TNCTY
vktSGmgdfUImVG7tvsNpDtJPV2nmWPgeR9TCDvurR6/RX1ihv58rzSQIqoZZKyUt
soIKx8F921bhJhxyazYaMi1bV1A04xx0Dj5hqOAoIdmQR50+6cEfFwexQY/IdFog
RGX2j92EuIN7hIFewRoVRUXIOFsdhXbnMK7r5iPYoyUBH+8rsMdrr2S6qyqv4pXd
S5x4F/hLUrI=
=DegL
-----END PGP SIGNATURE-----

--=-1e/aY9Bqynnb9Xerud/Y--



