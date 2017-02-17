Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1cegHa-0001qq-Vr
	for mharc-grub-devel@gnu.org; Fri, 17 Feb 2017 06:00:59 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:55235)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <ignat@cloudflare.com>) id 1cegHY-0001pN-C0
	for grub-devel@gnu.org; Fri, 17 Feb 2017 06:00:57 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <ignat@cloudflare.com>) id 1cegHW-0002z1-I0
	for grub-devel@gnu.org; Fri, 17 Feb 2017 06:00:56 -0500
Received: from mail-qk0-x22b.google.com ([2607:f8b0:400d:c09::22b]:35969)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <ignat@cloudflare.com>)
	id 1cegHW-0002yj-Cg
	for grub-devel@gnu.org; Fri, 17 Feb 2017 06:00:54 -0500
Received: by mail-qk0-x22b.google.com with SMTP id 11so40363966qkl.3
	for <grub-devel@gnu.org>; Fri, 17 Feb 2017 03:00:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cloudflare.com; s=google;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to
	:cc; bh=M3IgtCsjkHWqdaoPs0pi9ouUwp4Rbj3Ht137zz25D5E=;
	b=wvF+UU5MfdNCXHZGuZF9xGBhoBoXLIQ+d50lBaOSbtNORcmMwrKSXLZEW+L4E8dOw2
	tOIT+GUpt8WzxsN72b0xem6Ez5YC25ilbPn5tf2tGSh3LAGXVgsyB5WTReX6HkkYAYXF
	nZ87xDGJ739ZJ2QT5nRRRZ7E3UvhcMoSGf/tg=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:in-reply-to:references:from:date
	:message-id:subject:to:cc;
	bh=M3IgtCsjkHWqdaoPs0pi9ouUwp4Rbj3Ht137zz25D5E=;
	b=LiXaxe8ZLx4OJHmtTUERjzRz6JXcYDtFCeXO9pLdHcsHF9cxTggjfEUFchv2iMYyqO
	0NhOVugAkGCTcn1Q1F1+3EtajjJC9XkDe/WduXArkXlDOHZviWeCG9uAXTyI1GOuzMhk
	BSaxclGDN+j7OUACh+WDSX6781b5eebEYJcphtnMav+mAdmAVQ8jE0UBUbPpS6YFJ48t
	H+S8SsvrJ/dq+3F0/x/z90TvsBGW8IzvUrcVceyxqqPQv/1kwoDvseVCTuCgpkt9AxjI
	FyB8m+O9eoOJ1RV/tHQXXP9DydWz+/ZK7OMSezovLVOZAUhkZzxAQQbLGkWyAwLUeyf9
	lZRQ==
X-Gm-Message-State: AMke39mwQkTYYGArVtJAkJ/xWy7hAmucQD3sj25X6z4FGzfVfd20ozci1wEjJpzSQxyRh9edZf4UQnRmjOoR99Eu
X-Received: by 10.55.143.3 with SMTP id r3mr7108299qkd.152.1487329253238; Fri,
	17 Feb 2017 03:00:53 -0800 (PST)
MIME-Version: 1.0
Received: by 10.237.60.67 with HTTP; Fri, 17 Feb 2017 03:00:52 -0800 (PST)
In-Reply-To: <702eddb8-f354-00c3-4f83-c4af91c20a34@secunet.com>
References: <aa5822cd-df9a-2827-91f8-0ab19de8d6a9@secunet.com>
	<20170216220336.GA31716@router-fw-old.local.net-space.pl>
	<702eddb8-f354-00c3-4f83-c4af91c20a34@secunet.com>
From: Ignat Korchagin <ignat@cloudflare.com>
Date: Fri, 17 Feb 2017 11:00:52 +0000
Message-ID: <CALrw=nFWX-jpWWpPTFxN9xNU-yQy2BeXYaW+2u_oy6A0LpJRxA@mail.gmail.com>
Subject: Re: UEFI secure boot
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Daniel Kiper <dkiper@net-space.pl>
Content-Type: multipart/alternative; boundary=94eb2c083da6cdef2b0548b7d388
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2607:f8b0:400d:c09::22b
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 17 Feb 2017 11:00:58 -0000

--94eb2c083da6cdef2b0548b7d388
Content-Type: text/plain; charset=UTF-8

I tried to submit a patch some time ago, where you can get SecureBoot and
SetupMode variables from GRUB shell and config file:
http://lists.gnu.org/archive/html/grub-devel/2016-01/msg00078.html

It was abandoned for some reason.

Also, I think recent patches proposed by Matthew Garrett also allow to do
this

On Fri, Feb 17, 2017 at 8:17 AM, Dennis Wassenberg <
dennis.wassenberg@secunet.com> wrote:

