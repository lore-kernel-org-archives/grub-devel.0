Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ZA1IP-0004Kt-An
	for mharc-grub-devel@gnu.org; Tue, 30 Jun 2015 15:34:17 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:44561)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1ZA1IM-0004Kk-1h
	for grub-devel@gnu.org; Tue, 30 Jun 2015 15:34:16 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1ZA1IK-0005T2-0P
	for grub-devel@gnu.org; Tue, 30 Jun 2015 15:34:13 -0400
Received: from mail-wi0-x22d.google.com ([2a00:1450:400c:c05::22d]:36842)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1ZA1IJ-0005SK-KT
	for grub-devel@gnu.org; Tue, 30 Jun 2015 15:34:11 -0400
Received: by widjy10 with SMTP id jy10so39244520wid.1
	for <grub-devel@gnu.org>; Tue, 30 Jun 2015 12:34:10 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:cc:content-type;
	bh=qtLdLOKwfo3NcA/A1uoSjFn3EOskchS+PqMItoMLqoo=;
	b=JVAIQJW5MJzsz8E5RRbdlPM/u3qFjy5LIRrPpYOOnHRUHGN5XWkwWGJwX86tohtZP+
	qV2uq86LlZ0nD6e4VjVK0sazwGV4UZIOEjv6H9lxoUJHsCth83t0XNUVpGnVseGT7jhl
	XZRcZb8opTPnih/StZji2PZ8i+6qLb3CO/qnkD52yQcOt4Aq9kshdIXjzi6Im1zKDxUk
	83dlqtDf3swA/+vcAIRXcnHn0Ax6ES65d/JZri23tOZVvV7AJSY1sKlSa0lm5s5/rEgl
	9ICbBzZb/Iq5lMvq9ctzmuSNtrheFEhQK923ADLcVNzoG37F51RKS9OcGsAqp7LXvoik
	px5Q==
MIME-Version: 1.0
X-Received: by 10.194.78.14 with SMTP id x14mr43672094wjw.48.1435692850559;
	Tue, 30 Jun 2015 12:34:10 -0700 (PDT)
Received: by 10.27.175.106 with HTTP; Tue, 30 Jun 2015 12:34:10 -0700 (PDT)
Received: by 10.27.175.106 with HTTP; Tue, 30 Jun 2015 12:34:10 -0700 (PDT)
In-Reply-To: <20150630212856.12c56676@opensuse.site>
References: <1435669013-3741-1-git-send-email-pfsmorigo@linux.vnet.ibm.com>
	<1435669013-3741-2-git-send-email-pfsmorigo@linux.vnet.ibm.com>
	<CAEaD8JP0asKdZy82WRmMRX+uLviKGzTPeFUVfD5o8yqJM_eZUQ@mail.gmail.com>
	<CAA91j0Vfr0a95nfA5mwqUZarP-VC=8QnKz6SOeMVzThqRyxfFA@mail.gmail.com>
	<CAEaD8JO=vtsoZ3GprE8h-NbXK4zYttRAgver1i1902O4wtbp2A@mail.gmail.com>
	<5592DA7A.8050107@linux.vnet.ibm.com>
	<20150630212856.12c56676@opensuse.site>
Date: Tue, 30 Jun 2015 21:34:10 +0200
Message-ID: <CAEaD8JN=UANx1AnkkCMZctmufqcctF8atYqcn-TPA1-X0K4EbQ@mail.gmail.com>
Subject: Re: [PATCH 1/2] Add powerpc little-endian (ppc64le) flags
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=047d7bfd05b45d40630519c14a2b
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c05::22d
Cc: Paulo Flabiano Smorigo <pfsmorigo@linux.vnet.ibm.com>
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
X-List-Received-Date: Tue, 30 Jun 2015 19:34:16 -0000

--047d7bfd05b45d40630519c14a2b
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

I think those flags disable only runtime libraries, not the code generation
Le 30 juin 2015 20:29, "Andrei Borzenkov" <arvidjaar@gmail.com> a =C3=A9cri=
t :

