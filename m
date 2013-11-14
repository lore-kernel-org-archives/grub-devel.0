Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Vh53R-0007Sv-HK
	for mharc-grub-devel@gnu.org; Thu, 14 Nov 2013 17:06:25 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:56340)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dario.faggioli@citrix.com>) id 1VgtX6-0003kx-Hc
	for grub-devel@gnu.org; Thu, 14 Nov 2013 04:48:21 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dario.faggioli@citrix.com>) id 1VgtX2-0007EE-6f
	for grub-devel@gnu.org; Thu, 14 Nov 2013 04:48:16 -0500
Received: from smtp02.citrix.com ([66.165.176.63]:7903)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dario.faggioli@citrix.com>) id 1VgtX2-0007EA-1U
	for grub-devel@gnu.org; Thu, 14 Nov 2013 04:48:12 -0500
X-IronPort-AV: E=Sophos;i="4.93,699,1378857600"; 
	d="asc'?scan'208";a="71839092"
Received: from accessns.citrite.net (HELO FTLPEX01CL02.citrite.net)
	([10.9.154.239])
	by FTLPIPO02.CITRIX.COM with ESMTP; 14 Nov 2013 09:48:10 +0000
Received: from [127.0.0.1] (10.80.16.47) by smtprelay.citrix.com
	(10.13.107.79) with Microsoft SMTP Server id 14.2.342.4;
	Thu, 14 Nov 2013 04:48:10 -0500
Message-ID: <1384422488.29902.63.camel@Abyss>
Subject: Re: [Xen-devel] pvgrub2 is merged
From: Dario Faggioli <dario.faggioli@citrix.com>
To: Ian Campbell <Ian.Campbell@citrix.com>
Date: Thu, 14 Nov 2013 10:48:08 +0100
In-Reply-To: <1384164632.3189.177.camel@kazak.uk.xensource.com>
References: <527EA084.6000706@gmail.com>
	<1384164632.3189.177.camel@kazak.uk.xensource.com>
Organization: Citrix Ltd
Content-Type: multipart/signed; micalg=pgp-sha1;
	protocol="application/pgp-signature"; boundary="=-8TvK0JInBI5xyu+rVhqR"
X-Mailer: Evolution 3.8.5 (3.8.5-2.fc19) 
MIME-Version: 1.0
X-DLP: MIA2
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 66.165.176.63
X-Mailman-Approved-At: Thu, 14 Nov 2013 17:06:23 -0500
Cc: Vladimir =?UTF-8?Q?=27=CF=86-coder/phcoder=27?= Serbinenko
	<phcoder@gmail.com>, "xen-devel@lists.xen.org" <xen-devel@lists.xen.org>,
	The development of GRUB 2 <grub-devel@gnu.org>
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
X-List-Received-Date: Thu, 14 Nov 2013 09:48:21 -0000

--=-8TvK0JInBI5xyu+rVhqR
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On lun, 2013-11-11 at 10:10 +0000, Ian Campbell wrote:
> On Sat, 2013-11-09 at 21:52 +0100, Vladimir '=CF=86-coder/phcoder' Serbin=
enko
> wrote:
> > Hello, all. pvgrub2 has just became part of upstream grub as ports i386=
-xen and x86_64-xen.
>=20
> This is super cool, thanks!
>=20
Indeed!

Actually, it would be great to have an entry about this in the
Xen-Project blog: http://blog.xen.org/

Vladimir, would you be interested? If yes, would you be up to writing
the blog post? I'm thinking about something like:
 - what is this?
 - what is this good for?
 - how to enable/use it?
 - how [hard] was it to do it? (if you like)

And, of course, whatever else you think could be interesting to have
there.

If not Vladimir, anyone else? If not, I can try to collect the info from
this thread and put something together, but it'll take longer (since I'm
not at all into this).

Anyway, if anyone is interested, please, contact me. I'll provide all
the necessary information either privately or on the @xen-publicity
mailing list (so that we also will stop bothering people in
@xen-devel :-)).

Thanks and Regards,
Dario

--=20
<<This happens because I choose it to happen!>> (Raistlin Majere)
-----------------------------------------------------------------
Dario Faggioli, Ph.D, http://about.me/dario.faggioli
Senior Software Engineer, Citrix Systems R&D Ltd., Cambridge (UK)


--=-8TvK0JInBI5xyu+rVhqR
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: This is a digitally signed message part
Content-Transfer-Encoding: 7bit

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.15 (GNU/Linux)

iEYEABECAAYFAlKEnFgACgkQk4XaBE3IOsTpoQCghSHmHLfrI7O0ZCq+Zu2O5svf
zA4An217lkehDh2WzcFv0pWJRSR7eN3i
=xj3l
-----END PGP SIGNATURE-----

--=-8TvK0JInBI5xyu+rVhqR--