> Hi, Daniel,
>
> On 16.02.2017 23:03, Daniel Kiper wrote:
> > On Thu, Feb 16, 2017 at 09:21:19AM +0100, Dennis Wassenberg wrote:
> >> Hi all,
> >>
> >> I have a question regarding grub2 in relation with UEFI secure boot. I
> >> do use a grub2 efi binary which is signed with sbsigntools. If the grub2
> >> starts I think there is in general no information about that the grub2
> >> is booted in secure boot environment.
> >
> > Why do you need that?
> Just to show that it is booted in secure mode. In general there are only
> a few devices which shows at the beginning that secureboot is active. So
> maybe it makes sense to show it at the booted efi application. If a user
> is interested in knowing if it is active or not he has to enter the
> Setup. In case of Lenovo there it is not shown directly if secureboot is
> active or not. At the secureboot tab there is shown that secureboot is
> enabled or not and if secureboot is in custom mode or setup mode. I
> believe that not every user known what this means. Thats why I think a
> hint if secureboot is currently active or not would make sense.
> >
> >> Is there a possibility to show that in grub2? I found no way to do that.
> >
> > If there is an use case why not.
> Would this be a use case?
> >
> >> Are you interested in having the possibility to show the uefi secure
> >> boot status (e.g. EFI variable secureboot)?
> >
> > I am going to work on shim protocol verification for Multiboot2
> > compatible images. I hope that it will be taken into GRUB2 2.03.
> Ah ok.
> >
> > Daniel
>
> Thank you for your response.
>
> Best regards,
> Dennis
> >
> > _______________________________________________
> > Grub-devel mailing list
> > Grub-devel@gnu.org
> > https://lists.gnu.org/mailman/listinfo/grub-devel
> >
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--94eb2c083da6cdef2b0548b7d388
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">I tried to submit a patch some time ago, where you can get=
 SecureBoot and SetupMode variables from GRUB shell and config file:<div><a=
 href=3D"http://lists.gnu.org/archive/html/grub-devel/2016-01/msg00078.html=
">http://lists.gnu.org/archive/html/grub-devel/2016-01/msg00078.html</a><br=
></div><div><br></div><div>It was abandoned for some reason.</div><div><br>=
</div><div>Also, I think recent patches proposed by Matthew Garrett=C2=A0al=
so allow to do this</div></div><div class=3D"gmail_extra"><br><div class=3D=
"gmail_quote">On Fri, Feb 17, 2017 at 8:17 AM, Dennis Wassenberg <span dir=
=3D"ltr">&lt;<a href=3D"mailto:dennis.wassenberg@secunet.com" target=3D"_bl=
ank">dennis.wassenberg@secunet.com</a>&gt;</span> wrote:<br><blockquote cla=
ss=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;pa=
dding-left:1ex">Hi, Daniel,<br>
<br>
On 16.02.2017 23:03, Daniel Kiper wrote:<br>
&gt; On Thu, Feb 16, 2017 at 09:21:19AM +0100, Dennis Wassenberg wrote:<br>
&gt;&gt; Hi all,<br>
&gt;&gt;<br>
&gt;&gt; I have a question regarding grub2 in relation with UEFI secure boo=
t. I<br>
&gt;&gt; do use a grub2 efi binary which is signed with sbsigntools. If the=
 grub2<br>
&gt;&gt; starts I think there is in general no information about that the g=
rub2<br>
&gt;&gt; is booted in secure boot environment.<br>
&gt;<br>
&gt; Why do you need that?<br>
Just to show that it is booted in secure mode. In general there are only<br=
>
a few devices which shows at the beginning that secureboot is active. So<br=
>
maybe it makes sense to show it at the booted efi application. If a user<br=
>
is interested in knowing if it is active or not he has to enter the<br>
Setup. In case of Lenovo there it is not shown directly if secureboot is<br=
>
active or not. At the secureboot tab there is shown that secureboot is<br>
enabled or not and if secureboot is in custom mode or setup mode. I<br>
believe that not every user known what this means. Thats why I think a<br>
hint if secureboot is currently active or not would make sense.<br>
&gt;<br>
&gt;&gt; Is there a possibility to show that in grub2? I found no way to do=
 that.<br>
&gt;<br>
&gt; If there is an use case why not.<br>
Would this be a use case?<br>
&gt;<br>
&gt;&gt; Are you interested in having the possibility to show the uefi secu=
re<br>
&gt;&gt; boot status (e.g. EFI variable secureboot)?<br>
&gt;<br>
&gt; I am going to work on shim protocol verification for Multiboot2<br>
&gt; compatible images. I hope that it will be taken into GRUB2 2.03.<br>
Ah ok.<br>
&gt;<br>
&gt; Daniel<br>
<br>
Thank you for your response.<br>
<br>
Best regards,<br>
Dennis<br>
&gt;<br>
&gt; ______________________________<wbr>_________________<br>
&gt; Grub-devel mailing list<br>
&gt; <a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
&gt; <a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"n=
oreferrer" target=3D"_blank">https://lists.gnu.org/mailman/<wbr>listinfo/gr=
ub-devel</a><br>
&gt;<br>
<br>
______________________________<wbr>_________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" target=3D"_blank">https://lists.gnu.org/mailman/<wbr>listinfo/grub-de=
vel</a><br>
</blockquote></div><br></div>

--94eb2c083da6cdef2b0548b7d388--

