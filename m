Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OCpTc-0001ma-TG
	for mharc-grub-devel@gnu.org; Fri, 14 May 2010 03:38:33 -0400
Received: from [140.186.70.92] (port=40209 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OCpTQ-0000d6-UI
	for grub-devel@gnu.org; Fri, 14 May 2010 03:38:28 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <sh.yaron@gmail.com>) id 1OCpQp-00039I-Mi
	for grub-devel@gnu.org; Fri, 14 May 2010 03:35:41 -0400
Received: from mail-fx0-f41.google.com ([209.85.161.41]:52799)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <sh.yaron@gmail.com>) id 1OCpQp-00039A-73
	for grub-devel@gnu.org; Fri, 14 May 2010 03:35:39 -0400
Received: by fxm20 with SMTP id 20so395277fxm.0
	for <grub-devel@gnu.org>; Fri, 14 May 2010 00:35:38 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:mime-version:received:in-reply-to
	:references:from:date:message-id:subject:to:content-type;
	bh=rdL45FS4+o9ecZzFf0XHPqFGQyAmSgSCP2fPHZA9WnI=;
	b=qwVD3W5o8KaLAWDs1AeiM48w+v4x2bLDg2crG8n3XCO8y2Cg6Xa8bpR5D/qZQIIkIb
	1giz6FnLfhiAbz71dxY2CeB15z/CwF0D/Oz1vqp2SIxN10Af9TsY7JCVBUL6rbVIdhad
	oipqcGXNztJFe+mKiDq1NlXmSskmdbP0yY9Z8=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to
	:content-type;
	b=nXNCUhnpu7TqOfIRl9F4Owszg/tGRO6S398TUh5tUo/VP5hXPpHJRxEmx9wrVgOd27
	Aa6yjU1gDXIUw7Tnezxo2ktxtyhE6wEnWvzSGdrSDb8DfaV0xQWmO/TzoqkW/GP2Br7H
	ER/h+crEJPbixMAFTVemcqhAIV2ZVJX8w6MlM=
Received: by 10.223.17.150 with SMTP id s22mr1129728faa.14.1273822537142; Fri, 
	14 May 2010 00:35:37 -0700 (PDT)
MIME-Version: 1.0
Received: by 10.223.103.135 with HTTP; Fri, 14 May 2010 00:35:17 -0700 (PDT)
In-Reply-To: <4BEC9A20.7030501@gmail.com>
References: <AANLkTim5RckpAPdymRh9PzvIeETpJv_-Xs2JoNAv9KYt@mail.gmail.com> 
	<4BEC9A20.7030501@gmail.com>
From: Yaron Shahrabani <sh.yaron@gmail.com>
Date: Fri, 14 May 2010 10:35:17 +0300
Message-ID: <AANLkTinP8l363y8zESL8otSu3vdEb5xFfeih0SpWgvvf@mail.gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=001517476344d5543c048688eb8f
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: RTL Languages support
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 14 May 2010 07:38:29 -0000

--001517476344d5543c048688eb8f
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

2010/5/14 Vladimir '=CF=86-coder/phcoder' Serbinenko <phcoder@gmail.com>

> =E2=80=8E=E2=80=8F=D7=82=D7=A9=D7=9C=D7=95=D7=9D, =D7=99=D7=A8=D7=95=D7=
=9F.
>
You spelled it perfectly!

> I hope I spelled your name correctly
> Yaron Shahrabani wrote:
> > Hello everyone
> > I would like to ask if anyone has any experience with translation of
> > grub to RTL language
> >
> No such translation has been made yet.
> > The thing is that if the app lacks of RTL capability we should
> > consider providing grub in English only for Hebrew users (also Arabic
> > and Persian in that case)
> I implemented RTL support for grub. It's now in experimental branch. And
> we need a translation to an RTL language to test the code.
> Currently it supports bidi and shaping but not ligatures (they are
> tricky). It's enough for Hebrew and Thaana and almost enough for Arabic.
> Experimental branch is available at
> http://bzr.savannah.gnu.org/r/grub/branches/experimental/. Just grab it,
> compile and then do the translation and grub should be to put glyphs in
> right order. If it doesn't, it's a bug, please report.
> Be sure to use gfxterm (insmod vbe; loadfont /unifont.pf2) because VGA
> doesn't support any non-ASCII characters.
>
I got into some building problems
I installed flex and bison becuase I didn't have them and tried to build
using "make"
I got the following error:
make: *** No rule to make target `grub_script.tab.h', needed by
`all-local'.  Stop.
There were some warning before but I guess they weren't so critical
Do you have any idea what I should do next?
I branched the 1603 revision from savannah


