Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1aapkQ-0007Mx-L7
	for mharc-grub-devel@gnu.org; Tue, 01 Mar 2016 14:14:18 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:57349)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1aapkO-0007Mj-5K
	for grub-devel@gnu.org; Tue, 01 Mar 2016 14:14:17 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1aapkM-0003oG-Ss
	for grub-devel@gnu.org; Tue, 01 Mar 2016 14:14:16 -0500
Received: from mail-wm0-x229.google.com ([2a00:1450:400c:c09::229]:34086)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1aapkM-0003nt-Io
	for grub-devel@gnu.org; Tue, 01 Mar 2016 14:14:14 -0500
Received: by mail-wm0-x229.google.com with SMTP id p65so49538478wmp.1
	for <grub-devel@gnu.org>; Tue, 01 Mar 2016 11:14:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to; 
	bh=/n/eSio/BRqGtdkN6IMlJDWrsz+g5lj4EbOETdsBR4k=;
	b=bFV12geg9uSkd9R/jA7/x3Pz1h+kQNsQ+x6YlAhckxeFDuAPvnoYHHnhh8eE2o5zNh
	u2W3MySsn7jo54FWc94UPupAMSh8GyQKG19Z4b2DlCB3bL0HoHR9euwKNC6ga0hlgEx7
	9Hg6bQn23q2thlWp5cKMM20wAlMvOgGLi30UrJMA6ZB9p2SRm1TSmfrW3lJs+Bk9vYQt
	dZ1cCpiTe51JGb7gkk7mqjubR8QOGD8R5oHs7cCgxhQewl6JuRDAo+pPrQ5W0jt0BbMM
	v9A1CeyGfKRJx9xN6UGY48FS7pt8tUn72zH4cZmRBnMM+w87i8pN07SXlc0u3jfHAAoF
	v8Cw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to;
	bh=/n/eSio/BRqGtdkN6IMlJDWrsz+g5lj4EbOETdsBR4k=;
	b=VUKlYQ/DB39NnZd9XjnKnI0UcS/CwCHwfuW+fcqUFufsbRFZ2Qzd2ykBs0A1N27L0m
	ofMggWnbGsOX14zwe93A06MW6DvH+oqpM5H/KGFmYGdV19bVA1WB5oJVHgDjFaOI4plH
	0T8eOsXT8coIez4xQNnYEDjI4bN0VlV5Zr4xKXODkW5qQ1RCW071GZgkya3x6nVOBgiH
	5pvKESUDxzEf5wTyFr8x7X5Ubw5E7VnGyPxVYQtkjGLxZFHWaqtroohDhFNDB5gm8Zpn
	c4zsPtRrdrkkTCY/xkDWXiWcOK4SHEL/yCNE07nPtZ2R3q/hfS5QCzl4i0zM2/q64++Q
	1ARA==
X-Gm-Message-State: AD7BkJK8fGZEmq5fn3wSwxN2yiKG0lVywqry2SV+fTRxgNlWl9jrAZ0GNeJqTA9Kowj4J0+0EarMvsB5tLvfnQ==
X-Received: by 10.194.60.20 with SMTP id d20mr24881572wjr.109.1456859653601;
	Tue, 01 Mar 2016 11:14:13 -0800 (PST)
MIME-Version: 1.0
References: <56D30278.1090204@gmail.com> <56D32316.5040806@gmail.com>
	<56D323D3.7040909@gmail.com>
	<CAEaD8JPE9tO6FFHn1UJQsotzfSg2BoXT3hRfoZNUd13PWNAYWw@mail.gmail.com>
	<56D5E913.3090306@gmail.com>
In-Reply-To: <56D5E913.3090306@gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Tue, 01 Mar 2016 19:14:03 +0000
Message-ID: <CAEaD8JNxbdXjUAnAZ-JvpPK1S0HZCTV-Nj78=Z8Fg2iDcEAmYg@mail.gmail.com>
Subject: Re: 2.02~beta3 release
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=047d7b86c8da240158052d019275
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a00:1450:400c:c09::229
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
X-List-Received-Date: Tue, 01 Mar 2016 19:14:17 -0000

--047d7b86c8da240158052d019275
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

My mistake. I'm going to fix it

Le mar. 1 mars 2016 20:10, Andrei Borzenkov <arvidjaar@gmail.com> a =C3=A9c=
rit :

