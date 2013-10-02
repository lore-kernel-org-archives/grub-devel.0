Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VRUWF-0001ZM-A4
	for mharc-grub-devel@gnu.org; Wed, 02 Oct 2013 18:03:43 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:35237)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <mattroisang@gmail.com>) id 1VRUWB-0001Yz-T9
	for grub-devel@gnu.org; Wed, 02 Oct 2013 18:03:41 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <mattroisang@gmail.com>) id 1VRUWA-0001gf-As
	for grub-devel@gnu.org; Wed, 02 Oct 2013 18:03:39 -0400
Received: from mail-oa0-x230.google.com ([2607:f8b0:4003:c02::230]:49926)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <mattroisang@gmail.com>) id 1VRUWA-0001gX-3E
	for grub-devel@gnu.org; Wed, 02 Oct 2013 18:03:38 -0400
Received: by mail-oa0-f48.google.com with SMTP id m6so1492706oag.35
	for <grub-devel@gnu.org>; Wed, 02 Oct 2013 15:03:37 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type; bh=EGHSFfIecT/1Dcj/jX1FSY7t1Xvng0r7wvvj1mQUDKc=;
	b=GSye+KjtqA15RGcwlTyQk+4+CWQ7FpjQPi2ACN9McGFul4dMWlV6nQw7b5H4Bf86dM
	sbnL28PTnIIAqmFP5J8iOaANB8McZVvNcjlgP/KvqnkIMo47VbTdY/3Pwq+fgClKEUw1
	u2lS4piBYHTg+D/xO4vdCYnAdR/J8m90zjV/64sqqFw7zZQc7eZlRqVbikBVFX2eIWss
	AXo6kTUYAsrpjrtuWMJxNUKyOznR6IduDk4n6ueYLmLzslXjmuW3eLrdOQMOAIsDKCm6
	6uFChri8mTbWs3z7isOb/Tnn+03gafx651ZynKcd6c0V818pXTELiJCnZCaziaXZ4bpU
	neuw==
MIME-Version: 1.0
X-Received: by 10.60.138.136 with SMTP id qq8mr6047oeb.59.1380751416861; Wed,
	02 Oct 2013 15:03:36 -0700 (PDT)
Received: by 10.60.97.164 with HTTP; Wed, 2 Oct 2013 15:03:36 -0700 (PDT)
In-Reply-To: <5243E3DC.8090507@gmail.com>
References: <CACixeCgZ2Ke_xZkyrUsqSxxWA2L6MEAdnhiwihzcfk8p6n0SSw@mail.gmail.com>
	<5243E3DC.8090507@gmail.com>
Date: Wed, 2 Oct 2013 15:03:36 -0700
Message-ID: <CAA0a8nWaUad-4-KRRr4i3ugfqLGkaQO3ErfAfPQGqmubAnN8bA@mail.gmail.com>
Subject: Re: How to develop and integrate brand new module into GRUB2?
From: Mat Troi <mattroisang@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=047d7b41ccf8b9a93004e7c93d42
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:4003:c02::230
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
X-List-Received-Date: Wed, 02 Oct 2013 22:03:41 -0000

--047d7b41ccf8b9a93004e7c93d42
Content-Type: text/plain; charset=ISO-8859-7
Content-Transfer-Encoding: quoted-printable

Hi Vijayakumar Venganti,