> http://lists.gnu.org/archive/html/grub-devel/2010-01/msg00092.html
>
> >
> > If nobody is familiar with that issue I will need some help with
> > checking this out myself, what should I do?
> >
>
> > Kind regards,
> > Yaron Shahrabani
> > -----------------------------------------------------------------------=
-
> >
> > _______________________________________________
> > Grub-devel mailing list
> > Grub-devel@gnu.org
> > http://lists.gnu.org/mailman/listinfo/grub-devel
> >
>
>
> --
> Regards
> Vladimir '=CF=86-coder/phcoder' Serbinenko
>
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>
>

--001517476344d5543c048688eb8f
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div class=3D"gmail_quote">2010/5/14 Vladimir &#39;=CF=86-=
coder/phcoder&#39; Serbinenko <span dir=3D"ltr">&lt;<a href=3D"mailto:phcod=
er@gmail.com">phcoder@gmail.com</a>&gt;</span><br><blockquote class=3D"gmai=
l_quote" style=3D"margin: 0pt 0pt 0pt 0.8ex; border-left: 1px solid rgb(204=
, 204, 204); padding-left: 1ex;">

=E2=80=8E=E2=80=8F=D7=82=D7=A9=D7=9C=D7=95=D7=9D, =D7=99=D7=A8=D7=95=D7=9F.=
<br></blockquote><div>You spelled it perfectly! <br></div><blockquote class=
=3D"gmail_quote" style=3D"margin: 0pt 0pt 0pt 0.8ex; border-left: 1px solid=
 rgb(204, 204, 204); padding-left: 1ex;">
I hope I spelled your name correctly<br>
<div class=3D"im">Yaron Shahrabani wrote:<br>
&gt; Hello everyone<br>
&gt; I would like to ask if anyone has any experience with translation of<b=
r>
&gt; grub to RTL language<br>
&gt;<br>
</div>No such translation has been made yet.<br>
<div class=3D"im">&gt; The thing is that if the app lacks of RTL capability=
 we should<br>
&gt; consider providing grub in English only for Hebrew users (also Arabic<=
br>
&gt; and Persian in that case)<br>
</div>I implemented RTL support for grub. It&#39;s now in experimental bran=
ch. And<br>
we need a translation to an RTL language to test the code.<br>
Currently it supports bidi and shaping but not ligatures (they are<br>
tricky). It&#39;s enough for Hebrew and Thaana and almost enough for Arabic=
.<br>
Experimental branch is available at<br>
<a href=3D"http://bzr.savannah.gnu.org/r/grub/branches/experimental/" targe=
t=3D"_blank">http://bzr.savannah.gnu.org/r/grub/branches/experimental/</a>.=
 Just grab it,<br>
compile and then do the translation and grub should be to put glyphs in<br>
right order. If it doesn&#39;t, it&#39;s a bug, please report.<br>
Be sure to use gfxterm (insmod vbe; loadfont /unifont.pf2) because VGA<br>
doesn&#39;t support any non-ASCII characters.<br></blockquote><div>I got in=
to some building problems<br>I installed flex and bison becuase I didn&#39;=
t have them and tried to build using &quot;make&quot;<br>I got the followin=
g error:<br>

make: *** No rule to make target `grub_script.tab.h&#39;, needed by `all-lo=
cal&#39;.=C2=A0 Stop.<br>There were some warning before but I guess they we=
ren&#39;t so critical<br>Do you have any idea what I should do next?<br>I b=
ranched the 1603 revision from savannah<br>

=C2=A0</div><blockquote class=3D"gmail_quote" style=3D"margin: 0pt 0pt 0pt =
0.8ex; border-left: 1px solid rgb(204, 204, 204); padding-left: 1ex;">
<a href=3D"http://lists.gnu.org/archive/html/grub-devel/2010-01/msg00092.ht=
ml" target=3D"_blank">http://lists.gnu.org/archive/html/grub-devel/2010-01/=
msg00092.html</a><br>
<div class=3D"im"><br>
&gt;<br>
&gt; If nobody is familiar with that issue I will need some help with<br>
&gt; checking this out myself, what should I do?<br>
&gt;<br>
<br>
&gt; Kind regards,<br>
&gt; Yaron Shahrabani<br>
</div>&gt; ----------------------------------------------------------------=
--------<br>
&gt;<br>
&gt; _______________________________________________<br>
&gt; Grub-devel mailing list<br>
&gt; <a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
&gt; <a href=3D"http://lists.gnu.org/mailman/listinfo/grub-devel" target=3D=
"_blank">http://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
&gt;<br>
<br>
<br>
--<br>
Regards<br>
<font color=3D"#888888">Vladimir &#39;=CF=86-coder/phcoder&#39; Serbinenko<=
br>
<br>
<br>
</font><br>_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
<a href=3D"http://lists.gnu.org/mailman/listinfo/grub-devel" target=3D"_bla=
nk">http://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
<br></blockquote></div><br></div>

--001517476344d5543c048688eb8f--

