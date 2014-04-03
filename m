Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1WVpOC-00049Z-Sh
	for mharc-grub-devel@gnu.org; Thu, 03 Apr 2014 17:41:36 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:43945)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1WVpO6-000486-Bw
	for grub-devel@gnu.org; Thu, 03 Apr 2014 17:41:34 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1WVpO3-0005bm-Dc
	for grub-devel@gnu.org; Thu, 03 Apr 2014 17:41:30 -0400
Received: from mail-yk0-x229.google.com ([2607:f8b0:4002:c07::229]:44679)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1WVpO3-0005b4-7j
	for grub-devel@gnu.org; Thu, 03 Apr 2014 17:41:27 -0400
Received: by mail-yk0-f169.google.com with SMTP id 142so2187241ykq.28
	for <grub-devel@gnu.org>; Thu, 03 Apr 2014 14:41:26 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type; bh=KolpddFY+NxQ2tmpdt48myu6Fx34f2GdUk7RYn2MNps=;
	b=RiRMg3Y7mJLu92Bj0BqJ6ZfTj1uIOpH791OEBWGxhxVbMu4q/eWNVQ6dWg4mU9ZtzG
	HY6n4otWM29T/42uQbHuO9xSL9H2j+kuaSIxJlm/zZq7go2Gtb0riRIr6LiUS3xL38Ix
	REtJnH4R31cmMZOKd/OzrRFgOVkiHTwKNhOooIrASFd3YlJjf+zoH0MwSmpOhBAlqlQq
	UEoG7E2zJcvHC9CTbV6onKepu9X5FGtpqRuCCQAtO3ukXc83zsep6XaYszaaiEM9tBYt
	hQ47WgcDcAeJX7HzBBdYGr4vPGfbWrx4P+M6RqSBfCLl3LZ6UaGcy9+x5m6Y3IKYwY/w
	w8JQ==
MIME-Version: 1.0
X-Received: by 10.236.20.194 with SMTP id p42mr9696583yhp.56.1396561286453;
	Thu, 03 Apr 2014 14:41:26 -0700 (PDT)
Received: by 10.170.65.84 with HTTP; Thu, 3 Apr 2014 14:41:26 -0700 (PDT)
Received: by 10.170.65.84 with HTTP; Thu, 3 Apr 2014 14:41:26 -0700 (PDT)
In-Reply-To: <20140403203222.GO29218@ram.oc3035372033.ibm.com>
References: <1393439482-20341-1-git-send-email-linuxram@us.ibm.com>
	<1393439482-20341-22-git-send-email-linuxram@us.ibm.com>
	<20140401214945.209b4894@opensuse.site>
	<533B1FF2.9040503@gmail.com>
	<20140403173336.GA16534@ram.oc3035372033.ibm.com>
	<20140403215356.1b953172@opensuse.site>
	<20140403183705.GK29218@ram.oc3035372033.ibm.com>
	<20140403230329.06d61900@opensuse.site>
	<20140403192657.GM29218@ram.oc3035372033.ibm.com>
	<20140403235446.2c69a649@opensuse.site>
	<20140403203222.GO29218@ram.oc3035372033.ibm.com>
Date: Thu, 3 Apr 2014 23:41:26 +0200
Message-ID: <CAEaD8JOmknzqThCHEBO7q2YsJ1YuTd1vbnLDtJTgVOk0N59G7A@mail.gmail.com>
Subject: Re: [RFC PATCH 21/23] powerpc64 is not necessarily BigEndian anymore!
	:)
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=001a11c21a8662e01204f62a43f3
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:4002:c07::229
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
X-List-Received-Date: Thu, 03 Apr 2014 21:41:34 -0000

