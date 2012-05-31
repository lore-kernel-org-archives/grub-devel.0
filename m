Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Sa2EP-00086r-IE
	for mharc-grub-devel@gnu.org; Thu, 31 May 2012 06:03:49 -0400
Received: from eggs.gnu.org ([208.118.235.92]:34068)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <parul.aggarwal@sibridgetech.com>) id 1Sa2ED-00085T-Tw
	for grub-devel@gnu.org; Thu, 31 May 2012 06:03:47 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <parul.aggarwal@sibridgetech.com>) id 1Sa2E7-0005nL-Ck
	for grub-devel@gnu.org; Thu, 31 May 2012 06:03:37 -0400
Received: from mail-pb0-f41.google.com ([209.85.160.41]:55520)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <parul.aggarwal@sibridgetech.com>) id 1Sa2E7-0005mm-3z
	for grub-devel@gnu.org; Thu, 31 May 2012 06:03:31 -0400
Received: by pbbrp2 with SMTP id rp2so1306571pbb.0
	for <grub-devel@gnu.org>; Thu, 31 May 2012 03:03:29 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=google.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:x-gm-message-state;
	bh=eDAT/QSQUza6HVCnE2H9920wHIX8Kjq1wZAAbWcpaS8=;
	b=DoztFi+LnWGRTYERaX8gZoJCif6wTmbz/Is4BKATZd1wKhfHNmsa8++TQbMjEcjuPS
	4JGxxJykDczwNA0jvKa+9Y16CaKcd/dzsEJ56FQui+2iDzBQVdBRDoW5GKjEdFg/6nuk
	zRszYeLyCQ3dG4KypxQ/YqcJR5Evn2lklr1VQsATCyDsiyg37RwN/pIYeykTM5ykmFhu
	TY62LaeaoIRMGWwa1k1T1EFwIr6J4WU9kfgtnzLXlD/cMuGQuBjTwSIV11ZAyP8Oo3tU
	9YEkeJ0vgsn2d1Euu5eZiASKZUXRUzn/YuKtaodfmt7hGJWJkfTfXOYLJitbEDKzJBnQ
	9mzg==
MIME-Version: 1.0
Received: by 10.68.221.72 with SMTP id qc8mr5325773pbc.63.1338458609428; Thu,
	31 May 2012 03:03:29 -0700 (PDT)
Received: by 10.68.16.36 with HTTP; Thu, 31 May 2012 03:03:29 -0700 (PDT)
In-Reply-To: <4FC73DDD.1000909@gmail.com>
References: <CAEcpi1KmRTmu22Uhyn2ASLFU=v7wgDri6fYEV5uJke+aZQaqew@mail.gmail.com>
	<4FC73DDD.1000909@gmail.com>
Date: Thu, 31 May 2012 15:33:29 +0530
Message-ID: <CAEcpi1KycuBGHzpx8FoUeN3E=iYUcqusG8TY6+R2y1VFeficLg@mail.gmail.com>
Subject: Re: Standalone Application in GRUB
From: Parul Aggarwal <parul.aggarwal@sibridgetech.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=e89a8ff2567cf62b2604c1522d29
X-Gm-Message-State: ALoCoQkmOcp6aiGjp/+IkmxP1B9s9ZVHJjt7Dty3IHGRZ+h6FY6OTNNtk9U9/HKXBjVNVmU5EaFE
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 209.85.160.41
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
X-List-Received-Date: Thu, 31 May 2012 10:03:47 -0000

--e89a8ff2567cf62b2604c1522d29
Content-Type: text/plain; charset=ISO-8859-7
Content-Transfer-Encoding: quoted-printable

Thanks Vladimir.

1. In uboot we can have standalone application (which uses uboot functions)
compiled and run independently on uboot prompt. As I understand from your
comments that in GRUB this is not possible. We wanted to run the
application in a way similar to memtest in GRUB. But our application wants
to use GRUB functions.

2. If I use dynamically loaded GRUB module for my application, does that
mean that also I cannot compile module independently. Do i need to compile
the whole GRUB for that?

3. Licensing yes i will check.

Regards,
Parul

On Thu, May 31, 2012 at 3:16 PM, Vladimir '=F6-coder/phcoder' Serbinenko <
phcoder@gmail.com> wrote:

