Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1bcPcM-0006IF-UQ
	for mharc-grub-devel@gnu.org; Wed, 24 Aug 2016 00:16:46 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:51715)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <sigmaepsilon92@gmail.com>) id 1bcPcK-0006I5-Tj
	for grub-devel@gnu.org; Wed, 24 Aug 2016 00:16:45 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <sigmaepsilon92@gmail.com>) id 1bcPcG-0003ve-L0
	for grub-devel@gnu.org; Wed, 24 Aug 2016 00:16:43 -0400
Received: from mail-wm0-f51.google.com ([74.125.82.51]:38465)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <sigmaepsilon92@gmail.com>) id 1bcPcG-0003vQ-DQ
	for grub-devel@gnu.org; Wed, 24 Aug 2016 00:16:40 -0400
Received: by mail-wm0-f51.google.com with SMTP id o80so8276272wme.1
	for <grub-devel@gnu.org>; Tue, 23 Aug 2016 21:16:40 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to; 
	bh=+MkxCVuSwW8+5vPt5ZpHm9bcmdEt2eR5jiVoo37gt78=;
	b=z8HsGrgN7ZDZQKOzKt65LJbUDKTXf3fnVeWV2M9qMaB9w1Sd80s1uRtJe9HytYwkKp
	H2ykO1NhXEijFeBaWKUbLgcnSX69DpY/i/pCCt8g4bXkYM3ZB/HUVlN7zpKhrIIIAL9g
	eeQuovO4FQcHF+WFFBfKeuhWOwewFXnj8RquJRPJGFXwoSsN31r62N0lx+3eSnyUz6ws
	inSQHcwboTH9ahEJqlLu1foCFfjv01oEy/GnV6mtk54B/y/QpiFxE7WI8/7cNICtF21h
	ayQ50vXdyWhTwN8KA13Rur3W7MY2JUFaY7yJMqLXIf+OH9DkaHWBwhib3dYx/XWCk3Ib
	sa+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:in-reply-to:references:from:date
	:message-id:subject:to;
	bh=+MkxCVuSwW8+5vPt5ZpHm9bcmdEt2eR5jiVoo37gt78=;
	b=e5EwJ4iG5rsNH0eDd7iTc9LrkcReDktkyUiCNcGOL94Sct7xK5AbtWxdwiwaLhNsXX
	A/yH9inazVQisYrJE3Gwhn5AwQOisuxUDsse9pZWTu1fxR2XuTTq02GzSg2tbpkGQYvL
	ij81XUyLlmBT+pUIpJGRDHjZHBL6WdBNxoNawwDZ/XZFp3CUvLcrG1aiu1dEvlfUHcnR
	H7f+PwU8E9QvXaOR6+HlJuJ0NRmkPf9BVDA7hC1TRkgNy2OVvt89bwWY0uCmPQJke5so
	3AuYjhgHXTCdW/KGLyxw5uA2r81pyKgRkDrn25y5rZ2avCuzK3xhhVMYNZogU6/FdfLF
	wB9g==
X-Gm-Message-State: AEkoout0Wr4bbuwADSjVIQ2DWrAmPnsLKlP/DbaXr8ZR8U1s4rBqFxy5wbqbI7mpmgE7mJP8n8Cu8tVr2DCG2w==
X-Received: by 10.28.125.5 with SMTP id y5mr21417693wmc.103.1472012139438;
	Tue, 23 Aug 2016 21:15:39 -0700 (PDT)
MIME-Version: 1.0
Received: by 10.28.238.198 with HTTP; Tue, 23 Aug 2016 21:15:39 -0700 (PDT)
In-Reply-To: <d0fb3d5c-100e-08ec-10be-7697a3922702@gmail.com>
References: <CAN9vWDLM7pSmijHAFpgAZRGOVX3BdhESRnrWvx80Btt3teuOEA@mail.gmail.com>
	<d0fb3d5c-100e-08ec-10be-7697a3922702@gmail.com>
From: Michael Zimmermann <sigmaepsilon92@gmail.com>
Date: Wed, 24 Aug 2016 06:15:39 +0200
Message-ID: <CAN9vWDKdAxb=1edAN0bUcu8V6VmVGf3rL1SCpGBJa2doA_8XUw@mail.gmail.com>
Subject: Re: safety of save_env
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=001a11420e1aad28fb053ac988aa
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 74.125.82.51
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
X-List-Received-Date: Wed, 24 Aug 2016 04:16:46 -0000

--001a11420e1aad28fb053ac988aa
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

I mean safe in the sense that it would not destroy data outside of that
file (no matter if writing was successful or not) or even destroy/add
errors to  the filesystem.(ext*, f2fs, fat*, ...).

On Tue, Aug 23, 2016 at 9:59 PM, Andrei Borzenkov <arvidjaar@gmail.com>
wrote:

> 23.08.2016 21:51, Michael Zimmermann =D0=BF=D0=B8=D1=88=D0=B5=D1=82:
> > Hi,
> >
> > how safe is the usage of save_env? I'm considering writing like 100MB t=
o
> a
> > loop file using the technique used by this command.
> >
>
> Define "safe". Command is filesystem agnostic and expects fully
> preallocated file; it writes on block level. It also builds full content
> of environment file in memory before writing it out; so it may fail on
> systems with small amount of memory.
>
> It attempts to verify that file can be represented by block lists and it
> does not overwrite blocks outside of allocated for the file.
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--001a11420e1aad28fb053ac988aa
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">I mean safe in the sense that it would not destroy data ou=
tside of that file (no matter if writing was successful or not) or even des=
troy/add errors to =C2=A0the filesystem.(ext*, f2fs, fat*, ...).</div><div =
class=3D"gmail_extra"><br><div class=3D"gmail_quote">On Tue, Aug 23, 2016 a=
t 9:59 PM, Andrei Borzenkov <span dir=3D"ltr">&lt;<a href=3D"mailto:arvidja=
ar@gmail.com" target=3D"_blank">arvidjaar@gmail.com</a>&gt;</span> wrote:<b=
r><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:=
1px #ccc solid;padding-left:1ex">23.08.2016 21:51, Michael Zimmermann =D0=
=BF=D0=B8=D1=88=D0=B5=D1=82:<br>
<span class=3D"">&gt; Hi,<br>
&gt;<br>
&gt; how safe is the usage of save_env? I&#39;m considering writing like 10=
0MB to a<br>
&gt; loop file using the technique used by this command.<br>
&gt;<br>
<br>
</span>Define &quot;safe&quot;. Command is filesystem agnostic and expects =
fully<br>
preallocated file; it writes on block level. It also builds full content<br=
>
of environment file in memory before writing it out; so it may fail on<br>
systems with small amount of memory.<br>
<br>
It attempts to verify that file can be represented by block lists and it<br=
>
does not overwrite blocks outside of allocated for the file.<br>
<br>
______________________________<wbr>_________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" target=3D"_blank">https://lists.gnu.org/mailman/<wbr>listinfo/grub-de=
vel</a><br>
</blockquote></div><br></div>

--001a11420e1aad28fb053ac988aa--