> 29.02.2016 11:16, Vladimir 'phcoder' Serbinenko =D0=BF=D0=B8=D1=88=D0=B5=
=D1=82:
> > On Sunday, February 28, 2016, Andrei Borzenkov <arvidjaar@gmail.com>
> wrote:
> >
> >> 28.02.2016 19:40, Andrei Borzenkov =D0=BF=D0=B8=D1=88=D0=B5=D1=82:
> >>> You forgot to tag GIT. I think we discussed that release tag should b=
e
> >>> signed, not sure if this is achievable.
> >>
> >> Oh, sorry, was confused that tag name pattern is different from beta2.
> >> We should pick one rule and stick to it (I do not really care which).
> >>
> >> I added signed tag in both formats now. Thank you for reminder.
> >
>
>
> Something is strange.
>
> bor@bor-Latitude-E5450:~/src/grub$ git log -n2 grub-2.02-beta3
> commit b4fc7bc2fdfbcb726e9094d8b1848b393364de77
> Merge: c4748ea 8207874
> Author: Vladimir Serbinenko <phcoder@gmail.com>
> Date:   Sun Feb 28 15:22:52 2016 +0100
>
>     Merge branch 'master' into next
>
> commit 8207874e5d0d05159fd8c531c87f0f6e4653b8a6
> Author: Vladimir Serbinenko <phcoder@gmail.com>
> Date:   Sun Feb 28 03:07:41 2016 +0100
>
>     Release 2.02~beta3
>
> bor@bor-Latitude-E5450:~/src/grub$ git log -n2 master
> commit d017ea8ede3f76aaf6b6c9dabe3e96af0eebd395
> Author: Andrei Borzenkov <arvidjaar@gmail.com>
> Date:   Sun Feb 28 21:52:08 2016 +0300
>
>     NEWS update
>
> commit 8207874e5d0d05159fd8c531c87f0f6e4653b8a6
> Author: Vladimir Serbinenko <phcoder@gmail.com>
> Date:   Sun Feb 28 03:07:41 2016 +0100
>
>     Release 2.02~beta3
>
>
> I expected tag to point to commit
> 8207874e5d0d05159fd8c531c87f0f6e4653b8a6 on master.
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--047d7b86c8da240158052d019275
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<p dir=3D"ltr">My mistake. I&#39;m going to fix it</p>
<br><div class=3D"gmail_quote"><div dir=3D"ltr">Le mar. 1 mars 2016 20:10, =
Andrei Borzenkov &lt;<a href=3D"mailto:arvidjaar@gmail.com">arvidjaar@gmail=
.com</a>&gt; a =C3=A9crit=C2=A0:<br></div><blockquote class=3D"gmail_quote"=
 style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">29=
.02.2016 11:16, Vladimir &#39;phcoder&#39; Serbinenko =D0=BF=D0=B8=D1=88=D0=
=B5=D1=82:<br>
&gt; On Sunday, February 28, 2016, Andrei Borzenkov &lt;<a href=3D"mailto:a=
rvidjaar@gmail.com" target=3D"_blank">arvidjaar@gmail.com</a>&gt; wrote:<br=
>
&gt;<br>
&gt;&gt; 28.02.2016 19:40, Andrei Borzenkov =D0=BF=D0=B8=D1=88=D0=B5=D1=82:=
<br>
&gt;&gt;&gt; You forgot to tag GIT. I think we discussed that release tag s=
hould be<br>
&gt;&gt;&gt; signed, not sure if this is achievable.<br>
&gt;&gt;<br>
&gt;&gt; Oh, sorry, was confused that tag name pattern is different from be=
ta2.<br>
&gt;&gt; We should pick one rule and stick to it (I do not really care whic=
h).<br>
&gt;&gt;<br>
&gt;&gt; I added signed tag in both formats now. Thank you for reminder.<br=
>
&gt;<br>
<br>
<br>
Something is strange.<br>
<br>
bor@bor-Latitude-E5450:~/src/grub$ git log -n2 grub-2.02-beta3<br>
commit b4fc7bc2fdfbcb726e9094d8b1848b393364de77<br>
Merge: c4748ea 8207874<br>
Author: Vladimir Serbinenko &lt;<a href=3D"mailto:phcoder@gmail.com" target=
=3D"_blank">phcoder@gmail.com</a>&gt;<br>
Date:=C2=A0 =C2=A0Sun Feb 28 15:22:52 2016 +0100<br>
<br>
=C2=A0 =C2=A0 Merge branch &#39;master&#39; into next<br>
<br>
commit 8207874e5d0d05159fd8c531c87f0f6e4653b8a6<br>
Author: Vladimir Serbinenko &lt;<a href=3D"mailto:phcoder@gmail.com" target=
=3D"_blank">phcoder@gmail.com</a>&gt;<br>
Date:=C2=A0 =C2=A0Sun Feb 28 03:07:41 2016 +0100<br>
<br>
=C2=A0 =C2=A0 Release 2.02~beta3<br>
<br>
bor@bor-Latitude-E5450:~/src/grub$ git log -n2 master<br>
commit d017ea8ede3f76aaf6b6c9dabe3e96af0eebd395<br>
Author: Andrei Borzenkov &lt;<a href=3D"mailto:arvidjaar@gmail.com" target=
=3D"_blank">arvidjaar@gmail.com</a>&gt;<br>
Date:=C2=A0 =C2=A0Sun Feb 28 21:52:08 2016 +0300<br>
<br>
=C2=A0 =C2=A0 NEWS update<br>
<br>
commit 8207874e5d0d05159fd8c531c87f0f6e4653b8a6<br>
Author: Vladimir Serbinenko &lt;<a href=3D"mailto:phcoder@gmail.com" target=
=3D"_blank">phcoder@gmail.com</a>&gt;<br>
Date:=C2=A0 =C2=A0Sun Feb 28 03:07:41 2016 +0100<br>
<br>
=C2=A0 =C2=A0 Release 2.02~beta3<br>
<br>
<br>
I expected tag to point to commit<br>
8207874e5d0d05159fd8c531c87f0f6e4653b8a6 on master.<br>
<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-devel@gnu.org<=
/a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/grub-devel</=
a><br>
</blockquote></div>

--047d7b86c8da240158052d019275--

