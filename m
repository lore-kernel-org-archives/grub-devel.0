Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1XkGa3-0004CV-4s
	for mharc-grub-devel@gnu.org; Fri, 31 Oct 2014 14:05:47 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:60838)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <mattroisang@gmail.com>) id 1XkGa0-00045x-7L
	for grub-devel@gnu.org; Fri, 31 Oct 2014 14:05:45 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <mattroisang@gmail.com>) id 1XkGZz-0005cg-BE
	for grub-devel@gnu.org; Fri, 31 Oct 2014 14:05:44 -0400
Received: from mail-oi0-x22b.google.com ([2607:f8b0:4003:c06::22b]:64135)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <mattroisang@gmail.com>) id 1XkGZz-0005cY-7e
	for grub-devel@gnu.org; Fri, 31 Oct 2014 14:05:43 -0400
Received: by mail-oi0-f43.google.com with SMTP id e131so6066406oig.30
	for <grub-devel@gnu.org>; Fri, 31 Oct 2014 11:05:42 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:cc:content-type;
	bh=uw0cxJ1c440JLmgSNrZpEULaCpgerR5KIPgvGfcJ8zc=;
	b=LQhY1aPy0ylSHhtGVcFz78nTqN3fddqhDAInqgN/oXYEgUZaa+crR81EWfNuJuyJe5
	figVRu5WmLWs/OiA1GRw+uVPspwS84k2ZLvwdmPiptEDk9awCEoC3tRWueWawlbFx7fB
	n1ZeJ/sNQefKLCa/mPrP2Y0QSdJZCxUncPHHy6TXRhUkeglrs19m2h/TMRldt6RKoCGR
	UKwEhY2Qs5d5EkFbQ4QGUie3en3qqQKnRpMb8BE18Vxba93WjSl6CurbY+5+RqCAfb+Y
	dRtN38cWq7h1Zkl/kotVCgV6UlknzhL9ZdP8leNlKG6kmZp5L2HvTGONtMEXIEVBI7KB
	ZpvQ==
MIME-Version: 1.0
X-Received: by 10.202.96.10 with SMTP id u10mr20534299oib.28.1414778742072;
	Fri, 31 Oct 2014 11:05:42 -0700 (PDT)
Received: by 10.182.171.74 with HTTP; Fri, 31 Oct 2014 11:05:42 -0700 (PDT)
In-Reply-To: <20141029213053.026b265d@opensuse.site>
References: <CAA0a8nUr9fVxDR4jK3o-5H5yrtt1UKCmV39iLnB86SDQQAmfSw@mail.gmail.com>
	<20141029213053.026b265d@opensuse.site>
Date: Fri, 31 Oct 2014 11:05:42 -0700
Message-ID: <CAA0a8nV+gagsCPU97OSGgvjzPLq9Ud-J1UWuWoByr8OwWkO1qw@mail.gmail.com>
Subject: Re: Error when building module with efi's "grub_efi_get_variable"
	function
From: Mat Troi <mattroisang@gmail.com>
To: Andrei Borzenkov <arvidjaar@gmail.com>
Content-Type: multipart/alternative; boundary=001a113d5cca5b6cb10506bbd87c
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:4003:c06::22b
Cc: The development of GNU GRUB <grub-devel@gnu.org>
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
X-List-Received-Date: Fri, 31 Oct 2014 18:05:45 -0000

--001a113d5cca5b6cb10506bbd87c
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Yes.   It works now by adding 'enable=3Defi' to Makefile.core.def and rerun
autogen.sh
module =3D {
  name =3D mymod;
  common =3D net/mymod.c;
  enable =3D efi;
};

On Wed, Oct 29, 2014 at 11:30 AM, Andrei Borzenkov <arvidjaar@gmail.com>
wrote:

> =D0=92 Tue, 28 Oct 2014 18:43:52 -0700
> Mat Troi <mattroisang@gmail.com> =D0=BF=D0=B8=D1=88=D0=B5=D1=82:
>
> > Hi,
> >
> > This is my Makefile.core.def:
> > ...
> > ...
> > module =3D {
> >   name =3D mymod;
> >   common =3D net/mymod.c;
> > };
> > ...
> > ...
> >
> > When I tried to build I get:
> > mv syminfo.lst.new syminfo.lst
> > cat syminfo.lst | sort | gawk -f
> > /build/boot_project/src/grub/grub2/grub-core/genmoddep.awk >
> > moddep.lst || (rm -f moddep.lst; exit 1)
> > grub_efi_get_variable in mymod is not defined
> > make[5]: *** [moddep.lst] Error 1
> >
> > mymod.c has "#include <grub/efi/efi.h>" and tries to use
> > "grub_efi_get_variable" function.  I see that in syminfo.lst
> > > more syminfo.lst
> > ...
> > undefined mymod grub_efi_get_variable
> > ...
> >
> > Can someone shed a light on the error and how to fix?
> >
>
> Do you build for EFI platform?
>
> > Thanks,
> > Matt
> >
> > _______________________________________________
> > Grub-devel mailing list
> > Grub-devel@gnu.org
> > https://lists.gnu.org/mailman/listinfo/grub-devel
>
>

--001a113d5cca5b6cb10506bbd87c
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div>Yes.=C2=A0=C2=A0 It works now by adding &#39;enable=
=3Defi&#39; to Makefile.core.def and rerun autogen.sh<br>module =3D {<br>
=C2=A0 name =3D mymod;<br>
=C2=A0 common =3D net/mymod.c;<br></div>=C2=A0 enable =3D efi;<br><div>
};<br></div></div><div class=3D"gmail_extra"><br><div class=3D"gmail_quote"=
>On Wed, Oct 29, 2014 at 11:30 AM, Andrei Borzenkov <span dir=3D"ltr">&lt;<=
a href=3D"mailto:arvidjaar@gmail.com" target=3D"_blank">arvidjaar@gmail.com=
</a>&gt;</span> wrote:<br><blockquote class=3D"gmail_quote" style=3D"margin=
:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">=D0=92 Tue, 28 Oct=
 2014 18:43:52 -0700<br>
Mat Troi &lt;<a href=3D"mailto:mattroisang@gmail.com">mattroisang@gmail.com=
</a>&gt; =D0=BF=D0=B8=D1=88=D0=B5=D1=82:<br>
<div><div class=3D"h5"><br>
&gt; Hi,<br>
&gt;<br>
&gt; This is my Makefile.core.def:<br>
&gt; ...<br>
&gt; ...<br>
&gt; module =3D {<br>
&gt;=C2=A0 =C2=A0name =3D mymod;<br>
&gt;=C2=A0 =C2=A0common =3D net/mymod.c;<br>
&gt; };<br>
&gt; ...<br>
&gt; ...<br>
&gt;<br>
&gt; When I tried to build I get:<br>
&gt; mv syminfo.lst.new syminfo.lst<br>
&gt; cat syminfo.lst | sort | gawk -f<br>
&gt; /build/boot_project/src/grub/grub2/grub-core/genmoddep.awk &gt;<br>
&gt; moddep.lst || (rm -f moddep.lst; exit 1)<br>
&gt; grub_efi_get_variable in mymod is not defined<br>
&gt; make[5]: *** [moddep.lst] Error 1<br>
&gt;<br>
&gt; mymod.c has &quot;#include &lt;grub/efi/efi.h&gt;&quot; and tries to u=
se<br>
&gt; &quot;grub_efi_get_variable&quot; function.=C2=A0 I see that in syminf=
o.lst<br>
&gt; &gt; more syminfo.lst<br>
&gt; ...<br>
&gt; undefined mymod grub_efi_get_variable<br>
&gt; ...<br>
&gt;<br>
&gt; Can someone shed a light on the error and how to fix?<br>
&gt;<br>
<br>
</div></div>Do you build for EFI platform?<br>
<br>
&gt; Thanks,<br>
&gt; Matt<br>
&gt;<br>
&gt; _______________________________________________<br>
&gt; Grub-devel mailing list<br>
&gt; <a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
&gt; <a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" target=
=3D"_blank">https://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
<br>
</blockquote></div><br></div>

--001a113d5cca5b6cb10506bbd87c--

