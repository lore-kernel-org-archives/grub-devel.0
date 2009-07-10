Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MPKbd-0007sr-6M
	for mharc-grub-devel@gnu.org; Fri, 10 Jul 2009 14:13:57 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MPKba-0007rs-UV
	for grub-devel@gnu.org; Fri, 10 Jul 2009 14:13:54 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MPKbV-0007pl-K8
	for grub-devel@gnu.org; Fri, 10 Jul 2009 14:13:53 -0400
Received: from [199.232.76.173] (port=34482 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MPKbV-0007pi-FU
	for grub-devel@gnu.org; Fri, 10 Jul 2009 14:13:49 -0400
Received: from solo.fdn.fr ([80.67.169.19]:42725)
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_AES_256_CBC_SHA1:32) (Exim 4.60)
	(envelope-from <samuel.thibault@labri.fr>) id 1MPKbU-0006Uz-UK
	for grub-devel@gnu.org; Fri, 10 Jul 2009 14:13:49 -0400
Received: from const (reverse-89.fdn.fr [80.67.176.89])
	(using TLSv1 with cipher AES256-SHA (256/256 bits))
	(Client did not present a certificate)
	by solo.fdn.fr (Postfix) with ESMTP id 8A79A440F9;
	Fri, 10 Jul 2009 20:13:47 +0200 (CEST)
Received: from samy by const with local (Exim 4.69)
	(envelope-from <samuel.thibault@labri.fr>)
	id 1MPKbS-000205-RZ; Fri, 10 Jul 2009 20:13:46 +0200
Date: Fri, 10 Jul 2009 20:13:46 +0200
From: Samuel Thibault <samuel.thibault@ens-lyon.org>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20090710181346.GB7291@const.famille.thibault.fr>
References: <20090707135023.GS4727@const.eduroam-ext.univ-nantes.prive>
	<20090710172248.GD17114@thorin>
	<20090710174321.GB5471@const.bordeaux.inria.fr>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
In-Reply-To: <20090710174321.GB5471@const.bordeaux.inria.fr>
User-Agent: Mutt/1.5.12-2006-07-14
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Cc: phcoder@gmail.com
Subject: Re: Grub & accessibility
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
X-List-Received-Date: Fri, 10 Jul 2009 18:13:55 -0000

(sorry phcoder for the duplication)

Robert Millan, le Fri 10 Jul 2009 19:22:48 +0200, a =E9crit :
> We've made some exceptions, but in general, we'd like to keep the GRUB
> codebase made entirely of FSF-copyrighted code, or at least code we
> have disclaimers for.
>=20
> OTOH, we don't want to discard valuable work that wasn't written specif=
ically
> for GRUB.  Perhaps Marco or Okuji will allow an exception for this case=
.

The thing is that it would be sad to re-implement these drivers, as
getting hardware to make sure they work is hard.

> Another possibility is integrating those drivers in the grub-extras
> repository.  grub-extras is a collection of 3rd party add-ons for GRUB.
> It's not officially part of GRUB, but distributions (e.g. debian) can
> integrate it into their builds.

That seems like a good way. The core of screen reading can be
implemented in GRUB and drivers be modules.

> > diff -urN grub-debian-patched/configure.ac grub-0.95+cvs20040624/conf=
igure.ac
> > --- grub-debian-patched/configure.ac	2005-09-05 03:57:02.000000000 +0=
200
> > +++ grub-0.95+cvs20040624/configure.ac	2005-09-05 03:56:54.000000000 =
+0200
>=20
> Only GRUB 2 is in development.  New features won't be added to GRUB Leg=
acy
> anymore.

I know.  I didn't send the patch for inclusion, but for hpcoder to have
a look.  The story is that I met him at lsm and found he was interested
in implementing something so since I had already done some stuff it
could be a good thing for him to have a look at it.

> > +static unsigned char latin1_2_dots_vs[256] =3D {
> > +0X00, 0X81, 0X83, 0X89, 0X99, 0X91, 0X8B, 0X9B,
> > +[...]
>=20
> This needs some clarification.  Opaque blobs are not acceptable, but ar=
rays
> whose content is documented/understandable should be ok.

Same reason: that wasn't code meant for inclusion, it wouldn't be
implemented this way, though for this precise driver there would be such
array, converting from the ISO 11548-1 encoding of braille dots into
VisioBraille's own encoding of braille dots.

Samuel


