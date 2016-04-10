Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1apGO0-0004QJ-NI
	for mharc-grub-devel@gnu.org; Sun, 10 Apr 2016 10:30:48 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:39707)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1apGNx-0004MO-Te
	for grub-devel@gnu.org; Sun, 10 Apr 2016 10:30:47 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1apGNw-0006U3-KT
	for grub-devel@gnu.org; Sun, 10 Apr 2016 10:30:45 -0400
Received: from mail-wm0-x233.google.com ([2a00:1450:400c:c09::233]:34444)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1apGNw-0006TQ-AI
	for grub-devel@gnu.org; Sun, 10 Apr 2016 10:30:44 -0400
Received: by mail-wm0-x233.google.com with SMTP id l6so115529798wml.1
	for <grub-devel@gnu.org>; Sun, 10 Apr 2016 07:30:43 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to; 
	bh=i/OvFs5qbIbIEvZmGcbqQ0nC2A25b1RCs1m78IsSna4=;
	b=QztIH/rOgSJ9/Rn1+DDHJe1yosUIfXX4MCYH92AZ35TMtRvPlZWbkP//tn7DpR7tU2
	w0DnOuhqCFcW8CLV5ytUHI2jBQ5Juk6AMXLoCVQ9Cdgt48cz1XGzIP46xx/YFFwLVFF0
	Wrv87OEe5W4BJpHN8gzLbKy+KwVjYauBxWaT+q9EiyH36lHiA3acfuzKTStYgPr+kYTc
	8M/JdYdpuIVNpc/0Oc66TDEhviWsAANmWW14ocPC9WWhtaGCQnF0x3EQmCz3pVfpgWcQ
	5SKTG9Xxfc/IMOMRwvPGeFbO3e4PNjb/DHu2d+Qtbg/00itrc1bX9HnN/KokwCCZu3Bf
	wdlw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to;
	bh=i/OvFs5qbIbIEvZmGcbqQ0nC2A25b1RCs1m78IsSna4=;
	b=Wnr0+b3tIxEe0s81tg2893bmcIKWtTnYtpqYlXdEA49i0YkGTlaHbIwINk3hqLbn5y
	P43pUZg/rO7UYdjJorvQj6CJfnKOUjsQj8r3vyJOTQnVvt9r2Shfm/UH4dVjfGhfsU9Q
	sQlSG9+1srKpGM67WJKSRtIUWl1KhXbTPlVeEJaX6if66vh3fOLxXHJe8ZnV0sV5JupF
	FI4JAKx9/+cYxoNWq491Ou0+sNnkGm9/19cuPXPHU9aCWuBRb5b9ON+/Ftq43Cv8Cnv7
	o0wPFGLArV6uAfL09mUIq4MNkmi6pZgg0fZZFmdnXY5GDlw2UN9BEqtiL9vuw+SfZcZ7
	yyvg==
X-Gm-Message-State: AD7BkJItpybdp+YyUQFOylaz7MG8a//3nYimXd3a8zHwZQQUhdUlW32iYT5QTQn83nMr3kmuAml4auRlY9591g==
X-Received: by 10.194.121.136 with SMTP id lk8mr20482471wjb.92.1460298643214; 
	Sun, 10 Apr 2016 07:30:43 -0700 (PDT)
MIME-Version: 1.0
References: <570A5AB8.7040901@akeo.ie>
In-Reply-To: <570A5AB8.7040901@akeo.ie>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Sun, 10 Apr 2016 14:30:33 +0000
Message-ID: <CAEaD8JNm61wut+sFkc104FP0pj-Y8FVa_dzpjEgGbRikxZ6vZw@mail.gmail.com>
Subject: Re: [PATCH] fs: remove implicit compiler calls to memset/memcpy
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=089e01227f42e519dc0530224563
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a00:1450:400c:c09::233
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
X-List-Received-Date: Sun, 10 Apr 2016 14:30:47 -0000

--089e01227f42e519dc0530224563
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Le dim. 10 avr. 2016 15:53, Pete Batard <pete@akeo.ie> a =C3=A9crit :

