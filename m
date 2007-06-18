Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1I0GaW-0000nn-Vf
	for mharc-grub-devel@gnu.org; Mon, 18 Jun 2007 08:44:09 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1I0GaV-0000nY-2P
	for grub-devel@gnu.org; Mon, 18 Jun 2007 08:44:07 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1I0GaS-0000iR-7s
	for grub-devel@gnu.org; Mon, 18 Jun 2007 08:44:05 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1I0GaS-0000hq-2f
	for grub-devel@gnu.org; Mon, 18 Jun 2007 08:44:04 -0400
Received: from crypt.ethx.net ([82.165.27.140])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <sam@robots.org.uk>) id 1I0GaR-0008K0-J1
	for grub-devel@gnu.org; Mon, 18 Jun 2007 08:44:03 -0400
Received: from 62-31-146-25.cable.ubr12.azte.blueyonder.co.uk ([62.31.146.25]
	helo=xerces)
	by crypt.ethx.net with esmtpsa (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <sam@robots.org.uk>) id 1I0GaN-0004c4-Ok
	for grub-devel@gnu.org; Mon, 18 Jun 2007 13:44:00 +0100
Received: from sam by xerces with local (Exim 4.67)
	(envelope-from <sam@robots.org.uk>) id 1I0GWE-0001o2-Bo
	for grub-devel@gnu.org; Mon, 18 Jun 2007 13:39:42 +0100
From: Sam Morris <sam@robots.org.uk>
To: grub-devel@gnu.org
In-Reply-To: 878xbabdju.fsf@xs4all.nl
Content-Type: multipart/signed; micalg=pgp-sha1;
	protocol="application/pgp-signature";
	boundary="=-bTqbFOGLmNgHY2FPcVsh"
Date: Mon, 18 Jun 2007 12:39:41 +0000
Message-Id: <1182170381.646.11.camel@xerces>
Mime-Version: 1.0
X-Mailer: Evolution 2.10.2 
X-Spam-Bars: -
X-detected-kernel: Linux 2.6 (newer, 3)
Subject: Re: Moving to another SCM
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
X-List-Received-Date: Mon, 18 Jun 2007 12:44:07 -0000


--=-bTqbFOGLmNgHY2FPcVsh
Content-Type: text/plain
Content-Transfer-Encoding: quoted-printable

> >> https://savannah.gnu.org/maintenance/Git
> >>=20
> >> It will depend on when savannah starts offering it when we can switch.
> >
> > Support for git is already up and running:
> > <http://git.savannah.gnu.org/gitweb/>.  I know from the GNU coreutils a=
nd
> > gnulib people that they've already been using it successfully for a few
> > months.  (``Successfully'' here means that they didn't regret to have
> > switched to git.)
>=20
> This sounds interesting.  Personally I have no objections to a switch.
> Will the history be preserved, do we still have a commits mailinglist,
> is git easy to learn and how do other developers (especially Okuji)
> think about this?

I have been using the following script to maintain a mirror of Grub's
CVS repository. The first time it's run it creates a git repository in
'upstream'; subsequent runs will import any new commits since the last
run.

        #!/bin/sh
       =20
        set -e
       =20
        export CVSROOT=3D:pserver:anonymous@cvs.savannah.gnu.org:/sources/g=
rub

        git-cvsimport -k -v -i -C upstream grub2

The full history, including branches, is imported. The 'upstream'
directory ends up being 6.3 MiB, which includes a checkout of the
'origin' branch.

--=20
Sam Morris
http://robots.org.uk/

PGP key id 1024D/5EA01078
3412 EA18 1277 354B 991B  C869 B219 7FDB 5EA0 1078

--=-bTqbFOGLmNgHY2FPcVsh
Content-Type: application/pgp-signature; name=signature.asc
Content-Description: This is a digitally signed message part

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.6 (GNU/Linux)

iD8DBQBGdn0Nshl/216gEHgRAmmwAJ9jJ4OGrGD3MXWQDd/MNNCAgV70RgCgoV0b
1SNwRDH5o/4UBwKgyRrCagg=
=ryZo
-----END PGP SIGNATURE-----

--=-bTqbFOGLmNgHY2FPcVsh--


