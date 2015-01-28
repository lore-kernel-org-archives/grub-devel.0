Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1YGYSr-0002JC-7G
	for mharc-grub-devel@gnu.org; Wed, 28 Jan 2015 14:39:49 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:54183)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1YGYSo-0002If-9v
	for grub-devel@gnu.org; Wed, 28 Jan 2015 14:39:47 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1YGYSm-0007Xd-Rq
	for grub-devel@gnu.org; Wed, 28 Jan 2015 14:39:46 -0500
Received: from mail-wg0-x22c.google.com ([2a00:1450:400c:c00::22c]:46823)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1YGYSm-0007XE-HG
	for grub-devel@gnu.org; Wed, 28 Jan 2015 14:39:44 -0500
Received: by mail-wg0-f44.google.com with SMTP id z12so22594708wgg.3
	for <grub-devel@gnu.org>; Wed, 28 Jan 2015 11:39:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:cc:content-type;
	bh=FmnaLloUUhPSu0GfTOej2fcvEbMSchyCyTDgVg9olRA=;
	b=mwZODJU86Xj7i7oBd5U+ldz1sCOfTIHlNmL6Xu5pYV1yQA3rsT43m1t0M+K8nJpKGi
	k6qL3/1G1v0lLLAqmRbZITJ588MdUKwky2I1J98maSUTXYx7tCh2k1G1Dwd6dffMhjBz
	VjCx4y3TcOXjvcVCTSLVwSAz4Zh85FE47RC7qMJ7qLY5bUqB/982O6IUkQAWu1Tb7ovp
	j3Tpx8lJ03mV2YIHdRPY1BawpqB1Z6nO2trv5eg0O0z6Q68ozZVckW0UBhJ+LBkqdDTz
	E6G77JC4+IAmc+iPtHPXxvc7ejrDImdMcJL1Zjfb1KfTRNCBiC8eS/wwtJJ7qKcQnFY3
	yliQ==
MIME-Version: 1.0
X-Received: by 10.194.234.40 with SMTP id ub8mr11184468wjc.100.1422473983308; 
	Wed, 28 Jan 2015 11:39:43 -0800 (PST)
Received: by 10.27.86.40 with HTTP; Wed, 28 Jan 2015 11:39:43 -0800 (PST)
Received: by 10.27.86.40 with HTTP; Wed, 28 Jan 2015 11:39:43 -0800 (PST)
In-Reply-To: <20150128193624.GH4278@bivouac.eciton.net>
References: <20150128183359.GG4278@bivouac.eciton.net>
	<20150128215856.4bc94ca7@opensuse.site>
	<20150128193624.GH4278@bivouac.eciton.net>
Date: Wed, 28 Jan 2015 20:39:43 +0100
Message-ID: <CAEaD8JM3jswbAPiAGfm0EdOF7tcY-TSUOjybt8nToerm5tqiBg@mail.gmail.com>
Subject: Re: commit 3661261f breaks arm64
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=089e01493c7c7a38ff050dbb8859
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c00::22c
Cc: Andrey Borzenkov <arvidjaar@gmail.com>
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
X-List-Received-Date: Wed, 28 Jan 2015 19:39:47 -0000

--089e01493c7c7a38ff050dbb8859
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Le 2015-01-28 20:37, "Leif Lindholm" <leif.lindholm@linaro.org> a =C3=A9cri=
t :
>
> On Wed, Jan 28, 2015 at 09:58:56PM +0300, Andrei Borzenkov wrote:
> > =D0=92 Wed, 28 Jan 2015 18:33:59 +0000
> > Leif Lindholm <leif.lindholm@linaro.org> =D0=BF=D0=B8=D1=88=D0=B5=D1=82=
:
> >
> > > commit 3661261fe17a8fe19681073889b5b36ec1ee823d,
> > > "Always add -msoft-float to avoid compiler generating float
> > > arithmetics." breaks the arm64 build.
> > >
> > > -msoft-float is not a valid command line option for aarch64 (as far a=
s
> > > I can see, it is technically a target-specific option which just
> > > happens to exist for most targets - including arm).
> > >
> > > This setting will need to be conditionalised somehow.
> > > An option that works for arm64 is -march=3Darmv8-a+nofp+nosimd.
> > >
> > > Would something like this be an acceptable workaround?:
> > >
> > > diff --git a/configure.ac b/configure.ac
> > > index a3bca06..c99e1ea 100644
> > > --- a/configure.ac
> > > +++ b/configure.ac
> > > @@ -678,7 +678,11 @@ fi
> > >  # that floats are a good fit to run instead of what's written in the
> > >  # code.
> > >  # Given that floating point unit is disabled (if present to begin
> > >  # with)
> > >  # when GRUB is running which may result in various hard crashes.
> > > -TARGET_CFLAGS=3D"$TARGET_CFLAGS -msoft-float"
> > > +if ( test "x$target_cpu" =3D xarm64 ); then
> >
> > Why subshell?
>
> Brainless cargo culting to look similar to the preceding $target_cpu
> checker, which actually does something relevant with its subshell.
>
> If I drop that, is that an acceptable fix?
Yes.
I probably should define guidelines for platform-specific options and clean
up existing inconsistencies but it's low priority.
> > > +  TARGET_CFLAGS=3D"$TARGET_CFLAGS -march=3Darmv8-a+nofp+nosimd"
> > > +else
> > > +  TARGET_CFLAGS=3D"$TARGET_CFLAGS -msoft-float"
> > > +fi
> > >
> > >  # By default, GCC 4.4 generates .eh_frame sections containing unwind
> > >  # information in some cases where it previously did not. GRUB doesn'=
t
> > >  # need
> > >
> > > /
> > >     Leif
> > >
> > > _______________________________________________
> > > Grub-devel mailing list
> > > Grub-devel@gnu.org
> > > https://lists.gnu.org/mailman/listinfo/grub-devel
> >
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel

--089e01493c7c7a38ff050dbb8859
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<p dir=3D"ltr"><br>
Le 2015-01-28 20:37, &quot;Leif Lindholm&quot; &lt;<a href=3D"mailto:leif.l=
indholm@linaro.org">leif.lindholm@linaro.org</a>&gt; a =C3=A9crit :<br>
&gt;<br>
&gt; On Wed, Jan 28, 2015 at 09:58:56PM +0300, Andrei Borzenkov wrote:<br>
&gt; &gt; =D0=92 Wed, 28 Jan 2015 18:33:59 +0000<br>
&gt; &gt; Leif Lindholm &lt;<a href=3D"mailto:leif.lindholm@linaro.org">lei=
f.lindholm@linaro.org</a>&gt; =D0=BF=D0=B8=D1=88=D0=B5=D1=82:<br>
&gt; &gt;<br>
&gt; &gt; &gt; commit 3661261fe17a8fe19681073889b5b36ec1ee823d,<br>
&gt; &gt; &gt; &quot;Always add -msoft-float to avoid compiler generating f=
loat<br>
&gt; &gt; &gt; arithmetics.&quot; breaks the arm64 build.<br>
&gt; &gt; &gt;<br>
&gt; &gt; &gt; -msoft-float is not a valid command line option for aarch64 =
(as far as<br>
&gt; &gt; &gt; I can see, it is technically a target-specific option which =
just<br>
&gt; &gt; &gt; happens to exist for most targets - including arm).<br>
&gt; &gt; &gt;<br>
&gt; &gt; &gt; This setting will need to be conditionalised somehow.<br>
&gt; &gt; &gt; An option that works for arm64 is -march=3Darmv8-a+nofp+nosi=
md.<br>
&gt; &gt; &gt;<br>
&gt; &gt; &gt; Would something like this be an acceptable workaround?:<br>
&gt; &gt; &gt;<br>
&gt; &gt; &gt; diff --git a/<a href=3D"http://configure.ac">configure.ac</a=
> b/<a href=3D"http://configure.ac">configure.ac</a><br>
&gt; &gt; &gt; index a3bca06..c99e1ea 100644<br>
&gt; &gt; &gt; --- a/<a href=3D"http://configure.ac">configure.ac</a><br>
&gt; &gt; &gt; +++ b/<a href=3D"http://configure.ac">configure.ac</a><br>
&gt; &gt; &gt; @@ -678,7 +678,11 @@ fi<br>
&gt; &gt; &gt;=C2=A0 # that floats are a good fit to run instead of what&#3=
9;s written in the<br>
&gt; &gt; &gt;=C2=A0 # code.<br>
&gt; &gt; &gt;=C2=A0 # Given that floating point unit is disabled (if prese=
nt to begin<br>
&gt; &gt; &gt;=C2=A0 # with)<br>
&gt; &gt; &gt;=C2=A0 # when GRUB is running which may result in various har=
d crashes.<br>
&gt; &gt; &gt; -TARGET_CFLAGS=3D&quot;$TARGET_CFLAGS -msoft-float&quot;<br>
&gt; &gt; &gt; +if ( test &quot;x$target_cpu&quot; =3D xarm64 ); then<br>
&gt; &gt;<br>
&gt; &gt; Why subshell?<br>
&gt;<br>
&gt; Brainless cargo culting to look similar to the preceding $target_cpu<b=
r>
&gt; checker, which actually does something relevant with its subshell.<br>
&gt;<br>
&gt; If I drop that, is that an acceptable fix?<br>
Yes.<br>
I probably should define guidelines for platform-specific options and clean=
 up existing inconsistencies but it&#39;s low priority.<br>
&gt; &gt; &gt; +=C2=A0 TARGET_CFLAGS=3D&quot;$TARGET_CFLAGS -march=3Darmv8-=
a+nofp+nosimd&quot;<br>
&gt; &gt; &gt; +else<br>
&gt; &gt; &gt; +=C2=A0 TARGET_CFLAGS=3D&quot;$TARGET_CFLAGS -msoft-float&qu=
ot;<br>
&gt; &gt; &gt; +fi<br>
&gt; &gt; &gt;<br>
&gt; &gt; &gt;=C2=A0 # By default, GCC 4.4 generates .eh_frame sections con=
taining unwind<br>
&gt; &gt; &gt;=C2=A0 # information in some cases where it previously did no=
t. GRUB doesn&#39;t<br>
&gt; &gt; &gt;=C2=A0 # need<br>
&gt; &gt; &gt;<br>
&gt; &gt; &gt; /<br>
&gt; &gt; &gt;=C2=A0 =C2=A0 =C2=A0Leif<br>
&gt; &gt; &gt;<br>
&gt; &gt; &gt; _______________________________________________<br>
&gt; &gt; &gt; Grub-devel mailing list<br>
&gt; &gt; &gt; <a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a>=
<br>
&gt; &gt; &gt; <a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel=
">https://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
&gt; &gt;<br>
&gt;<br>
&gt; _______________________________________________<br>
&gt; Grub-devel mailing list<br>
&gt; <a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
&gt; <a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel">https://=
lists.gnu.org/mailman/listinfo/grub-devel</a><br>
</p>

--089e01493c7c7a38ff050dbb8859--

