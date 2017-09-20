Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1duiMI-0003uY-EA
	for mharc-grub-devel@gnu.org; Wed, 20 Sep 2017 13:00:22 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:42120)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <inisider@gmail.com>) id 1duiMF-0003sa-Mi
	for grub-devel@gnu.org; Wed, 20 Sep 2017 13:00:21 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <inisider@gmail.com>) id 1duiM5-0001VG-UQ
	for grub-devel@gnu.org; Wed, 20 Sep 2017 13:00:19 -0400
Received: from mail-it0-x229.google.com ([2607:f8b0:4001:c0b::229]:52083)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <inisider@gmail.com>) id 1duiM5-0001Uf-OI
	for grub-devel@gnu.org; Wed, 20 Sep 2017 13:00:09 -0400
Received: by mail-it0-x229.google.com with SMTP id o200so3751279itg.0
	for <grub-devel@gnu.org>; Wed, 20 Sep 2017 10:00:09 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to; 
	bh=WBKOo5/nQ7daoaRuyptLf750tUaJRWBhEoQ9+3l6h4g=;
	b=fLxO7bw5WuBIsknO1I9NzMj75///KiHMiX6F+EQmLdohy5PLBTugXhFkn0ANL4fu1D
	EPoFdcHleA6P871lmp4f3aCgFEMDuL+SaZ2NE6H4SjU9d2RsFCV1YnAnCe09ty0OYppg
	wYlBz1BznS4XJZ9JsshvA1RrJXW+gyxHAnx0wjNcKFKoU5aTr+Z3iTSNVh6zD/yeiAqS
	SRugwS3W/arJFGLfdt/HxF2Ii+FVG+DhlM1wvg54kpLd/TZMWMixtqsgZ91fGy7u1SwW
	wq7QckFJp96wnlSNq14E01O8fBonWy9vNOZmYbIYZJb4ptDICHiYD1g12TgTIA6Ep0v8
	DGoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to;
	bh=WBKOo5/nQ7daoaRuyptLf750tUaJRWBhEoQ9+3l6h4g=;
	b=YZuwPJWZCAFBt7hHiFjLIm4B/6w7aR+7YICqtw8AEByApZKuwOF4kJnefqfbyJZu8F
	P7+bjaydW1BIxp4fkDeZqkJ8wmhihNJELt1u1yXKfE6l4LZPqIiTih9PgWjTXBjw/Rpy
	ensO5o3P/2NjjdMus/K3FSjM7bOt18rIdiOT16E8m+OGA8ELHS4DGHMoLyb1M5PN2prU
	364wNorfOIObVcQnbP2KLPLGVhMjrml7QUIdlFIF8OUwZuWeqMAeXj5V0ygvCzIQjJwb
	FaNd7Uy5IyNFgKJRfsOiC5IIUa6VxU+bmYBpgpVuWvuGXIhfDf/qzVvkFaJzcfnM1rcz
	XMrg==
X-Gm-Message-State: AHPjjUi5DEauqbBqrNX1DIx32IXV3daUsgCfnwR51eEFQImovT+u/jTr
	0Js1UQDnqVnrbpqZz/3dE34+nxluCIa4AvePik2L4QYd
X-Google-Smtp-Source: AOwi7QBlXkxbujmCzENfXiqW5MV6sY0scDiySHe25KOyfa7ufc5uG+P+Vw6gtQoCCNK20yvPu8tvNOXJZ7BaCMFZPMQ=
X-Received: by 10.36.179.79 with SMTP id z15mr4032082iti.26.1505926808710;
	Wed, 20 Sep 2017 10:00:08 -0700 (PDT)
MIME-Version: 1.0
References: <mailman.29.1505923208.29565.grub-devel@gnu.org>
In-Reply-To: <mailman.29.1505923208.29565.grub-devel@gnu.org>
From: Oleksii Kurochko <inisider@gmail.com>
Date: Wed, 20 Sep 2017 16:59:58 +0000
Message-ID: <CAFgOgh+aBnWtpxViumefOHbFjJGFcVCEND-_VxAQTYcR8mH8pg@mail.gmail.com>
Subject: Re: Grub-devel Digest, Vol 163, Issue 18
To: grub-devel@gnu.org
Content-Type: multipart/alternative; boundary="f403043a6f5c7db4dd0559a1e897"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2607:f8b0:4001:c0b::229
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
X-List-Received-Date: Wed, 20 Sep 2017 17:00:21 -0000

--f403043a6f5c7db4dd0559a1e897
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