--001a11c21a8662e01204f62a43f3
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 3 Apr 2014 22:33, "Ram Pai" <linuxram@us.ibm.com> wrote:
>
> On Thu, Apr 03, 2014 at 11:54:46PM +0400, Andrey Borzenkov wrote:
> > =D0=92 Thu, 3 Apr 2014 12:26:57 -0700
> > Ram Pai <linuxram@us.ibm.com> =D0=BF=D0=B8=D1=88=D0=B5=D1=82:
> >
> > > > > >
> > > > > > > Well. that is the issue.  Various distros have varied support
for
> > > > > > > cross-compilation (multi-arch support). If the distro does no=
t
> > > > > > > have 32bit BE libraries natively installed (out-of-the-box),
they
> > > > > > > wont be able to generate a 32bit BE grub loader.
> > > > > >
> > > > > > We speak only about target code that runs at boot time. This
code does
> > > > > > not use any library.
> > > > >
> > > > > I am not a compiler/toolchain expert. But dont we need all the
necessary
> > > > > tools and libraries in /lib/<arch>-<dist>-linux/ directory for
cross
> > > > > compilation; even to generate static executables?
> > > > >
> > > > > > It only needs compiler support. GRUB does not
> > > > > > support anything besides gcc and recently some clang support
was added.
> > > > > > Do you have real life example of distribution which does not
support
> > > > > > -mbig gcc option to produce big-endian *code*?
> > > > >
> > > > > This is ideally what I want too. But it is not possible
> > > > > **out-of-the-box** on any distro for power arch.  I am told
> > > > > that debian has a new multi-arch support added which makes this
> > > > > work out-of-the-box, but it is still in early stages to work
> > > > > seemlessly **out-of-the-box**. I may be wrong.
> > > > >
> > > >
> > > > If distribution is capable of building Linux kernel, it should be
> > > > capable of compiling 32 bit big-endian code. Linux startup code on
> > > > PowerPC is built as 32 bit big-endian:
> > > >
> > > > BOOTCFLAGS    :=3D -Wall -Wundef -Wstrict-prototypes -Wno-trigraphs=
 \
> > > >                  -fno-strict-aliasing -Os -msoft-float -pipe \
> > > >                  -fomit-frame-pointer -fno-builtin -fPIC -nostdinc =
\
> > > >                  -isystem $(shell $(CROSS32CC)
-print-file-name=3Dinclude) \
> > > >                  -mbig-endian
> > >
> > >
> > > But that is different though. Yes it is possible to cross compile for
> > > any target on any arch.  But the key is that the environment needs to
be
> > > setup to do so.
> > >
> > > We are talking about generating crosscompiled grub boot loader by an
> > > uninitiated/not-so-expert adminstrator. If the distribution makes it
> > > easy for that administrator to be able to cross-compile, than life is
> > > easy.  But that is not generally the case though.
> >
> > E-h-h ... could you be more specific? You need exactly the same tool
> > set to compile 32 bit big-endian grub as to compile Linux kernel. So
> > it follows that generally it is impossible to compile Linux kernel on
> > distributions for ppc64le. Is it what you mean?
>
> It is not possible to generate a ppc64be kernel on a ppc64le distro.
> Toolchain does not support it.  Vice-versa is possible.
>
>
No. Ppc64le kernel has some BE code. If you can compile ppc64le kernel you
can compile ppc32be GRUB
> >
> > >                                                   The administrator
has
> > > to scramble around to find the right cross-compilation setup installe=
d
> > > on her system to achieve the end result.
> > >
> >
> > I try to understand what exactly is required beyond what is needed to
> > compile Linux kernel? I do not consider need to install a couple of
> > RPMs as high burden.
> >
> > Here is what grub2 on SUSE needs:
> >
> > %ifarch x86_64 ppc64
> > BuildRequires:  gcc-32bit
> > BuildRequires:  glibc-32bit
> > BuildRequires:  glibc-devel-32bit
> > %else
> > BuildRequires:  gcc
> > BuildRequires:  glibc-devel
> > %ifarch s390x
> > BuildRequires:  glibc-static
> > %endif
> > %endif
> >
> > See https://build.opensuse.org/package/show/Base:System/grub2 for
> > details. It simply forces -m32 -big-endian for powerpc. It also include=
s
> > brute-force patche to work around libgcc issue that probably may be
> > done differently, but otherwise it is amazingly small change.
>
> They generate a 32bit BE grub binary  on a LE system?  No. I dont think
> so. Because the cross-compile tool chain is not enabled do so.
>
> --
> Ram Pai
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel

--001a11c21a8662e01204f62a43f3
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<p dir=3D"ltr"><br>
On 3 Apr 2014 22:33, &quot;Ram Pai&quot; &lt;<a href=3D"mailto:linuxram@us.=
ibm.com">linuxram@us.ibm.com</a>&gt; wrote:<br>
&gt;<br>
&gt; On Thu, Apr 03, 2014 at 11:54:46PM +0400, Andrey Borzenkov wrote:<br>
&gt; &gt; =D0=92 Thu, 3 Apr 2014 12:26:57 -0700<br>
&gt; &gt; Ram Pai &lt;<a href=3D"mailto:linuxram@us.ibm.com">linuxram@us.ib=
m.com</a>&gt; =D0=BF=D0=B8=D1=88=D0=B5=D1=82:<br>
&gt; &gt;<br>
&gt; &gt; &gt; &gt; &gt; &gt;<br>
&gt; &gt; &gt; &gt; &gt; &gt; &gt; Well. that is the issue. =C2=A0Various d=
istros have varied support for<br>
&gt; &gt; &gt; &gt; &gt; &gt; &gt; cross-compilation (multi-arch support). =
If the distro does not<br>
&gt; &gt; &gt; &gt; &gt; &gt; &gt; have 32bit BE libraries natively install=
ed (out-of-the-box), they<br>
&gt; &gt; &gt; &gt; &gt; &gt; &gt; wont be able to generate a 32bit BE grub=
 loader.<br>
&gt; &gt; &gt; &gt; &gt; &gt;<br>
&gt; &gt; &gt; &gt; &gt; &gt; We speak only about target code that runs at =
boot time. This code does<br>
&gt; &gt; &gt; &gt; &gt; &gt; not use any library.<br>
&gt; &gt; &gt; &gt; &gt;<br>
&gt; &gt; &gt; &gt; &gt; I am not a compiler/toolchain expert. But dont we =
need all the necessary<br>
&gt; &gt; &gt; &gt; &gt; tools and libraries in /lib/&lt;arch&gt;-&lt;dist&=
gt;-linux/ directory for cross<br>
&gt; &gt; &gt; &gt; &gt; compilation; even to generate static executables?<=
br>
&gt; &gt; &gt; &gt; &gt;<br>
&gt; &gt; &gt; &gt; &gt; &gt; It only needs compiler support. GRUB does not=
<br>
&gt; &gt; &gt; &gt; &gt; &gt; support anything besides gcc and recently som=
e clang support was added.<br>
&gt; &gt; &gt; &gt; &gt; &gt; Do you have real life example of distribution=
 which does not support<br>
&gt; &gt; &gt; &gt; &gt; &gt; -mbig gcc option to produce big-endian *code*=
?<br>
&gt; &gt; &gt; &gt; &gt;<br>
&gt; &gt; &gt; &gt; &gt; This is ideally what I want too. But it is not pos=
sible<br>
&gt; &gt; &gt; &gt; &gt; **out-of-the-box** on any distro for power arch. =
=C2=A0I am told<br>
&gt; &gt; &gt; &gt; &gt; that debian has a new multi-arch support added whi=
ch makes this<br>
&gt; &gt; &gt; &gt; &gt; work out-of-the-box, but it is still in early stag=
es to work<br>
&gt; &gt; &gt; &gt; &gt; seemlessly **out-of-the-box**. I may be wrong.<br>
&gt; &gt; &gt; &gt; &gt;<br>
&gt; &gt; &gt; &gt;<br>
&gt; &gt; &gt; &gt; If distribution is capable of building Linux kernel, it=
 should be<br>
