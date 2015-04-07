Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1YfVpl-0007tK-OT
	for mharc-grub-devel@gnu.org; Tue, 07 Apr 2015 11:54:37 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:51553)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1YfVpi-0007t9-V2
	for grub-devel@gnu.org; Tue, 07 Apr 2015 11:54:35 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1YfVpe-0001Ef-JF
	for grub-devel@gnu.org; Tue, 07 Apr 2015 11:54:34 -0400
Received: from mail.csclub.uwaterloo.ca ([129.97.134.52]:58475)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1YfVpe-0001EZ-FM
	for grub-devel@gnu.org; Tue, 07 Apr 2015 11:54:30 -0400
Received: from caffeine.csclub.uwaterloo.ca (caffeine.csclub.uwaterloo.ca
	[129.97.134.17])
	by mail.csclub.uwaterloo.ca (Postfix) with SMTP id 638263531A;
	Tue,  7 Apr 2015 11:54:27 -0400 (EDT)
Received: by caffeine.csclub.uwaterloo.ca (sSMTP sendmail emulation);
	Tue, 07 Apr 2015 11:54:27 -0400
From: "Lennart Sorensen" <lsorense@csclub.uwaterloo.ca>
Date: Tue, 7 Apr 2015 11:54:27 -0400
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH] configure.ac: support -fdiagnostics-color=always
Message-ID: <20150407155427.GA29558@csclub.uwaterloo.ca>
References: <CAN9vWDJZO0jx0aZCB+9RCrMdAq==jbdJeK-HXLgMokO_mJJ90A@mail.gmail.com>
	<20150406212426.6628bcf9@opensuse.site>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20150406212426.6628bcf9@opensuse.site>
User-Agent: Mutt/1.5.21 (2010-09-15)
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6.x
X-Received-From: 129.97.134.52
Cc: Michael Zimmermann <sigmaepsilon92@gmail.com>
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
X-List-Received-Date: Tue, 07 Apr 2015 15:54:36 -0000

On Mon, Apr 06, 2015 at 09:24:26PM +0300, Andrei Borzenkov wrote:
> =D0=92 Mon, 6 Apr 2015 19:33:30 +0200
> Michael Zimmermann <sigmaepsilon92@gmail.com> =D0=BF=D0=B8=D1=88=D0=B5=D1=
=82:
>=20
> > ---
> >  configure.ac | 9 +++++++++
> >  1 file changed, 9 insertions(+)
> >=20
> > diff --git a/configure.ac b/configure.ac
> > index 891c14f..1f8cb2c 100644
> > --- a/configure.ac
> > +++ b/configure.ac
> > @@ -1046,6 +1046,15 @@ if test "x$grub_cv_target_cc_qn" =3D xyes; the=
n
> >    TARGET_CFLAGS=3D"$TARGET_CFLAGS -Qn"
> >  fi
> >=20
> > +AC_CACHE_CHECK([whether option -fdiagnostics-color=3Dalways works],
> > grub_cv_target_cc_fdiagnostics_color, [
> > +  CFLAGS=3D"$TARGET_CFLAGS -fdiagnostics-color=3Dalways -Werror"
> > +  AC_COMPILE_IFELSE([AC_LANG_PROGRAM([[]], [[]])],
> > +                   [grub_cv_target_cc_fdiagnostics_color=3Dyes],
> > +                   [grub_cv_target_cc_fdiagnostics_color=3Dno])])
> > +if test "x$grub_cv_target_cc_fdiagnostics_color" =3D xyes; then
> > +  TARGET_CFLAGS=3D"$TARGET_CFLAGS -fdiagnostics-color=3Dalways"
> > +fi
> > +
> >  #
> >  # Compiler features.
> >  #
>=20
> I think it should be left to distribution/user. You can always run
>=20
> ./configure TARGET_CFLAGS=3D"-Os -fdiagnostic-color=3Dalways"

Yes please.  Having your text build logs corrupted by colour codes is
not helpful in any way.  I didn't even know that awful option existed.
Now if it had a =3Dauto like ls and grep and such have where if the outpu=
t
is a terminal, it does colour, but otherwise it does not, well then at
least it doesn't bother people logging the output.

--=20
Len Sorensen

