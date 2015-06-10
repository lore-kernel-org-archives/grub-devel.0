Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Z2ln3-0001R9-TW
	for mharc-grub-devel@gnu.org; Wed, 10 Jun 2015 15:35:58 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:55808)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Z2ln0-0001Ow-09
	for grub-devel@gnu.org; Wed, 10 Jun 2015 15:35:54 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Z2lmy-0003Cu-EL
	for grub-devel@gnu.org; Wed, 10 Jun 2015 15:35:53 -0400
Received: from mail-wi0-x22d.google.com ([2a00:1450:400c:c05::22d]:34956)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Z2lmx-0003Cp-Vl
	for grub-devel@gnu.org; Wed, 10 Jun 2015 15:35:52 -0400
Received: by wiga1 with SMTP id a1so58379859wig.0
	for <grub-devel@gnu.org>; Wed, 10 Jun 2015 12:35:51 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:cc:content-type;
	bh=Oyqxn76Bs/OgwHVBOadHNDikfkBPuyezldlHj9S3LMI=;
	b=WoRqrMfv5G6F943Ysyc7RnIkvcZTAJ9RNE17Hr+1l8qVu1ZaicMhzhzUfUiQOaZYMi
	BPGIPHxe+JP8mwcImDs0OdB34E6Im4osY/zdRs7NDeMbFq15aIrjYyv/zp9T0rLj0/fl
	DLS+4vXUozkapT1Vzbc0VbNut7BrpTFNs1c6oMKz3sK2tnfh1bVg86aVeb9ujkTc/KTZ
	EwPaY3617ti2QoIfTAmxLK5BIysj44gWZ6Ri58oiMwa5RLYjDGKp8kSGsA5h7eIHiJD0
	YXG99Tu389BGoP4Sb1n1jG09PuOwOfl2Vsp0KGHCbaD0QPoOMwU4TE9MW7I3O7UxbBzb
	OYdw==
MIME-Version: 1.0
X-Received: by 10.194.59.79 with SMTP id x15mr8796351wjq.81.1433964951354;
	Wed, 10 Jun 2015 12:35:51 -0700 (PDT)
Received: by 10.27.85.79 with HTTP; Wed, 10 Jun 2015 12:35:51 -0700 (PDT)
Received: by 10.27.85.79 with HTTP; Wed, 10 Jun 2015 12:35:51 -0700 (PDT)
In-Reply-To: <20150610223152.1c2f2564@opensuse.site>
References: <201506101829.59882.florian_kaiser@genua.de>
	<20150610223152.1c2f2564@opensuse.site>
Date: Wed, 10 Jun 2015 21:35:51 +0200
Message-ID: <CAEaD8JOEUtinnkiSDnYDwzZ75D3egqnN+DG5yJ+WGR+YAdVhrg@mail.gmail.com>
Subject: Re: [PATCH] broken ESC navigation if authentication is used
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=047d7b8737ae8bc3db05182efb74
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c05::22d
Cc: Florian Kaiser <florian_kaiser@genua.de>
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
X-List-Received-Date: Wed, 10 Jun 2015 19:35:55 -0000

--047d7b8737ae8bc3db05182efb74
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

This patch may allow to escape to shell if menu was called from context
without menu entries. This may happen inadvertently I.a. when using
configfile. You need to add an additional parameter to indicate whether
it's OK to break from menu
Le 10 juin 2015 21:32, "Andrei Borzenkov" <arvidjaar@gmail.com> a =C3=A9cri=
t :

> =D0=92 Wed, 10 Jun 2015 18:29:59 +0200
> Florian Kaiser <florian_kaiser@genua.de> =D0=BF=D0=B8=D1=88=D0=B5=D1=82:
>
> > Hi,
> >
> > we are using grub2 with authentication enabled and multiple submenus.
> > Unfortunately it is not possible to return to a previous menu with ESC
> without
> > triggering a superuser password prompt. This is not the desired behavio=
r
> in
> > my opinion.
> > I attached a patch to this email, which removes the password prompt whe=
n
> > pressing escape.
> >
>
> Looks OK; I'm not sure why this was needed in the first place - it does
> not look like it is even possible to exit primary menu.
>
> Vladimir, OK to commit?
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--047d7b8737ae8bc3db05182efb74
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<p dir=3D"ltr">This patch may allow to escape to shell if menu was called f=
rom context without menu entries. This may happen inadvertently I.a. when u=
sing configfile. You need to add an additional parameter to indicate whethe=
r it&#39;s OK to break from menu</p>
<div class=3D"gmail_quote">Le=C2=A010 juin 2015 21:32, &quot;Andrei Borzenk=
ov&quot; &lt;<a href=3D"mailto:arvidjaar@gmail.com">arvidjaar@gmail.com</a>=
&gt; a =C3=A9crit=C2=A0:<br type=3D"attribution"><blockquote class=3D"gmail=
_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:=
1ex">=D0=92 Wed, 10 Jun 2015 18:29:59 +0200<br>
Florian Kaiser &lt;<a href=3D"mailto:florian_kaiser@genua.de">florian_kaise=
r@genua.de</a>&gt; =D0=BF=D0=B8=D1=88=D0=B5=D1=82:<br>
<br>
&gt; Hi,<br>
&gt;<br>
&gt; we are using grub2 with authentication enabled and multiple submenus.<=
br>
&gt; Unfortunately it is not possible to return to a previous menu with ESC=
 without<br>
&gt; triggering a superuser password prompt. This is not the desired behavi=
or in<br>
&gt; my opinion.<br>
&gt; I attached a patch to this email, which removes the password prompt wh=
en<br>
&gt; pressing escape.<br>
&gt;<br>
<br>
Looks OK; I&#39;m not sure why this was needed in the first place - it does=
<br>
not look like it is even possible to exit primary menu.<br>
<br>
Vladimir, OK to commit?<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" target=3D"_bl=
ank">https://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
</blockquote></div>

--047d7b8737ae8bc3db05182efb74--