> Hi,
>
> I am using the GRUB codebase to build generic read-only EFI file system
> drivers [1] and during that process, I found that some compilers (e.g.
> MSVC, but most likely others) may insert implicit calls to memset/memcpy
> when initializing or copying structure content, which defeats the use of
> grub_memset/grub_memcpy as well as the avoidance of standard libraries.
>
We alias memcpy/memset to their grub equivalents because of this. Why is
the same solution not suitable for you? Where compiler inserts those
references is unpredictable.

>
> This patch ensures that grub_memset/grub_memcpy are used where required
> in the file system sources (as well as some corollary files).
>
> The patch also removes unnecessary trailing whitespaces for the affected
> files.
>
> A couple of additional notes:
>
> * The patch also removes page breaks on some files as this is something
> my git client (TortoiseGit) does automatically on its own and that
> doesn't seem to be configurable. I do hope that this isn't a deal
> breaker, as it would be a major PITA for me to rework patches to keep
> the breaks in, and I kind of fail to see why we'd want to keep them in
> the sources.
>
> * Yes, the 'const char nl[2] =3D "\n";' in misc.h does generate an
> implicit memcpy(), at least with MSVC for ARM. For what is worth, every
> non whitespace change that was applied in this patch stems from looking
> at the generated assembly, and isolating the memset/memcpy references.
>
> * In zfs.c, you'll see that some function calls had to be modified to
> get their parameters by reference, as passing them by value was also
> generating implicit memcpy calls.
>
> Regards,
>
> /Pete
>
> [1] https://github.com/pbatard/efifs
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--089e01227f42e519dc0530224563
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<br><br><div class=3D"gmail_quote"><div dir=3D"ltr">Le dim. 10 avr. 2016 15=
:53, Pete Batard &lt;<a href=3D"mailto:pete@akeo.ie">pete@akeo.ie</a>&gt; a=
 =C3=A9crit=C2=A0:<br></div><blockquote class=3D"gmail_quote" style=3D"marg=
in:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">Hi,<br>
<br>
I am using the GRUB codebase to build generic read-only EFI file system<br>
drivers [1] and during that process, I found that some compilers (e.g.<br>
MSVC, but most likely others) may insert implicit calls to memset/memcpy<br=
>
when initializing or copying structure content, which defeats the use of<br=
>
grub_memset/grub_memcpy as well as the avoidance of standard libraries.<br>=
</blockquote></div><div>We alias memcpy/memset to their grub equivalents be=
cause of this. Why is the same solution not suitable for you? Where compile=
r inserts those references is unpredictable.=C2=A0</div><div class=3D"gmail=
_quote"><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border=
-left:1px #ccc solid;padding-left:1ex">
<br>
This patch ensures that grub_memset/grub_memcpy are used where required<br>
in the file system sources (as well as some corollary files).<br>
<br>
The patch also removes unnecessary trailing whitespaces for the affected<br=
>
files.<br>
<br>
A couple of additional notes:<br>
<br>
* The patch also removes page breaks on some files as this is something<br>
my git client (TortoiseGit) does automatically on its own and that<br>
doesn&#39;t seem to be configurable. I do hope that this isn&#39;t a deal<b=
r>
breaker, as it would be a major PITA for me to rework patches to keep<br>
the breaks in, and I kind of fail to see why we&#39;d want to keep them in<=
br>
the sources.<br>
<br>
* Yes, the &#39;const char nl[2] =3D &quot;\n&quot;;&#39; in misc.h does ge=
nerate an<br>
implicit memcpy(), at least with MSVC for ARM. For what is worth, every<br>
non whitespace change that was applied in this patch stems from looking<br>
at the generated assembly, and isolating the memset/memcpy references.<br>
<br>
* In zfs.c, you&#39;ll see that some function calls had to be modified to<b=
r>
get their parameters by reference, as passing them by value was also<br>
generating implicit memcpy calls.<br>
<br>
Regards,<br>
<br>
/Pete<br>
<br>
[1] <a href=3D"https://github.com/pbatard/efifs" rel=3D"noreferrer" target=
=3D"_blank">https://github.com/pbatard/efifs</a><br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-devel@gnu.org<=
/a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/grub-devel</=
a><br>
</blockquote></div>

--089e01227f42e519dc0530224563--