Sorry I overlooked your email last week :-(  I had the same question before
and below is how I got it to work.  You need to regenerate Makefile.in file
in your grub-core folder.  First, you need to modify Makefile.core.am to
include your new module; to see how to do this, search in
Makefile.core.amfor "hello" module.  You also need to modify
Makefile.core.def; again to
see how to do this, search in Makefile.core.def for "hello" module.  On
another machine (will be referred to as machine B), you need to install
m4-1.4.6 at ftp://ftp.gnu.org/gnu/m4/, install autoconf-2.64, install
automake-1.11.2.  Make sure your $PATH points to the stuff you just
installed.  Then in your grub2 directory there should be a file named
autogen.sh. Copy autogen.sh and tries to run it on machine B.  There will
be warnings/errors for missing files, depending on the warnings/errors copy
files from grub2 folder over to machine B.  After autogen.sh runs
successfully, copy Makefile.in back to your work environment and from there
run your normal build.

I hope this helps,
Mat Troi



On Thu, Sep 26, 2013 at 12:35 AM, Vladimir '=F6-coder/phcoder' Serbinenko <
phcoder@gmail.com> wrote:

> On 26.09.2013 09:28, Vijayakumar Venganti wrote:
> > Dear Friends,
> >
> > I need to develop a new module and integrate into GRUB2. I already have
> > the code written, my question is how to integrate the code into the
> > existing GRUB2 build system so that the code gets built when make is
> > entered at GRUB2's top level directory?
> >
> > My module is located at <Working
> > directory>/grub2/grub-core*/testmodule/Makefile*
> > So, I want to run the Makefile inside testmodule and integrate that
> > module into GRUB2.
> > Any help is greatly appreciated..
> >
> Do not create your own Makefile. Look at grub-conf/Makefile.core.def
> >
> > Thanks,
> > Vijay
> >
> >
> > _______________________________________________
> > Grub-devel mailing list
> > Grub-devel@gnu.org
> > https://lists.gnu.org/mailman/listinfo/grub-devel
> >
>
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>
>

--047d7b41ccf8b9a93004e7c93d42
Content-Type: text/html; charset=ISO-8859-7
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div><div><span name=3D"Vijayakumar Venganti" class=3D"">H=
i </span><span name=3D"Vijayakumar Venganti" class=3D"">Vijayakumar Vengant=
i,<br><br></span></div><span name=3D"Vijayakumar Venganti" class=3D"">Sorry=
 I overlooked your email last week :-(=A0 I had the same question before an=
d below is how I got it to work.</span><span name=3D"Vijayakumar Venganti" =
class=3D"">=A0 You need to regenerate Makefile.in file in your grub-core fo=
lder.=A0 First, you need to modify <a href=3D"http://Makefile.core.am">Make=
file.core.am</a> to include your new module; to see how to do this, search =
in <a href=3D"http://Makefile.core.am">Makefile.core.am</a> for &quot;hello=
&quot; module.=A0 You also need to modify Makefile.core.def; again to see h=
ow to do this, search in Makefile.core.def for &quot;hello&quot; module.=A0=
 On another machine (will be referred to as machine B), you need to install=
 m4-1.4.6 at <a href=3D"ftp://ftp.gnu.org/gnu/m4/">ftp://ftp.gnu.org/gnu/m4=
/</a>, install autoconf-2.64, install automake-1.11.2.=A0 Make sure your $P=
ATH points to the stuff you just installed.=A0 Then </span><span name=3D"Vi=
jayakumar Venganti" class=3D"">in your grub2 directory there should be a fi=
le named autogen.sh. </span>Copy autogen.sh and tries to run it on machine =
B.=A0 There will be warnings/errors for missing files, depending on the war=
nings/errors copy files from grub2 folder over to machine B.=A0 After autog=
en.sh runs successfully, copy Makefile.in back to your work environment and=
 from there run your normal build.<br>
<br></div><div>I hope this helps,<br></div><div>Mat Troi<br></div><div><spa=
n name=3D"Vijayakumar Venganti" class=3D""><br></span></div></div><div clas=
s=3D"gmail_extra"><br><br><div class=3D"gmail_quote">On Thu, Sep 26, 2013 a=
t 12:35 AM, Vladimir &#39;=F6-coder/phcoder&#39; Serbinenko <span dir=3D"lt=
r">&lt;<a href=3D"mailto:phcoder@gmail.com" target=3D"_blank">phcoder@gmail=
.com</a>&gt;</span> wrote:<br>
<blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1p=
x #ccc solid;padding-left:1ex"><div class=3D"im">On <a href=3D"tel:26.09.20=
13%2009" value=3D"+12609201309">26.09.2013 09</a>:28, Vijayakumar Venganti =
wrote:<br>

&gt; Dear Friends,<br>
&gt;<br>
&gt; I need to develop a new module and integrate into GRUB2. I already hav=
e<br>
&gt; the code written, my question is how to integrate the code into the<br=
>
&gt; existing GRUB2 build system so that the code gets built when make is<b=
r>
&gt; entered at GRUB2&#39;s top level directory?<br>
&gt;<br>
&gt; My module is located at &lt;Working<br>
</div>&gt; directory&gt;/grub2/grub-core*/testmodule/Makefile*<br>
<div class=3D"im">&gt; So, I want to run the Makefile inside testmodule and=
 integrate that<br>
&gt; module into GRUB2.<br>
&gt; Any help is greatly appreciated..<br>
&gt;<br>
</div>Do not create your own Makefile. Look at grub-conf/Makefile.core.def<=
br>
&gt;<br>
&gt; Thanks,<br>
&gt; Vijay<br>
&gt;<br>
&gt;<br>
&gt; _______________________________________________<br>
&gt; Grub-devel mailing list<br>
&gt; <a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
&gt; <a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" target=
=3D"_blank">https://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
&gt;<br>
<br>
<br>
<br>_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" target=3D"_bl=
ank">https://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
<br></blockquote></div><br></div>

--047d7b41ccf8b9a93004e7c93d42--

