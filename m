Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1d8Zro-000182-IW
	for mharc-grub-devel@gnu.org; Wed, 10 May 2017 18:13:56 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:45595)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1d8Zrm-00016l-04
	for grub-devel@gnu.org; Wed, 10 May 2017 18:13:55 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1d8Zrl-0005hw-03
	for grub-devel@gnu.org; Wed, 10 May 2017 18:13:54 -0400
Received: from mail-yb0-x22d.google.com ([2607:f8b0:4002:c09::22d]:32820)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <phcoder@gmail.com>) id 1d8Zrk-0005hs-Rg
	for grub-devel@gnu.org; Wed, 10 May 2017 18:13:52 -0400
Received: by mail-yb0-x22d.google.com with SMTP id j17so2397614ybj.0
	for <grub-devel@gnu.org>; Wed, 10 May 2017 15:13:52 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to; 
	bh=41ZMW7hjO7TvnXhUsm6X61qGro95PUo9FdUKcqDsPuw=;
	b=Ysvte6FMueJ6XQ0z+mOkLuk0IsRPmgnThYiusr8M2NqnkCiPpu6eEcSfCUPVZRJJ4o
	MoCJ6frBb1pjXNIhmks1u9zpG4yS7vXA6l6Q/ivvFILvHcXGQyIvU0emMRNOR0adjV6E
	aIAsYFVkZ/TOS5WjhvOKiwDnPVI8orurR0TwOKC7MilQE0/NIc9qPOtteFUsG9J68oXq
	GqbmnZYiOXFyINpejT0EhCjO1zt9xVDQMOq/6EileS+LfaoMF/WHyRBZrdVZ22o7uLOx
	wWSPJKKxTJxkqJWaCY9ihlNXCmhDFbJcyzDfv0n0vIEyT4pqwulF4hzMw1bCPAzLPy11
	5dzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to;
	bh=41ZMW7hjO7TvnXhUsm6X61qGro95PUo9FdUKcqDsPuw=;
	b=XRt1XlIyg8/QOizI03yTu1ynpCir/JKJOvw2jbAkBeFk0Tv+jx6/YvmlCX9tu0bunv
	jCeihdL2TRkQXiAT6SXUtWpiPWydqzdJOSXBmCyJjbqLOSd6EHfYCs1Fuu0uzrPnOS5Z
	1/E0RrjGOC73rgNzrXkguttN3p3EcTLjtxiGCMCp6liy70X9s3OUXeWrnVO5RyI185p2
	LmI9BZRcp97a/sZX9ajBD35J6dwK3LtGsVt7ImZXku6rskyDb2nXlEUfsckNnMakY2kv
	yuIVskiSsjO2z9XDU7bViplPwYpLwUjzlyUnn/7R0RWEQuvhdREfS+YOR2ynOjZbJpBq
	cJig==
X-Gm-Message-State: AODbwcBoXLsk6UsR4F+DMmfMtz2hDC4qrlGVB5JmXPh/21fkwIPY8RpL
	+j1dHPUJsLDPgmy794+FOAjvywcKp9En
X-Received: by 10.37.170.169 with SMTP id t38mr6788227ybi.105.1494454431686;
	Wed, 10 May 2017 15:13:51 -0700 (PDT)
MIME-Version: 1.0
References: <trinity-7abc752f-131c-4917-a665-834ba7258f49-1481058219089@3capp-mailcom-bs08>
	<cfc4a409-00e1-c756-9b71-ac6a1265b94b@gmail.com>
In-Reply-To: <cfc4a409-00e1-c756-9b71-ac6a1265b94b@gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Wed, 10 May 2017 22:13:41 +0000
Message-ID: <CAEaD8JNTGfss9XryvFA81oPEPT8pSUk98stKnywnPsJoE2NTHg@mail.gmail.com>
Subject: Re: edif / create files from a grub module
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=94eb2c08771688aa7a054f32c9c5
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2607:f8b0:4002:c09::22d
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
X-List-Received-Date: Wed, 10 May 2017 22:13:55 -0000

--94eb2c08771688aa7a054f32c9c5
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 10, 2016, 18:29 Andrei Borzenkov <arvidjaar@gmail.com> wrote:

> 07.12.2016 00:03, Jean-Francois Le Breton =D0=BF=D0=B8=D1=88=D0=B5=D1=82:
> > Hello,
> >      I would like to add some checks and modifications to the Linux
> command line
> > before booting the OS.
> >      So I am considering writing a grub module which will modify some
> grub.cfg
> > parameters according to data retreived somewhere on dedicated hardware.
> >       I just realized that it was not possible to write files (on EFI
> partition
> > or EXT4 partition).
> >       Is there an available patch to allow file modifications ?
> >       I am using grubx64.efi + my module.
>
> There is no write support in GRUB nor am I aware of any plans to add
> one.

This is not just lack of plans. Writing to FS structures is inherently
dangerous abd may result in FS corruption. So for safety reasons we reject
writes to FS except in very controlled ways.

> The only limited possibility is overwriting of existing file using
> blocklists as long as it resides on plain device (no RAID/volume
> manager/crypto/etc).


>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--94eb2c08771688aa7a054f32c9c5
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<br><br><div class=3D"gmail_quote"><div dir=3D"ltr">On Sat, Dec 10, 2016, 1=
8:29 Andrei Borzenkov &lt;<a href=3D"mailto:arvidjaar@gmail.com">arvidjaar@=
gmail.com</a>&gt; wrote:<br></div><blockquote class=3D"gmail_quote" style=
=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">07.12.20=
16 00:03, Jean-Francois Le Breton =D0=BF=D0=B8=D1=88=D0=B5=D1=82:<br>
&gt; Hello,<br>
&gt;=C2=A0 =C2=A0 =C2=A0 I would like to add some checks and modifications =
to the Linux command line<br>
&gt; before booting the OS.<br>
&gt;=C2=A0 =C2=A0 =C2=A0 So I am considering writing a grub module which wi=
ll modify some grub.cfg<br>
&gt; parameters according to data retreived somewhere on dedicated hardware=
.<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0I just realized that it was not possible to =
write files (on EFI partition<br>
&gt; or EXT4 partition).<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0Is there an available patch to allow file mo=
difications ?<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0I am using grubx64.efi + my module.<br>
<br>
There is no write support in GRUB nor am I aware of any plans to add<br>
one.</blockquote></div><div>This is not just lack of plans. Writing to FS s=
tructures is inherently dangerous abd may result in FS corruption. So for s=
afety reasons we reject writes to FS except in very controlled ways.</div><=
div class=3D"gmail_quote"><blockquote class=3D"gmail_quote" style=3D"margin=
:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex"> The only limited =
possibility is overwriting of existing file using<br>
blocklists as long as it resides on plain device (no RAID/volume<br>
manager/crypto/etc).</blockquote></div><div class=3D"gmail_quote"><blockquo=
te class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc so=
lid;padding-left:1ex">
<br>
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

--94eb2c08771688aa7a054f32c9c5--

