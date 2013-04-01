Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1UMd96-0000R2-HF
	for mharc-grub-devel@gnu.org; Mon, 01 Apr 2013 07:43:28 -0400
Received: from eggs.gnu.org ([208.118.235.92]:51704)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lavrin@gmail.com>) id 1UMd8z-0000Qm-HS
	for grub-devel@gnu.org; Mon, 01 Apr 2013 07:43:26 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <lavrin@gmail.com>) id 1UMd8v-0001Uy-Dr
	for grub-devel@gnu.org; Mon, 01 Apr 2013 07:43:21 -0400
Received: from mail-pb0-f42.google.com ([209.85.160.42]:45737)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lavrin@gmail.com>) id 1UMd8v-0001Uq-6q
	for grub-devel@gnu.org; Mon, 01 Apr 2013 07:43:17 -0400
Received: by mail-pb0-f42.google.com with SMTP id up7so501566pbc.29
	for <grub-devel@gnu.org>; Mon, 01 Apr 2013 04:43:16 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:x-received:in-reply-to:references:date:message-id
	:subject:from:to:content-type;
	bh=yf3+plzwrU8TPZr8d6GLJpRd28WxCNcPLen3E1IwD2o=;
	b=y6ck5rtDIv6e3Cj44HR8yvDpQ0tf8hFdZi9x6leMlgeGw7GGEruHPTlYEBwT3yLCjr
	jpgwj8UazT87Ib4nb+UfKkO4bQYJ5YRv6byPFW/hcovCriiqmvXA5NdzY/HSuhSChZs+
	m7P0osBUBasB/Xd+87Od88oVKiwVpL2V6EZZSQ98m8aoh1EX4dpgUYJ+/A2TwcM84Zn4
	lVjikcMIiTckknO+UnHI8scbAzLd6X6iP0kXrr5dWejbGjqkmbfUV1SRZLxlQEP8MxhK
	I9t6ciMkSOpBRyfi+gfpULpQibhfRuuSk0o88NGbgDEG7eqxmCrTW18wDwdJNDsPkf5K
	bLDw==
MIME-Version: 1.0
X-Received: by 10.68.226.201 with SMTP id ru9mr17819833pbc.102.1364816596041; 
	Mon, 01 Apr 2013 04:43:16 -0700 (PDT)
Received: by 10.70.15.226 with HTTP; Mon, 1 Apr 2013 04:43:15 -0700 (PDT)
In-Reply-To: <5158D082.9080008@gmail.com>
References: <CAG=dCO3baBCPAdu7HjkktVsJb3YsfTb16BR_erYGJP27osioMQ@mail.gmail.com>
	<5158D082.9080008@gmail.com>
Date: Mon, 1 Apr 2013 13:43:15 +0200
Message-ID: <CAG=dCO3EYjXz-jWaTTcT4JBjyvjdMyxSn7mkD9bJj01OFh1ZYw@mail.gmail.com>
Subject: Re: [PATCH] Add DragonFly BSD disklabel64 support
From: =?UTF-8?Q?Rados=C5=82aw_Szymczyszyn?= <lavrin@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=e89a8ff249dd64064104d94b2036
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [fuzzy]
X-Received-From: 209.85.160.42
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
X-List-Received-Date: Mon, 01 Apr 2013 11:43:26 -0000

--e89a8ff249dd64064104d94b2036
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

2013/4/1 Vladimir '=CF=86-coder/phcoder' Serbinenko <phcoder@gmail.com>

> On 26.03.2013 15:44, Rados=C5=82aw Szymczyszyn wrote:
>
> > +      if (! (dpart.boffset && dpart.bsize))
> > +     continue;
>
> Why do you exclude partitions starting at 0?
>

Sorry, my mistake. The contract says that "an uninitialized partition has a
boffset and bsize of 0." So the correct condition would be (!
(dpart.boffset || dpart.bsize)), but given that a zero-sized partition is
of little use it's best to just use (dpart.bsize =3D=3D 0).

--e89a8ff249dd64064104d94b2036
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div class=3D"gmail_extra"><div class=3D"gmail_quote">2013=
/4/1 Vladimir &#39;=CF=86-coder/phcoder&#39; Serbinenko <span dir=3D"ltr">&=
lt;<a href=3D"mailto:phcoder@gmail.com" target=3D"_blank">phcoder@gmail.com=
</a>&gt;</span><br>
<blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1p=
x #ccc solid;padding-left:1ex">On 26.03.2013 15:44, Rados=C5=82aw Szymczysz=
yn wrote:<br>
<br>
&gt; + =C2=A0 =C2=A0 =C2=A0if (! (dpart.boffset &amp;&amp; dpart.bsize))<br=
>
&gt; + =C2=A0 =C2=A0 continue;<br>
<br>
Why do you exclude partitions starting at 0?<br></blockquote><div><br>Sorry=
, my mistake. The contract says that &quot;an uninitialized partition has a=
 boffset and bsize of 0.&quot; So the correct condition would be (! (dpart.=
boffset || dpart.bsize)), but given that a zero-sized partition is of littl=
e use it&#39;s best to just use (dpart.bsize =3D=3D 0).<br>
</div></div></div></div>

--e89a8ff249dd64064104d94b2036--

