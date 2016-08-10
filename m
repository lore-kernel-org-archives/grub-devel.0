Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1bXVws-0006UM-U9
	for mharc-grub-devel@gnu.org; Wed, 10 Aug 2016 12:01:42 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:52703)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1bXVwn-0006Q0-Nd
	for grub-devel@gnu.org; Wed, 10 Aug 2016 12:01:41 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1bXVwi-0000Kg-6l
	for grub-devel@gnu.org; Wed, 10 Aug 2016 12:01:36 -0400
Received: from mail-wm0-x22c.google.com ([2a00:1450:400c:c09::22c]:36376)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>)
	id 1bXVwh-0000KK-Sn; Wed, 10 Aug 2016 12:01:32 -0400
Received: by mail-wm0-x22c.google.com with SMTP id q128so102806805wma.1;
	Wed, 10 Aug 2016 09:01:31 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to; 
	bh=STMuR2aH57G7AlTiVI31EthPSSyQUriCZ6pbNh52GqY=;
	b=emNbfuSW8+RZYhARCvtM+uuAreJWB3Pt0XvRNqyeSIPphIDXfEPY+R4xRWzAdkYDdy
	RnVUYm1xzpgbdo2Ohh1GSQ8G6Xg9qcnQ/6aeWvFkxMQaCV95ji8Q8tDOrc5tf2ES8U2N
	pJo4nY6QW8vMmn7C1IPzRvSMHjl20RDXYNEVFhWTGEqug+tq9pT9vfWLNDoI4/qKCDAb
	6/ayBIhH4Dobq2/Es31plIpHEixCMNMI90TrL1Klx05dzrLUWCdUd2ANVVxGmaXtm+lU
	PWRntZtW7PzReUmNQ42pdTKS14CfCowV24dgJBosOzNeYeoXJ4m6awEoNLbNxHmDprnf
	3qoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to;
	bh=STMuR2aH57G7AlTiVI31EthPSSyQUriCZ6pbNh52GqY=;
	b=NThl+sf+SJml2YxW9uxHP1/YAwk9pEwSpbLeRFqwsO19ah60TDZ260I+EMo3GaKn/h
	c+UVSJNifNPoszdZw2KTP/Fz8JkEE/3zKqy7q5ektKySHc5w3fS47FcVOZgPSlZ24AA6
	4nqehz6QH0ZiI5TeroecUTTFMHj+HMWxwR0tJ+9nTrd+e1FjRgIaF5lFlZwAc4h0IDix
	xnfC4aN/eiTCUDPAWJPASX7cSKMEI5ExrA52Y5NO/YYsi7Y6GBpco8DkaqNSTUJZ6rLD
	H6yL84lANsqroeK8VOobvpOC87o5ERDlELljkomhFh8LPOcUm7w+eu2bAiWZxSgQApvt
	VE/g==
X-Gm-Message-State: AEkoousNjD3zpD93J2BuFe/6JgagKyOrgZ0g9ds0T9SfhKSQGTfgmKvDK+BWXxkHpQ371jc1aqExjxK+nm2alw==
X-Received: by 10.194.47.100 with SMTP id c4mr4650741wjn.34.1470844890851;
	Wed, 10 Aug 2016 09:01:30 -0700 (PDT)
MIME-Version: 1.0
References: <CAMi+fE=8sj9KLmT6WxaaZ8bA+yk_Q4Sa7+-ukiqJEk1PWPXfNA@mail.gmail.com>
	<5715A73F.3070404@gmail.com>
In-Reply-To: <5715A73F.3070404@gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Wed, 10 Aug 2016 16:01:20 +0000
Message-ID: <CAEaD8JM=rKjdURu+Jhc-RHDG=+FhyQrwYtPEiGvHJuatzqHsJA@mail.gmail.com>
Subject: Re: Is objconv a requirement for building Grub?
To: The development of GNU GRUB <grub-devel@gnu.org>,
	Eric Andrew Lewis <eric.andrew.lewis@gmail.com>, help-grub@gnu.org