After all there is only one interrupt controller, keyboard, PCI bus,
video card, etc (at least usually).

Generally this is not problem because of each CPU has own APIC and we can
handle some interrupts in one OS and some in other OS.


=D1=81=D1=80, 20 =D1=81=D0=B5=D0=BD=D1=82. 2017 =D0=B3. =D0=B2 19:01, <grub=
-devel-request@gnu.org>:

> Send Grub-devel mailing list submissions to
>         grub-devel@gnu.org
>
> To subscribe or unsubscribe via the World Wide Web, visit
>         https://lists.gnu.org/mailman/listinfo/grub-devel
> or, via email, send a message with subject or body 'help' to
>         grub-devel-request@gnu.org
>
> You can reach the person managing the list at
>         grub-devel-owner@gnu.org
>
> When replying, please edit your Subject line so it is more specific
> than "Re: Contents of Grub-devel digest..."
>
>
> Today's Topics:
>
>    1. Boot 2 Linux simultineously (Oleksii Kurochko)
>    2. Re: Boot 2 Linux simultineously (Lennart Sorensen)
>
>
> ----------------------------------------------------------------------
>
> Message: 1
> Date: Wed, 20 Sep 2017 12:20:54 +0000
> From: Oleksii Kurochko <inisider@gmail.com>
> To: grub-devel@gnu.org
> Subject: Boot 2 Linux simultineously
> Message-ID:
>         <
> CAFgOghK3qPz0O4ijAKcXRVci+_GekzZrrPpwfBY-NF+VFw2CMQ@mail.gmail.com>
> Content-Type: text/plain; charset=3D"utf-8"
>
> Hello.
>
> I want to boot on each processor ( 2 CPUs ) Linux kernel.
>
> By fast looking on it I did not see any SMP patches.
> Is it some SMP support in the GRUB?
>
> With best regards,
>  inisider
> -------------- next part --------------
> An HTML attachment was scrubbed...
> URL: <
> http://lists.gnu.org/archive/html/grub-devel/attachments/20170920/321a677=
2/attachment.html
> >
>
> ------------------------------
>
> Message: 2
> Date: Wed, 20 Sep 2017 10:43:17 -0400
> From: lsorense@csclub.uwaterloo.ca (Lennart Sorensen)
> To: The development of GNU GRUB <grub-devel@gnu.org>
> Subject: Re: Boot 2 Linux simultineously
> Message-ID: <20170920144317.ttouj73e74257ws6@csclub.uwaterloo.ca>
> Content-Type: text/plain; charset=3Dus-ascii
>
> On Wed, Sep 20, 2017 at 12:20:54PM +0000, Oleksii Kurochko wrote:
> > I want to boot on each processor ( 2 CPUs ) Linux kernel.
> >
> > By fast looking on it I did not see any SMP patches.
> > Is it some SMP support in the GRUB?
>
> You can only boot one OS on a machine unless you use virtualization.
>
> After all there is only one interrupt controller, keyboard, PCI bus,
> video card, etc (at least usually).
>
> grub boots one OS since that is all you can do on normal hardware.
>
> --
> Len Sorensen
>
>
>
> ------------------------------
>
> Subject: Digest Footer
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>
>
> ------------------------------
>
> End of Grub-devel Digest, Vol 163, Issue 18
> *******************************************
>

