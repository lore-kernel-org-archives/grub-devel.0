Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1as0g6-00019l-2x
	for mharc-grub-devel@gnu.org; Mon, 18 Apr 2016 00:20:50 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:41277)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1as0g3-0000xN-Cv
	for grub-devel@gnu.org; Mon, 18 Apr 2016 00:20:48 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1as0g2-00030F-H9
	for grub-devel@gnu.org; Mon, 18 Apr 2016 00:20:47 -0400
Received: from mail-wm0-x22e.google.com ([2a00:1450:400c:c09::22e]:32996)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1as0g2-000307-9W
	for grub-devel@gnu.org; Mon, 18 Apr 2016 00:20:46 -0400
Received: by mail-wm0-x22e.google.com with SMTP id f198so19129213wme.0
	for <grub-devel@gnu.org>; Sun, 17 Apr 2016 21:20:46 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:cc; bh=D/7EQHiTKoCe8svdFtuOgRZIe0WeMbUI9e+Jzj4vR3E=;
	b=moQvAfEZBtx1nD/fN28yIq8wBnpd5SmKJh8ibvdgdyJgTHlcmnn1SYinkUi41MaYp0
	QCmJE/hGiDBAC7oq6GZVtoqOvfsmDnVg/sBRq5k+rtxpYa5DSNa0pUFVUFt922gWOra4
	ECkR1GJVjhL136/2orcbCWCkNZzn9rKyw4HgFnbvOT8OLiv+fUSvdDGS5n02dEQ+Skha
	179/LOkpQ1AJPtp5huSqNeS5s4+ST7hU4bQ8tplcL9+xE22stOFhznfo7K8iYZPM+BRq
	QUcNKlq5Dduw3zTZtt13+XGYh4AZ/8tpxAlaWq6PqQ+3s6ecnXcOlMW1Vye7B38PortK
	Xujg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:in-reply-to:references:date
	:message-id:subject:from:to:cc;
	bh=D/7EQHiTKoCe8svdFtuOgRZIe0WeMbUI9e+Jzj4vR3E=;
	b=Ka6Yqdlb/+ghSUYXSI26w8EkQkkC9hzYhELIdzNl6xGUNuOUeAbWPMdujV2fnGQn6P
	Sl38ZFZ0YHTrEOEjrZ4NbStiIE6iGg3bAU2UAQ3j1FGcsUB1xwDt6gYKQPTbrqIAeo+I
	pvJsf2EFbIjB5kifEq49tkfJNbNaSRbo/fD8S21sjICJ5prpl8KOqc01XjAIyukw4bn6
	TM9UVklQfIo13XMd/22AEgTh6AJjASTA5abqSuzWJNTfNYiAem/AscCd0PjcgtwXKaNr
	hcQHI5RkzNmxrXTjzQ1f84GB7cNyIW5DuZLoLlzjN2gB+qQ6kH/lAu98yAGf50ln5HwB
	j1wQ==
X-Gm-Message-State: AOPr4FVjhnwUUrkg6Ilcvoiwjdpw8YGQd6pjO4tUbV7LIiM01Lie0tH2NVsuPgZChNwBfkoGncOovcQM1vlXZg==
MIME-Version: 1.0
X-Received: by 10.28.97.197 with SMTP id v188mr16925651wmb.67.1460953245733;
	Sun, 17 Apr 2016 21:20:45 -0700 (PDT)
Received: by 10.28.139.194 with HTTP; Sun, 17 Apr 2016 21:20:45 -0700 (PDT)
In-Reply-To: <570D362D.1020505@gmail.com>
References: <CAEaD8JPQdPkLWQjNpp2YX3KZJiFuA0bGKkNz7dzhVFHSYg068A@mail.gmail.com>
	<570D362D.1020505@gmail.com>
Date: Mon, 18 Apr 2016 06:20:45 +0200
Message-ID: <CAEaD8JMyM4fo=Z_oswp3j70ojnFbTHLioGi=0g3xBjkPk4deQw@mail.gmail.com>
Subject: Re: Bugs and tasks for 2.02[~rc1]
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Colin Watson <cjwatson@debian.org>, Peter Jones <pjones@redhat.com>, 
	Andrey Borzenkov <arvidjaar@gmail.com>
Content-Type: multipart/alternative; boundary=001a1148eec63ed7fd0530baafa6
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a00:1450:400c:c09::22e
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
X-List-Received-Date: Mon, 18 Apr 2016 04:20:48 -0000

--001a1148eec63ed7fd0530baafa6
Content-Type: text/plain; charset=UTF-8

On Wednesday, April 13, 2016, Bruce Dubbs <bruce.dubbs@gmail.com> wrote:

> Vladimir 'phcoder' Serbinenko wrote:
>
>> Hello, all. I went through the list of bugs and created a shortlist of
>> bugs
>> that need to be looked at for 2.02. I have marked them with
>> plan_release_id
>> set to 2.02.
>>
>
> [snip]
>
> I would like to come up with a complete list of 2.02 blockers in one week
>> time, so that we can have a reasonable timeline
>>
>
> Is there an updated list of blockers?  Is there a time estimate for the
> 2.02 release?
>
> I update google doc as I go

>   -- Bruce
>
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>


-- 
Regards
Vladimir 'phcoder' Serbinenko

--001a1148eec63ed7fd0530baafa6
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<br><br>On Wednesday, April 13, 2016, Bruce Dubbs &lt;<a href=3D"mailto:bru=
ce.dubbs@gmail.com">bruce.dubbs@gmail.com</a>&gt; wrote:<br><blockquote cla=
ss=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;pa=
dding-left:1ex">Vladimir &#39;phcoder&#39; Serbinenko wrote:<br>
<blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1p=
x #ccc solid;padding-left:1ex">
Hello, all. I went through the list of bugs and created a shortlist of bugs=
<br>
that need to be looked at for 2.02. I have marked them with plan_release_id=
<br>
set to 2.02.<br>
</blockquote>
<br>
[snip]<br>
<br>
<blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1p=
x #ccc solid;padding-left:1ex">
I would like to come up with a complete list of 2.02 blockers in one week<b=
r>
time, so that we can have a reasonable timeline<br>
</blockquote>
<br>
Is there an updated list of blockers?=C2=A0 Is there a time estimate for th=
e 2.02 release?<br>
<br></blockquote><div>I update google doc as I go=C2=A0</div><blockquote cl=
ass=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;p=
adding-left:1ex">
=C2=A0 -- Bruce<br>
<br>
<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a>Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" target=3D"_bl=
ank">https://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
</blockquote><br><br>-- <br>Regards<br>Vladimir &#39;phcoder&#39; Serbinenk=
o<br><br>

--001a1148eec63ed7fd0530baafa6--