> =D0=92 Tue, 30 Jun 2015 15:05:46 -0300
> Paulo Flabiano Smorigo <pfsmorigo@linux.vnet.ibm.com> =D0=BF=D0=B8=D1=88=
=D0=B5=D1=82:
>
> > On 2015-06-30 11:33, Vladimir 'phcoder' Serbinenko wrote:
> > > What about clang?
> >
> > Not good news about clang support. This is what the toolchain team said
> > about it:
> >
> > The -mbig-endian option was added around April 10th, 2014.
> > Unfortunately, those who implemented it only implemented it for ARM and
> > one other architecture.
> >
> > The option is currently accepted on Power systems, but does not have an=
y
> > affect on the code generation for Power.
> >
> >
> > So, what can we do here? Maybe add a constrain in the configure file
> > saying that it's not possible to build GRUB in a LE environment using
> clang.
>
> If I understand it correctly, it is possible to build for big-endian
> PowerPC using
>
> clang -target=3Dpowerpc
>
> but then we depend on clang being built with BE target support; and
> e.g. openSUSE builds it with
>
> cmake -G "Ninja" \
>       -DBUILD_SHARED_LIBS=3DOFF \
>       -DCMAKE_BUILD_TYPE=3DRelease \
>       -DLLVM_ENABLE_ASSERTIONS=3DOFF \
>       -DLLVM_TARGETS_TO_BUILD=3Dhost \
>       -DCMAKE_C_FLAGS=3D"-O0" \
>       -DCMAKE_CXX_FLAGS=3D"-O0" \
>       -DLLVM_HOST_TRIPLE=3D%{host_triple} \
>
> so as I understand on ppc64le it does not build support for any other
> target. Actually openSUSE does not even build clang on ppc at all.
>
>
>
> > >
> > > Le 30 juin 2015 16:30, "Andrei Borzenkov" <arvidjaar@gmail.com
> > > <mailto:arvidjaar@gmail.com>> a =C3=A9crit :
> > >
> > >     On Tue, Jun 30, 2015 at 5:03 PM, Vladimir 'phcoder' Serbinenko
> > >     <phcoder@gmail.com <mailto:phcoder@gmail.com>> wrote:
> > >      > Which compilers support these flags? I'm concerned of breaking
> > >     old compilers
> > >      >
> > >
> > >     -static and -mbig-endian are listed in gcc 2.95.3 documentation
> for PPC.
> > >
> > >      > Le 30 juin 2015 14:57, "Paulo Flabiano Smorigo"
> > >      > <pfsmorigo@linux.vnet.ibm.com
> > >     <mailto:pfsmorigo@linux.vnet.ibm.com>> a =C3=A9crit :
> > >      >>
> > >      >> libgcc dependency was removed *just* for this target because
> > >      >> the distros that use ppc64el doesn't have 32-bit support on i=
t.
> > >      >>
> > >      >> * configure.ac <http://configure.ac>: Add targets for
> > >     powerpc64el and skip libgcc.
> > >      >> * Makefile.am: Likewise.
> > >      >> ---
> > >      >> configure.ac <http://configure.ac> | 8 ++++++++
> > >      >>  1 file changed, 8 insertions(+)
> > >      >>
> > >      >> diff --git a/configure.ac <http://configure.ac> b/configure.a=
c
> > >     <http://configure.ac>
> > >      >> index fd8a62e..0a79fad 100644
> > >      >> --- a/configure.ac <http://configure.ac>
> > >      >> +++ b/configure.ac <http://configure.ac>
> > >      >> @@ -116,6 +116,7 @@ if test "x$with_platform" =3D x; then
> > >      >>      x86_64-*) platform=3Dpc ;;
> > >      >>      powerpc-*) platform=3Dieee1275 ;;
> > >      >>      powerpc64-*) platform=3Dieee1275 ;;
> > >      >> +    powerpc64le-*) platform=3Dieee1275 ;;
> > >      >>      sparc64-*) platform=3Dieee1275 ;;
> > >      >>      mipsel-*) platform=3Dloongson ;;
> > >      >>      mips-*) platform=3Darc ;;
> > >      >> @@ -138,6 +139,7 @@ case "$target_cpu"-"$platform" in
> > >      >>    x86_64-none) ;;
> > >      >>    x86_64-*) target_cpu=3Di386 ;;
> > >      >>    powerpc64-ieee1275) target_cpu=3Dpowerpc ;;
> > >      >> +  powerpc64le-ieee1275) target_cpu=3Dpowerpc ;;
> > >      >>  esac
> > >      >>
> > >      >>  # Check if the platform is supported, make final adjustments=
.
> > >      >> @@ -601,6 +603,12 @@ if test "x$target_cpu" =3D xi386 && test
> > >     "x$platform"
> > >      >> !=3D xemu; then
> > >      >>    TARGET_CFLAGS=3D"$TARGET_CFLAGS -march=3Di386"
> > >      >>  fi
> > >      >>
> > >      >> +if test x$target_cpu =3D xpowerpc; then
> > >      >> +  TARGET_CFLAGS=3D"$TARGET_CFLAGS -mbig-endian"
> > >      >> +  TARGET_CCASFLAGS=3D"$TARGET_CCASFLAGS -mbig-endian"
> > >      >> +  TARGET_LDFLAGS=3D"$TARGET_LDFLAGS -static -mbig-endian"
> > >      >> +fi
> > >      >> +
> > >      >>  if test "x$target_m32" =3D x1; then
> > >      >>    # Force 32-bit mode.
> > >      >>    TARGET_CFLAGS=3D"$TARGET_CFLAGS -m32"
> > >      >> --
> > >      >> 2.1.0
> > >      >>
> > >      >>
> > >      >> _______________________________________________
> > >      >> Grub-devel mailing list
> > >      >> Grub-devel@gnu.org <mailto:Grub-devel@gnu.org>
> > >      >> https://lists.gnu.org/mailman/listinfo/grub-devel
> > >      >
> > >      >
> > >      > _______________________________________________
> > >      > Grub-devel mailing list
> > >      > Grub-devel@gnu.org <mailto:Grub-devel@gnu.org>
> > >      > https://lists.gnu.org/mailman/listinfo/grub-devel
> > >      >
> > >
> > >     _______________________________________________
> > >     Grub-devel mailing list
> > >     Grub-devel@gnu.org <mailto:Grub-devel@gnu.org>
> > >     https://lists.gnu.org/mailman/listinfo/grub-devel
> > >
> > >
> > >
> > > _______________________________________________
> > > Grub-devel mailing list
> > > Grub-devel@gnu.org
> > > https://lists.gnu.org/mailman/listinfo/grub-devel
> > >
> >
> >
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--047d7bfd05b45d40630519c14a2b
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<p dir=3D"ltr">I think those flags disable only runtime libraries, not the =
code generation</p>
<div class=3D"gmail_quote">Le=C2=A030 juin 2015 20:29, &quot;Andrei Borzenk=
ov&quot; &lt;<a href=3D"mailto:arvidjaar@gmail.com">arvidjaar@gmail.com</a>=
&gt; a =C3=A9crit=C2=A0:<br type=3D"attribution"><blockquote class=3D"gmail=
_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:=
1ex">=D0=92 Tue, 30 Jun 2015 15:05:46 -0300<br>
Paulo Flabiano Smorigo &lt;<a href=3D"mailto:pfsmorigo@linux.vnet.ibm.com">=
pfsmorigo@linux.vnet.ibm.com</a>&gt; =D0=BF=D0=B8=D1=88=D0=B5=D1=82:<br>
<br>
&gt; On 2015-06-30 11:33, Vladimir &#39;phcoder&#39; Serbinenko wrote:<br>
&gt; &gt; What about clang?<br>
&gt;<br>
&gt; Not good news about clang support. This is what the toolchain team sai=
d<br>
&gt; about it:<br>
&gt;<br>
&gt; The -mbig-endian option was added around April 10th, 2014.<br>
&gt; Unfortunately, those who implemented it only implemented it for ARM an=
d<br>
&gt; one other architecture.<br>
&gt;<br>
&gt; The option is currently accepted on Power systems, but does not have a=
ny<br>
&gt; affect on the code generation for Power.<br>
&gt;<br>
&gt;<br>
&gt; So, what can we do here? Maybe add a constrain in the configure file<b=
r>
&gt; saying that it&#39;s not possible to build GRUB in a LE environment us=
ing clang.<br>
<br>
If I understand it correctly, it is possible to build for big-endian<br>
PowerPC using<br>
<br>
clang -target=3Dpowerpc<br>
<br>
but then we depend on clang being built with BE target support; and<br>
e.g. openSUSE builds it with<br>
<br>
cmake -G &quot;Ninja&quot; \<br>
=C2=A0 =C2=A0 =C2=A0 -DBUILD_SHARED_LIBS=3DOFF \<br>
=C2=A0 =C2=A0 =C2=A0 -DCMAKE_BUILD_TYPE=3DRelease \<br>
=C2=A0 =C2=A0 =C2=A0 -DLLVM_ENABLE_ASSERTIONS=3DOFF \<br>
=C2=A0 =C2=A0 =C2=A0 -DLLVM_TARGETS_TO_BUILD=3Dhost \<br>
=C2=A0 =C2=A0 =C2=A0 -DCMAKE_C_FLAGS=3D&quot;-O0&quot; \<br>
=C2=A0 =C2=A0 =C2=A0 -DCMAKE_CXX_FLAGS=3D&quot;-O0&quot; \<br>
=C2=A0 =C2=A0 =C2=A0 -DLLVM_HOST_TRIPLE=3D%{host_triple} \<br>
<br>
so as I understand on ppc64le it does not build support for any other<br>
target. Actually openSUSE does not even build clang on ppc at all.<br>
<br>
<br>
<br>
&gt; &gt;<br>
&gt; &gt; Le 30 juin 2015 16:30, &quot;Andrei Borzenkov&quot; &lt;<a href=
=3D"mailto:arvidjaar@gmail.com">arvidjaar@gmail.com</a><br>
&gt; &gt; &lt;mailto:<a href=3D"mailto:arvidjaar@gmail.com">arvidjaar@gmail=
.com</a>&gt;&gt; a =C3=A9crit :<br>
&gt; &gt;<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0On Tue, Jun 30, 2015 at 5:03 PM, Vladimir &#39=
;phcoder&#39; Serbinenko<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0&lt;<a href=3D"mailto:phcoder@gmail.com">phcod=
er@gmail.com</a> &lt;mailto:<a href=3D"mailto:phcoder@gmail.com">phcoder@gm=
ail.com</a>&gt;&gt; wrote:<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0 &gt; Which compilers support these flags? I&#=
39;m concerned of breaking<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0old compilers<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0 &gt;<br>
&gt; &gt;<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0-static and -mbig-endian are listed in gcc 2.9=
5.3 documentation for PPC.<br>
&gt; &gt;<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0 &gt; Le 30 juin 2015 14:57, &quot;Paulo Flabi=
ano Smorigo&quot;<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0 &gt; &lt;<a href=3D"mailto:pfsmorigo@linux.vn=
et.ibm.com">pfsmorigo@linux.vnet.ibm.com</a><br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0&lt;mailto:<a href=3D"mailto:pfsmorigo@linux.v=
net.ibm.com">pfsmorigo@linux.vnet.ibm.com</a>&gt;&gt; a =C3=A9crit :<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0 &gt;&gt;<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0 &gt;&gt; libgcc dependency was removed *just*=
 for this target because<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0 &gt;&gt; the distros that use ppc64el doesn&#=
