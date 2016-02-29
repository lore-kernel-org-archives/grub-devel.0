Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1aaJ0Y-0000zi-Ur
	for mharc-grub-devel@gnu.org; Mon, 29 Feb 2016 03:16:46 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:59991)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1aaJ0V-0000zV-No
	for grub-devel@gnu.org; Mon, 29 Feb 2016 03:16:44 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1aaJ0U-0006eu-F2
	for grub-devel@gnu.org; Mon, 29 Feb 2016 03:16:43 -0500
Received: from mail-wm0-x22c.google.com ([2a00:1450:400c:c09::22c]:34229)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1aaJ0U-0006eq-4C
	for grub-devel@gnu.org; Mon, 29 Feb 2016 03:16:42 -0500
Received: by mail-wm0-x22c.google.com with SMTP id p65so57167642wmp.1
	for <grub-devel@gnu.org>; Mon, 29 Feb 2016 00:16:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to; 
	bh=I7i5K0A6Xf9+u2bdZW+7fl6p3e2J3W//s7R/STvSi/Q=;
	b=JxMm/jFyFq02DG4RoqwrFuXy91r+93Kax4lqrYtf3XbSA6CnX3UGGLLOf/v31k4E6f
	ouYD5I6Fl4glhhYhOAqsN66xFBcvlYJ2j/ebJCIGDj9MJYU5zcTGsr0R1HymRcdNB7BQ
	/Ni2TlbXSOncBUGtgX6izLTtb+qYiVWFyoGU6U5cOVJTvj0DTDZGOvlaXO0sEjhK3b+r
	t8FtVZ8SzDCw5kRT+hchPHLBgfnNAcoe4GMhJrKRsiW3l9/RNAp1VCqvi0EcUoh+IWOy
	Ls8dOj504I8krkIGMLh7R9Lq3LDf6QBuDKF9pSHnhvaC36abKr+fWNmL85FSJKZ1PONl
	RYog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:in-reply-to:references:date
	:message-id:subject:from:to;
	bh=I7i5K0A6Xf9+u2bdZW+7fl6p3e2J3W//s7R/STvSi/Q=;
	b=YVuP4x0/bhItnzllCbHNV0ZKCE8Xpuzw4lO+3mxOH1in+i3lOQllhRKLhZJHoeJzrb
	M1dSZrxwIx5qA4id4Tr/CzPPYZefhqM3Pwfclsade8U8X/7TWq8LEIrEXJJleB5uqk4o
	WW3jrwTDkm3Y5O+mZ9hrxY6mkcFXscz99YUtuB8ivZP7pTEL9kr7Lzjbb+2yWNqXn2zd
	GEG5/QQkQUlZqDNcfaQDA/LgDT37Cu3i0xpA4xSkMO5IGHmk+KjrZTbwoTUdDVg43bZg
	0rxn0Czhr0Jql2Dix3B9rHe2tIhyFFggT8bZWq0vZIsY66CfeCuWN+rV0BFT/bfU+23p
	D1YQ==
X-Gm-Message-State: AD7BkJL6MTI7WsattDGAdIZN3GBb7kKdRzrujLQUfK/8dtTj7GRNH9UQWncwu2uRWq2aAh6837UeKrW13cKwgA==
MIME-Version: 1.0
X-Received: by 10.194.60.20 with SMTP id d20mr15179721wjr.109.1456733801359;
	Mon, 29 Feb 2016 00:16:41 -0800 (PST)
Received: by 10.28.22.211 with HTTP; Mon, 29 Feb 2016 00:16:41 -0800 (PST)
In-Reply-To: <56D323D3.7040909@gmail.com>
References: <56D30278.1090204@gmail.com> <56D32316.5040806@gmail.com>
	<56D323D3.7040909@gmail.com>
Date: Mon, 29 Feb 2016 09:16:41 +0100
Message-ID: <CAEaD8JPE9tO6FFHn1UJQsotzfSg2BoXT3hRfoZNUd13PWNAYWw@mail.gmail.com>
Subject: Re: 2.02~beta3 release
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=047d7b86c8dac32d7a052ce444b1
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a00:1450:400c:c09::22c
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
X-List-Received-Date: Mon, 29 Feb 2016 08:16:44 -0000

--047d7b86c8dac32d7a052ce444b1
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On Sunday, February 28, 2016, Andrei Borzenkov <arvidjaar@gmail.com> wrote:

> 28.02.2016 19:40, Andrei Borzenkov =D0=BF=D0=B8=D1=88=D0=B5=D1=82:
> > You forgot to tag GIT. I think we discussed that release tag should be
> > signed, not sure if this is achievable.
>
> Oh, sorry, was confused that tag name pattern is different from beta2.
> We should pick one rule and stick to it (I do not really care which).
>
> I added signed tag in both formats now. Thank you for reminder.