--f403043a6f5c7db4dd0559a1e897
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div>After all there is only one interrupt controller, key=
board, PCI bus,<br>
video card, etc (at least usually).<br><br></div>Generally this is not prob=
lem because of each CPU has own APIC and we can handle some interrupts in o=
ne OS and some in other OS.<br><br></div><br><div class=3D"gmail_quote"><di=
v dir=3D"ltr">=D1=81=D1=80, 20 =D1=81=D0=B5=D0=BD=D1=82. 2017 =D0=B3. =D0=
=B2 19:01, &lt;<a href=3D"mailto:grub-devel-request@gnu.org">grub-devel-req=
uest@gnu.org</a>&gt;:<br></div><blockquote class=3D"gmail_quote" style=3D"m=
argin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">Send Grub-dev=
el mailing list submissions to<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 <a href=3D"mailto:grub-devel@gnu.org" target=3D=
"_blank">grub-devel@gnu.org</a><br>
<br>
To subscribe or unsubscribe via the World Wide Web, visit<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 <a href=3D"https://lists.gnu.org/mailman/listin=
fo/grub-devel" rel=3D"noreferrer" target=3D"_blank">https://lists.gnu.org/m=
ailman/listinfo/grub-devel</a><br>
or, via email, send a message with subject or body &#39;help&#39; to<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 <a href=3D"mailto:grub-devel-request@gnu.org" t=
arget=3D"_blank">grub-devel-request@gnu.org</a><br>
<br>
You can reach the person managing the list at<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 <a href=3D"mailto:grub-devel-owner@gnu.org" tar=
get=3D"_blank">grub-devel-owner@gnu.org</a><br>
<br>
When replying, please edit your Subject line so it is more specific<br>
than &quot;Re: Contents of Grub-devel digest...&quot;<br>
<br>
<br>
Today&#39;s Topics:<br>
<br>
=C2=A0 =C2=A01. Boot 2 Linux simultineously (Oleksii Kurochko)<br>
=C2=A0 =C2=A02. Re: Boot 2 Linux simultineously (Lennart Sorensen)<br>
<br>
<br>
----------------------------------------------------------------------<br>
<br>
Message: 1<br>
Date: Wed, 20 Sep 2017 12:20:54 +0000<br>
From: Oleksii Kurochko &lt;<a href=3D"mailto:inisider@gmail.com" target=3D"=
_blank">inisider@gmail.com</a>&gt;<br>
To: <a href=3D"mailto:grub-devel@gnu.org" target=3D"_blank">grub-devel@gnu.=
org</a><br>
Subject: Boot 2 Linux simultineously<br>
Message-ID:<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 &lt;<a href=3D"mailto:CAFgOghK3qPz0O4ijAKcXRVci=
%2B_GekzZrrPpwfBY-NF%2BVFw2CMQ@mail.gmail.com" target=3D"_blank">CAFgOghK3q=
Pz0O4ijAKcXRVci+_GekzZrrPpwfBY-NF+VFw2CMQ@mail.gmail.com</a>&gt;<br>
Content-Type: text/plain; charset=3D&quot;utf-8&quot;<br>
<br>
Hello.<br>
<br>
I want to boot on each processor ( 2 CPUs ) Linux kernel.<br>
<br>
By fast looking on it I did not see any SMP patches.<br>
Is it some SMP support in the GRUB?<br>
<br>
With best regards,<br>
=C2=A0inisider<br>
-------------- next part --------------<br>
An HTML attachment was scrubbed...<br>
URL: &lt;<a href=3D"http://lists.gnu.org/archive/html/grub-devel/attachment=
s/20170920/321a6772/attachment.html" rel=3D"noreferrer" target=3D"_blank">h=
ttp://lists.gnu.org/archive/html/grub-devel/attachments/20170920/321a6772/a=
ttachment.html</a>&gt;<br>
<br>
------------------------------<br>
<br>
Message: 2<br>
Date: Wed, 20 Sep 2017 10:43:17 -0400<br>
From: <a href=3D"mailto:lsorense@csclub.uwaterloo.ca" target=3D"_blank">lso=
rense@csclub.uwaterloo.ca</a> (Lennart Sorensen)<br>
To: The development of GNU GRUB &lt;<a href=3D"mailto:grub-devel@gnu.org" t=
arget=3D"_blank">grub-devel@gnu.org</a>&gt;<br>
Subject: Re: Boot 2 Linux simultineously<br>
Message-ID: &lt;<a href=3D"mailto:20170920144317.ttouj73e74257ws6@csclub.uw=
aterloo.ca" target=3D"_blank">20170920144317.ttouj73e74257ws6@csclub.uwater=
loo.ca</a>&gt;<br>
Content-Type: text/plain; charset=3Dus-ascii<br>
<br>
On Wed, Sep 20, 2017 at 12:20:54PM +0000, Oleksii Kurochko wrote:<br>
&gt; I want to boot on each processor ( 2 CPUs ) Linux kernel.<br>
&gt;<br>
&gt; By fast looking on it I did not see any SMP patches.<br>
&gt; Is it some SMP support in the GRUB?<br>
<br>
You can only boot one OS on a machine unless you use virtualization.<br>
<br>
After all there is only one interrupt controller, keyboard, PCI bus,<br>
video card, etc (at least usually).<br>
<br>
grub boots one OS since that is all you can do on normal hardware.<br>
<br>
--<br>
Len Sorensen<br>
<br>
<br>
<br>
------------------------------<br>
<br>
Subject: Digest Footer<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-devel@gnu.org<=
/a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/grub-devel</=
a><br>
<br>
<br>
------------------------------<br>
<br>
End of Grub-devel Digest, Vol 163, Issue 18<br>
*******************************************<br>
</blockquote></div>

--f403043a6f5c7db4dd0559a1e897--