39;t have 32-bit support on it.<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0 &gt;&gt;<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0 &gt;&gt; * <a href=3D"http://configure.ac" re=
l=3D"noreferrer" target=3D"_blank">configure.ac</a> &lt;<a href=3D"http://c=
onfigure.ac" rel=3D"noreferrer" target=3D"_blank">http://configure.ac</a>&g=
t;: Add targets for<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0powerpc64el and skip libgcc.<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0 &gt;&gt; * Makefile.am: Likewise.<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0 &gt;&gt; ---<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0 &gt;&gt; <a href=3D"http://configure.ac" rel=
=3D"noreferrer" target=3D"_blank">configure.ac</a> &lt;<a href=3D"http://co=
nfigure.ac" rel=3D"noreferrer" target=3D"_blank">http://configure.ac</a>&gt=
; | 8 ++++++++<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0 &gt;&gt;=C2=A0 1 file changed, 8 insertions(+=
)<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0 &gt;&gt;<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0 &gt;&gt; diff --git a/<a href=3D"http://confi=
gure.ac" rel=3D"noreferrer" target=3D"_blank">configure.ac</a> &lt;<a href=
=3D"http://configure.ac" rel=3D"noreferrer" target=3D"_blank">http://config=
ure.ac</a>&gt; b/<a href=3D"http://configure.ac" rel=3D"noreferrer" target=
=3D"_blank">configure.ac</a><br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0&lt;<a href=3D"http://configure.ac" rel=3D"nor=
eferrer" target=3D"_blank">http://configure.ac</a>&gt;<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0 &gt;&gt; index fd8a62e..0a79fad 100644<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0 &gt;&gt; --- a/<a href=3D"http://configure.ac=
" rel=3D"noreferrer" target=3D"_blank">configure.ac</a> &lt;<a href=3D"http=
://configure.ac" rel=3D"noreferrer" target=3D"_blank">http://configure.ac</=
a>&gt;<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0 &gt;&gt; +++ b/<a href=3D"http://configure.ac=
" rel=3D"noreferrer" target=3D"_blank">configure.ac</a> &lt;<a href=3D"http=
://configure.ac" rel=3D"noreferrer" target=3D"_blank">http://configure.ac</=
a>&gt;<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0 &gt;&gt; @@ -116,6 +116,7 @@ if test &quot;x$=
with_platform&quot; =3D x; then<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0 &gt;&gt;=C2=A0 =C2=A0 =C2=A0 x86_64-*) platfo=
rm=3Dpc ;;<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0 &gt;&gt;=C2=A0 =C2=A0 =C2=A0 powerpc-*) platf=
orm=3Dieee1275 ;;<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0 &gt;&gt;=C2=A0 =C2=A0 =C2=A0 powerpc64-*) pla=
tform=3Dieee1275 ;;<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0 &gt;&gt; +=C2=A0 =C2=A0 powerpc64le-*) platfo=
rm=3Dieee1275 ;;<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0 &gt;&gt;=C2=A0 =C2=A0 =C2=A0 sparc64-*) platf=
orm=3Dieee1275 ;;<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0 &gt;&gt;=C2=A0 =C2=A0 =C2=A0 mipsel-*) platfo=
rm=3Dloongson ;;<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0 &gt;&gt;=C2=A0 =C2=A0 =C2=A0 mips-*) platform=
=3Darc ;;<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0 &gt;&gt; @@ -138,6 +139,7 @@ case &quot;$targ=
et_cpu&quot;-&quot;$platform&quot; in<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0 &gt;&gt;=C2=A0 =C2=A0 x86_64-none) ;;<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0 &gt;&gt;=C2=A0 =C2=A0 x86_64-*) target_cpu=3D=
i386 ;;<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0 &gt;&gt;=C2=A0 =C2=A0 powerpc64-ieee1275) tar=
get_cpu=3Dpowerpc ;;<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0 &gt;&gt; +=C2=A0 powerpc64le-ieee1275) target=
_cpu=3Dpowerpc ;;<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0 &gt;&gt;=C2=A0 esac<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0 &gt;&gt;<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0 &gt;&gt;=C2=A0 # Check if the platform is sup=
ported, make final adjustments.<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0 &gt;&gt; @@ -601,6 +603,12 @@ if test &quot;x=
$target_cpu&quot; =3D xi386 &amp;&amp; test<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0&quot;x$platform&quot;<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0 &gt;&gt; !=3D xemu; then<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0 &gt;&gt;=C2=A0 =C2=A0 TARGET_CFLAGS=3D&quot;$=
TARGET_CFLAGS -march=3Di386&quot;<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0 &gt;&gt;=C2=A0 fi<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0 &gt;&gt;<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0 &gt;&gt; +if test x$target_cpu =3D xpowerpc; =
then<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0 &gt;&gt; +=C2=A0 TARGET_CFLAGS=3D&quot;$TARGE=
T_CFLAGS -mbig-endian&quot;<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0 &gt;&gt; +=C2=A0 TARGET_CCASFLAGS=3D&quot;$TA=
RGET_CCASFLAGS -mbig-endian&quot;<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0 &gt;&gt; +=C2=A0 TARGET_LDFLAGS=3D&quot;$TARG=
ET_LDFLAGS -static -mbig-endian&quot;<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0 &gt;&gt; +fi<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0 &gt;&gt; +<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0 &gt;&gt;=C2=A0 if test &quot;x$target_m32&quo=
t; =3D x1; then<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0 &gt;&gt;=C2=A0 =C2=A0 # Force 32-bit mode.<br=
>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0 &gt;&gt;=C2=A0 =C2=A0 TARGET_CFLAGS=3D&quot;$=
TARGET_CFLAGS -m32&quot;<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0 &gt;&gt; --<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0 &gt;&gt; 2.1.0<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0 &gt;&gt;<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0 &gt;&gt;<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0 &gt;&gt; ____________________________________=
___________<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0 &gt;&gt; Grub-devel mailing list<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0 &gt;&gt; <a href=3D"mailto:Grub-devel@gnu.org=
">Grub-devel@gnu.org</a> &lt;mailto:<a href=3D"mailto:Grub-devel@gnu.org">G=
rub-devel@gnu.org</a>&gt;<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0 &gt;&gt; <a href=3D"https://lists.gnu.org/mai=
lman/listinfo/grub-devel" rel=3D"noreferrer" target=3D"_blank">https://list=
s.gnu.org/mailman/listinfo/grub-devel</a><br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0 &gt;<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0 &gt;<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0 &gt; ________________________________________=
_______<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0 &gt; Grub-devel mailing list<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0 &gt; <a href=3D"mailto:Grub-devel@gnu.org">Gr=
ub-devel@gnu.org</a> &lt;mailto:<a href=3D"mailto:Grub-devel@gnu.org">Grub-=
devel@gnu.org</a>&gt;<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0 &gt; <a href=3D"https://lists.gnu.org/mailman=
/listinfo/grub-devel" rel=3D"noreferrer" target=3D"_blank">https://lists.gn=
u.org/mailman/listinfo/grub-devel</a><br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0 &gt;<br>
&gt; &gt;<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0______________________________________________=
_<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0Grub-devel mailing list<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0<a href=3D"mailto:Grub-devel@gnu.org">Grub-dev=
el@gnu.org</a> &lt;mailto:<a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@=
gnu.org</a>&gt;<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0<a href=3D"https://lists.gnu.org/mailman/listi=
nfo/grub-devel" rel=3D"noreferrer" target=3D"_blank">https://lists.gnu.org/=
mailman/listinfo/grub-devel</a><br>
&gt; &gt;<br>
&gt; &gt;<br>
&gt; &gt;<br>
&gt; &gt; _______________________________________________<br>
&gt; &gt; Grub-devel mailing list<br>
&gt; &gt; <a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
&gt; &gt; <a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=
=3D"noreferrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/gr=
ub-devel</a><br>
&gt; &gt;<br>
&gt;<br>
&gt;<br>
<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/grub-devel</=
a><br>
</blockquote></div>

--047d7bfd05b45d40630519c14a2b--