Content-Type: multipart/alternative; boundary=047d7b86ebec3d6e9b0539b9c38a
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a00:1450:400c:c09::22c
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
X-List-Received-Date: Wed, 10 Aug 2016 16:01:42 -0000

--047d7b86ebec3d6e9b0539b9c38a
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Le Tue, Apr 19, 2016 =C3=A0 5:34 AM, Andrei Borzenkov <arvidjaar@gmail.com>=
 a
=C3=A9crit :

> That's more in place on grub-devel.
>
> 19.04.2016 03:27, Eric Andrew Lewis =D0=BF=D0=B8=D1=88=D0=B5=D1=82:
> > I'm trying to build a patched version of Grub from source on a Mac. I'v=
e
> > installed all the requirements in the INSTALL file, but got an error
> while
> > running ./configure
> >
> > configure: error: objconv not found which is required when building wit=
h
> > apple compiler
>
> obconv is used when using Apple linker instead of GNU ld (mesage is
> misleading here). If you installed all requirements, you should also
> have binutils which includes GNU ld and GCC. In this case any reason you
> do not use them?
>
> We use whatever compiler and linker user asked us to use.
We check if -Wl,-melf_i386 is supported. If it is we just use it. If not we
try to use apple compiler+objconv. So you need to check that your setup
supports -Wl,-melf_i386.

> I suppose it is possible to build grub using native Apple cc/ld, in
> which case it probably becomes relevant.
>
> > I assume I should install objconv <
> http://www.agner.org/optimize/#objconv>?
> > If so, can we add this to the Requirements list?
> >
>
> Sure, I just wonder if someone can name more specific version requirement=
s.
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--047d7b86ebec3d6e9b0539b9c38a
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><br><br><div class=3D"gmail_quote"><div dir=3D"ltr">Le=C2=
=A0Tue, Apr 19, 2016 =C3=A0=C2=A05:34 AM, Andrei Borzenkov &lt;<a href=3D"m=
ailto:arvidjaar@gmail.com">arvidjaar@gmail.com</a>&gt; a =C3=A9crit=C2=A0:<=
br></div><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;borde=
r-left:1px #ccc solid;padding-left:1ex">That&#39;s more in place on grub-de=
vel.<br>
<br>
19.04.2016 03:27, Eric Andrew Lewis =D0=BF=D0=B8=D1=88=D0=B5=D1=82:<br>
&gt; I&#39;m trying to build a patched version of Grub from source on a Mac=
. I&#39;ve<br>
&gt; installed all the requirements in the INSTALL file, but got an error w=
hile<br>
&gt; running ./configure<br>
&gt;<br>
&gt; configure: error: objconv not found which is required when building wi=
th<br>
&gt; apple compiler<br>
<br>
obconv is used when using Apple linker instead of GNU ld (mesage is<br>
misleading here). If you installed all requirements, you should also<br>
have binutils which includes GNU ld and GCC. In this case any reason you<br=
>
do not use them?<br>
<br></blockquote><div>We use whatever compiler and linker user asked us to =
use.</div><div>We check if -Wl,-melf_i386 is supported. If it is we just us=
e it. If not we try to use apple compiler+objconv. So you need to check tha=
t your setup supports -Wl,-melf_i386.</div><blockquote class=3D"gmail_quote=
" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">
I suppose it is possible to build grub using native Apple cc/ld, in<br>
which case it probably becomes relevant.<br>
<br>
&gt; I assume I should install objconv &lt;<a href=3D"http://www.agner.org/=
optimize/#objconv" rel=3D"noreferrer" target=3D"_blank">http://www.agner.or=
g/optimize/#objconv</a>&gt;?<br>
&gt; If so, can we add this to the Requirements list?<br>
&gt;<br>
<br>
Sure, I just wonder if someone can name more specific version requirements.=
<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-devel@gnu.org<=
/a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/grub-devel</=
a><br>
</blockquote></div></div>

--047d7b86ebec3d6e9b0539b9c38a--