> On 31.05.2012 08:44, Parul Aggarwal wrote:
>
> > Hello,
> >
> > I have a standalone application which I want to run in GRUB environment
> > i.e. for e.g at GRUB prompt. So the flow would be I enter grub prompt
> > and from there run my standalone application binary. By adding multiboo=
t
> > header to the binary I am able to do that.
> >
> > Now in my application I want to access GRUB functions for e.g.
> > grub_printf(), so when I add this to my application and run the
> > application hangs. Can anyone suggest how to access GRUB functions from
> > my application? Is it possible?
> >
>
> No. GRUB does a harakiri after launching its payload. No functions is
> available after boot.
>
> > What is the method defined in GRUB to run a custom application which
> > uses grub functions? Is grub modules the way or we can go with
> > standalone binary?
> >
>
> Only GRUB modules can use GRUB functions. But be sure that:
> 1) You compile it together with the rest of GRUB for dependency tracking
> (see also how grub-extras does it)
> 2) Make sure that your module is under GPLv3+. You can distribute it
> dual-licensed under GPLv3+ and something else if you wish but GPLv3+ has
> to be one of available licenses.
>
> > Please suggest.
> >
> > Thanks,
> >
> >
> >
> > _______________________________________________
> > Grub-devel mailing list
> > Grub-devel@gnu.org
> > https://lists.gnu.org/mailman/listinfo/grub-devel
>
>
>
> --
> Regards
> Vladimir '=F6-coder/phcoder' Serbinenko
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>
>

--e89a8ff2567cf62b2604c1522d29
Content-Type: text/html; charset=ISO-8859-7
Content-Transfer-Encoding: quoted-printable

Thanks Vladimir.<br><br>1. In uboot we can have standalone application (whi=
ch uses uboot functions) compiled and run independently on uboot prompt. As=
 I understand from your comments that in GRUB this is not possible. We want=
ed to run the application in a way similar to memtest in GRUB. But our appl=
ication wants to use GRUB functions.<br>
<br>2. If I use dynamically loaded GRUB module for my application, does tha=
t mean that also I cannot compile module independently. Do i need to compil=
e the whole GRUB for that?<br><br>3. Licensing yes i will check.<br><br>
Regards,<br>Parul<br><br><div class=3D"gmail_quote">On Thu, May 31, 2012 at=
 3:16 PM, Vladimir &#39;=F6-coder/phcoder&#39; Serbinenko <span dir=3D"ltr"=
>&lt;<a href=3D"mailto:phcoder@gmail.com" target=3D"_blank">phcoder@gmail.c=
om</a>&gt;</span> wrote:<br>
<blockquote class=3D"gmail_quote" style=3D"margin:0pt 0pt 0pt 0.8ex;border-=
left:1px solid rgb(204,204,204);padding-left:1ex"><div class=3D"im">On 31.0=
5.2012 08:44, Parul Aggarwal wrote:<br>
<br>
&gt; Hello,<br>
&gt;<br>
&gt; I have a standalone application which I want to run in GRUB environmen=
t<br>
&gt; i.e. for e.g at GRUB prompt. So the flow would be I enter grub prompt<=
br>
&gt; and from there run my standalone application binary. By adding multibo=
ot<br>
&gt; header to the binary I am able to do that.<br>
&gt;<br>
&gt; Now in my application I want to access GRUB functions for e.g.<br>
&gt; grub_printf(), so when I add this to my application and run the<br>
&gt; application hangs. Can anyone suggest how to access GRUB functions fro=
m<br>
&gt; my application? Is it possible?<br>
&gt;<br>
<br>
</div>No. GRUB does a harakiri after launching its payload. No functions is=
<br>
available after boot.<br>
<div class=3D"im"><br>
&gt; What is the method defined in GRUB to run a custom application which<b=
r>
&gt; uses grub functions? Is grub modules the way or we can go with<br>
&gt; standalone binary?<br>
&gt;<br>
<br>
</div>Only GRUB modules can use GRUB functions. But be sure that:<br>
1) You compile it together with the rest of GRUB for dependency tracking<br=
>
(see also how grub-extras does it)<br>
2) Make sure that your module is under GPLv3+. You can distribute it<br>
dual-licensed under GPLv3+ and something else if you wish but GPLv3+ has<br=
>
to be one of available licenses.<br>
<br>
&gt; Please suggest.<br>
&gt;<br>
&gt; Thanks,<br>
&gt;<br>
&gt;<br>
&gt;<br>
&gt; _______________________________________________<br>
&gt; Grub-devel mailing list<br>
&gt; <a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
&gt; <a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" target=
=3D"_blank">https://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
<span class=3D"HOEnZb"><font color=3D"#888888"><br>
<br>
<br>
--<br>
Regards<br>
Vladimir &#39;=F6-coder/phcoder&#39; Serbinenko<br>
<br>
</font></span><br>_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" target=3D"_bl=
ank">https://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
<br></blockquote></div><br>

--e89a8ff2567cf62b2604c1522d29--

