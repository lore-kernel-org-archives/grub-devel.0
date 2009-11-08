Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1N7AOk-0002W2-IK
	for mharc-grub-devel@gnu.org; Sun, 08 Nov 2009 11:13:50 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1N7AOj-0002VX-BS
	for grub-devel@gnu.org; Sun, 08 Nov 2009 11:13:49 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1N7AOe-0002TA-RS
	for grub-devel@gnu.org; Sun, 08 Nov 2009 11:13:48 -0500
Received: from [199.232.76.173] (port=47613 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1N7AOe-0002T6-Nh
	for grub-devel@gnu.org; Sun, 08 Nov 2009 11:13:44 -0500
Received: from xvm-190-8.ghst.net ([217.70.190.8]:36804 helo=aybabtu.com)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh-sender-thzx2ayt@aybabtu.com>)
	id 1N7AOe-0007Fi-72
	for grub-devel@gnu.org; Sun, 08 Nov 2009 11:13:44 -0500
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh-sender-thzx2ayt@aybabtu.com>) id 1N7AOc-0006kF-TL
	for grub-devel@gnu.org; Sun, 08 Nov 2009 17:13:43 +0100
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh-sender-thzx2ayt@aybabtu.com>) id 1N7AOc-0001ly-CN
	for grub-devel@gnu.org; Sun, 08 Nov 2009 17:13:42 +0100
Date: Sun, 8 Nov 2009 17:13:42 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20091108161342.GA6803@thorin>
References: <20091022203206.GA6773@thorin> <4AE1C046.8000404@gmail.com>
	<20091024123656.GA28987@thorin> <4AE38810.3040707@gmail.com>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="+QahgC5+KEYLbs62"
Content-Disposition: inline
In-Reply-To: <4AE38810.3040707@gmail.com>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Bazaar as main repository
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sun, 08 Nov 2009 16:13:49 -0000


--+QahgC5+KEYLbs62
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Sun, Oct 25, 2009 at 01:04:48AM +0200, Vladimir 'phcoder' Serbinenko wro=
te:
> Robert Millan wrote:
> > On Fri, Oct 23, 2009 at 04:40:06PM +0200, Vladimir 'phcoder' Serbinenko=
 wrote:
> >  =20
> >> What's preventing of using it as a main repository? This should allow
> >> easy resync
> >
> > Historically, it's been very hard for us to reach consensus on which re=
vision
> > control system to use.  When we settled on SVN, it happened because we =
were
> > all fed up with CVS, not because it completely satisfied everyone.  In =
fact,
> > it was Bean who proposed it, even if he used GIT himself at the time!
> >
> > Other developers were unsatisfied with this decision, but chose not to =
object
> > to it just so we could get rid of CVS.
> >
> > Since a very wide consensus was reached, and it was so hard to archieve=
 it,
> > I'm very reluctant to push for Bazaar as our trunk repository unless ev=
eryone
> > agrees this is what we want.
> >
> > Personally, I prefer if we did this switch, but I also think SVN does a=
 good
> > job at managing a trunk.  I don't mind living with it for the time bein=
g.
> >
> > When I feel something is important, I don't hesitate to use my authorit=
y as
> > maintainer, but in this case I don't consider it necessary.  That said,=
 if
> > I see consensus that we should switch to Bazaar as main repository, I w=
on't
> > be the one to stop it.
> >
> >  =20
> Even though I'm git user and only bzr newbie, now when I started to
> learn it I like it and am for its adoption as main repo

Hi,

Vladimir would like to do this move;  I would like too, and can only assume
that Colin Watson would be satisfied with it.

So far nobody protested, and we finally sorted out the corruption problems.

I stop resyncing with SVN now.  All developers are encouraged to commit
directly to Bazaar (either trunk, experimental or personal branch depending
on the nature of changes).

Please remember to use sftp:// protocol, NOT bzr+ssh://.  If/when Savannah
upgrades their bzr daemon, we might consider using bzr+ssh:// in the future.

--=20
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."

--+QahgC5+KEYLbs62
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: Digital signature
Content-Disposition: inline

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.9 (GNU/Linux)

iQIcBAEBCgAGBQJK9u42AAoJELd1onhloKnOIgAP/2670HuNRv8bkEjc4NGAQIxh
8KfgBwAyiUZqnjCba3M9hdBs6RM8cLtmbTCSdUpfNPxGJ25sqelfwjLojlj1qGxy
V1gKJK9RDpYybePxVhY4POpdB/DFuaR3fUVJk0P3xhJxwEieE9vekZdxxdNMHffK
qmluQSUd/h+7y6d28IxRc9+m9fuqFVTCTPi5+1Crgl6O0gdXXhb/r6y069OL0MHe
mrPOqO0N3r7TCx/NY25QX4zUPHGH/EmU7LubK90FcpLQcnvEm4vnrP3Wc+bi3iML
joljJEuCtNwkaS0qH/aXA87P7Huw6quAZ8mTWHSX72HA4z4ytnJnsjZX9240tzC6
ThidXJmFzWYgvj3OP8XUzuqriJFyHNMd/C9L/GEID54OVtZtQXXM76Fp8QFDzdjQ
WukKEotL6fnOP133jQIx6lkVCV+WPXUEjwm0VAsYlZXMqDtgPoAD/zjWHE+0/b9N
C2us9kbxS1PYVvoBK0fHH/teJ8Volo8N7QsTLHV/P9dbJq87crYZDOstJcc7fT41
g8axydw2jNlbvdSeRU7XlwboFa6DH2uKsGcP+Q8RPRCrDouI9x/BqDetemeh/f14
p+zbRuhEcxmLC7hdkYUv49/3TxJgyah2+K8/zipEOWkwm1yijMjAADyybk7y86lt
06dH1f3NPJUcoM68pEVh
=a1o/
-----END PGP SIGNATURE-----

--+QahgC5+KEYLbs62--