> >
> > 28.02.2016 17:21, Vladimir '=CF=86-coder/phcoder' Serbinenko =D0=BF=D0=
=B8=D1=88=D0=B5=D1=82:
> >> Hello, all. I've just released 2.02~beta3. The goal of this release is
> >> to chase bugs so that we can move to 2.02 release. So from now on if y=
ou
> >> think that your patch should be included in 2.02 rather than in 2.03,
> >> please add [2.02] to the beginning of your email subject
> >>
> >> The tarball is available at
> >> http://alpha.gnu.org/gnu/grub/grub-2.02~beta3.tar.xz
> >> and signature at
> >> http://alpha.gnu.org/gnu/grub/grub-2.02~beta3.tar.xz.sig
> >>
> >> Signed with following fingerprint:
> >>  E53D 497F 3FA4 2AD8 C9B4  D1E8 35A9 3B74 E82E 4209
> >>
> >> It's also available as a signed tag grub-2.02-beta3 in official git
> >> repository.
> >>
> >> If you don't have xz support alternatively you may consider files
> >> http://alpha.gnu.org/gnu/grub/grub-2.02~beta3.tar.xz
> >> and signature at
> >> http://alpha.gnu.org/gnu/grub/grub-2.02~beta3.tar.xz.sig
> >>
> >>
> >>
> >>
> >>
> >>
> >> _______________________________________________
> >> Grub-devel mailing list
> >> Grub-devel@gnu.org <javascript:;>
> >> https://lists.gnu.org/mailman/listinfo/grub-devel
> >>
> >
> >
>
>
>

--=20
Regards
Vladimir 'phcoder' Serbinenko

--047d7b86c8dac32d7a052ce444b1
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<br><br>On Sunday, February 28, 2016, Andrei Borzenkov &lt;<a href=3D"mailt=
o:arvidjaar@gmail.com">arvidjaar@gmail.com</a>&gt; wrote:<br><blockquote cl=
ass=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;p=
adding-left:1ex">28.02.2016 19:40, Andrei Borzenkov =D0=BF=D0=B8=D1=88=D0=
=B5=D1=82:<br>
&gt; You forgot to tag GIT. I think we discussed that release tag should be=
<br>
&gt; signed, not sure if this is achievable.<br>
<br>
Oh, sorry, was confused that tag name pattern is different from beta2.<br>
We should pick one rule and stick to it (I do not really care which).<br>
<br></blockquote><div>I added signed tag in both formats now. Thank you for=
 reminder.=C2=A0</div><blockquote class=3D"gmail_quote" style=3D"margin:0 0=
 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">
&gt;<br>
&gt; 28.02.2016 17:21, Vladimir &#39;=CF=86-coder/phcoder&#39; Serbinenko =
=D0=BF=D0=B8=D1=88=D0=B5=D1=82:<br>
&gt;&gt; Hello, all. I&#39;ve just released 2.02~beta3. The goal of this re=
lease is<br>
&gt;&gt; to chase bugs so that we can move to 2.02 release. So from now on =
if you<br>
&gt;&gt; think that your patch should be included in 2.02 rather than in 2.=
03,<br>
&gt;&gt; please add [2.02] to the beginning of your email subject<br>
&gt;&gt;<br>
&gt;&gt; The tarball is available at<br>
&gt;&gt; <a href=3D"http://alpha.gnu.org/gnu/grub/grub-2.02~beta3.tar.xz" t=
arget=3D"_blank">http://alpha.gnu.org/gnu/grub/grub-2.02~beta3.tar.xz</a><b=
r>
&gt;&gt; and signature at<br>
&gt;&gt; <a href=3D"http://alpha.gnu.org/gnu/grub/grub-2.02~beta3.tar.xz.si=
g" target=3D"_blank">http://alpha.gnu.org/gnu/grub/grub-2.02~beta3.tar.xz.s=
ig</a><br>
&gt;&gt;<br>
&gt;&gt; Signed with following fingerprint:<br>
&gt;&gt;=C2=A0 E53D 497F 3FA4 2AD8 C9B4=C2=A0 D1E8 35A9 3B74 E82E 4209<br>
&gt;&gt;<br>
&gt;&gt; It&#39;s also available as a signed tag grub-2.02-beta3 in officia=
l git<br>
&gt;&gt; repository.<br>
&gt;&gt;<br>
&gt;&gt; If you don&#39;t have xz support alternatively you may consider fi=
les<br>
&gt;&gt; <a href=3D"http://alpha.gnu.org/gnu/grub/grub-2.02~beta3.tar.xz" t=
arget=3D"_blank">http://alpha.gnu.org/gnu/grub/grub-2.02~beta3.tar.xz</a><b=
r>
&gt;&gt; and signature at<br>
&gt;&gt; <a href=3D"http://alpha.gnu.org/gnu/grub/grub-2.02~beta3.tar.xz.si=
g" target=3D"_blank">http://alpha.gnu.org/gnu/grub/grub-2.02~beta3.tar.xz.s=
ig</a><br>
&gt;&gt;<br>
&gt;&gt;<br>
&gt;&gt;<br>
&gt;&gt;<br>
&gt;&gt;<br>
&gt;&gt;<br>
&gt;&gt; _______________________________________________<br>
&gt;&gt; Grub-devel mailing list<br>
&gt;&gt; <a href=3D"javascript:;" onclick=3D"_e(event, &#39;cvml&#39;, &#39=
;Grub-devel@gnu.org&#39;)">Grub-devel@gnu.org</a><br>
&gt;&gt; <a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" targ=
et=3D"_blank">https://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
&gt;&gt;<br>
&gt;<br>
&gt;<br>
<br>
<br>
</blockquote><br><br>-- <br>Regards<br>Vladimir &#39;phcoder&#39; Serbinenk=
o<br><br>

--047d7b86c8dac32d7a052ce444b1--