&gt; &gt; &gt; &gt; capable of compiling 32 bit big-endian code. Linux star=
tup code on<br>
&gt; &gt; &gt; &gt; PowerPC is built as 32 bit big-endian:<br>
&gt; &gt; &gt; &gt;<br>
&gt; &gt; &gt; &gt; BOOTCFLAGS =C2=A0 =C2=A0:=3D -Wall -Wundef -Wstrict-pro=
totypes -Wno-trigraphs \<br>
&gt; &gt; &gt; &gt; =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0-fno-strict-aliasing -Os -msoft-float -pipe \<br>
&gt; &gt; &gt; &gt; =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0-fomit-frame-pointer -fno-builtin -fPIC -nostdinc \<br>
&gt; &gt; &gt; &gt; =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0-isystem $(shell $(CROSS32CC) -print-file-name=3Dinclude) \<br>
&gt; &gt; &gt; &gt; =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0-mbig-endian<br>
&gt; &gt; &gt;<br>
&gt; &gt; &gt;<br>
&gt; &gt; &gt; But that is different though. Yes it is possible to cross co=
mpile for<br>
&gt; &gt; &gt; any target on any arch. =C2=A0But the key is that the enviro=
nment needs to be<br>
&gt; &gt; &gt; setup to do so.<br>
&gt; &gt; &gt;<br>
&gt; &gt; &gt; We are talking about generating crosscompiled grub boot load=
er by an<br>
&gt; &gt; &gt; uninitiated/not-so-expert adminstrator. If the distribution =
makes it<br>
&gt; &gt; &gt; easy for that administrator to be able to cross-compile, tha=
n life is<br>
&gt; &gt; &gt; easy. =C2=A0But that is not generally the case though.<br>
&gt; &gt;<br>
&gt; &gt; E-h-h ... could you be more specific? You need exactly the same t=
ool<br>
&gt; &gt; set to compile 32 bit big-endian grub as to compile Linux kernel.=
 So<br>
&gt; &gt; it follows that generally it is impossible to compile Linux kerne=
l on<br>
&gt; &gt; distributions for ppc64le. Is it what you mean?<br>
&gt;<br>
&gt; It is not possible to generate a ppc64be kernel on a ppc64le distro.<b=
r>
&gt; Toolchain does not support it. =C2=A0Vice-versa is possible.<br>
&gt;<br>
&gt;<br>
No. Ppc64le kernel has some BE code. If you can compile ppc64le kernel you =
can compile ppc32be GRUB<br>
&gt; &gt;<br>
&gt; &gt; &gt; =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 The administrator has<br>
&gt; &gt; &gt; to scramble around to find the right cross-compilation setup=
 installed<br>
&gt; &gt; &gt; on her system to achieve the end result.<br>
&gt; &gt; &gt;<br>
&gt; &gt;<br>
&gt; &gt; I try to understand what exactly is required beyond what is neede=
d to<br>
&gt; &gt; compile Linux kernel? I do not consider need to install a couple =
of<br>
&gt; &gt; RPMs as high burden.<br>
&gt; &gt;<br>
&gt; &gt; Here is what grub2 on SUSE needs:<br>
&gt; &gt;<br>
&gt; &gt; %ifarch x86_64 ppc64<br>
&gt; &gt; BuildRequires: =C2=A0gcc-32bit<br>
&gt; &gt; BuildRequires: =C2=A0glibc-32bit<br>
&gt; &gt; BuildRequires: =C2=A0glibc-devel-32bit<br>
&gt; &gt; %else<br>
&gt; &gt; BuildRequires: =C2=A0gcc<br>
&gt; &gt; BuildRequires: =C2=A0glibc-devel<br>
&gt; &gt; %ifarch s390x<br>
&gt; &gt; BuildRequires: =C2=A0glibc-static<br>
&gt; &gt; %endif<br>
&gt; &gt; %endif<br>
&gt; &gt;<br>
&gt; &gt; See <a href=3D"https://build.opensuse.org/package/show/Base:Syste=
m/grub2">https://build.opensuse.org/package/show/Base:System/grub2</a> for<=
br>
&gt; &gt; details. It simply forces -m32 -big-endian for powerpc. It also i=
ncludes<br>
&gt; &gt; brute-force patche to work around libgcc issue that probably may =
be<br>
&gt; &gt; done differently, but otherwise it is amazingly small change.<br>
&gt;<br>
&gt; They generate a 32bit BE grub binary =C2=A0on a LE system? =C2=A0No. I=
 dont think<br>
&gt; so. Because the cross-compile tool chain is not enabled do so.<br>
&gt;<br>
&gt; --<br>
&gt; Ram Pai<br>
&gt;<br>
&gt;<br>
&gt; _______________________________________________<br>
&gt; Grub-devel mailing list<br>
&gt; <a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
&gt; <a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel">https://=
lists.gnu.org/mailman/listinfo/grub-devel</a><br>
</p>

--001a11c21a8662e01204f62a43f3--

