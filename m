Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1cyD7o-0005eX-HN
	for mharc-grub-devel@gnu.org; Wed, 12 Apr 2017 03:55:36 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:49303)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1cyD7k-0005cx-RC
	for grub-devel@gnu.org; Wed, 12 Apr 2017 03:55:34 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1cyD7j-0002qi-Hw
	for grub-devel@gnu.org; Wed, 12 Apr 2017 03:55:32 -0400
Received: from mail-yb0-x233.google.com ([2607:f8b0:4002:c09::233]:33519)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <phcoder@gmail.com>) id 1cyD7j-0002qR-BE
	for grub-devel@gnu.org; Wed, 12 Apr 2017 03:55:31 -0400
Received: by mail-yb0-x233.google.com with SMTP id l201so4850413ybf.0
	for <grub-devel@gnu.org>; Wed, 12 Apr 2017 00:55:30 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to; 
	bh=mpmJfoa1BWb0CYkP3Gy26+wmlGSfPoe7s2CwkDGLmZU=;
	b=QAziQY3OdMLZ/vVKmQyp5mGCuiNELn0/gyLYHtbprcRYfVzdr4Muy+h/Z4nwtP/5Ke
	SddgC2WfYJtdwIP2v+BcAYkX37EnjLQUb/+RnNJs1eL9wNRvg+X4wwLpgciQQwEVBlE1
	gWGq7CCpycFsqs9fHw/6ExVWFypUYgUz8LP4z4wrb5JuuzNgZYwcovk1Wb66gJoOESOi
	MCid/9ohTQxhvrM9u3HGYfRQEohe0dN00Qpw0VFAYu4cUZWLGRgQFnuftyJphG30qqPu
	Gpx6MOcEZezi8qqx9+xE6ZaQySkIAZCNVeYLbL+2ZDx6NXQGI/OTrxAYrsKq5sgiib7L
	BLRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to;
	bh=mpmJfoa1BWb0CYkP3Gy26+wmlGSfPoe7s2CwkDGLmZU=;
	b=VKZgO8d8sDCJgxGtxgEuTTHFTIXk+IeJQ29sEQlf98+YTF+uCuB+Sy6YELYUmxgOGd
	bk3lkbMp/hb0rEF/zTVYmg8b9ZYq3c3fdxwYdtrxIm7xD2VVaT+4Ea8MoSQSKAb5uytd
	bgrcY0zYWVpts+duTLFGhCTMvmZsfERR/R7PhkHXDFE2sfoSnfqDXqwLq/VBJGD7scMr
	1qB4JBJE7sIVdjGuvXaJ6AkpIG4WBL/fALml3Ie4SDWw1NWSy9G6a8BNgIyaBAfyH45d
	P+eNWnF3Qqub5qzYLVQFc1T+s/DKxCueONWkNxuD5v4q9JIn9VIKcLyjoUA88HEbtSwI
	fAHQ==
X-Gm-Message-State: AFeK/H2IBeJ4EJeJMxvTta8jaaBJanBuP0HKzWIpzp+WrMpluiaCMtkJQ0UGmSIRSFihM7TAtb27QG3VRysj1Q==
X-Received: by 10.37.164.170 with SMTP id g39mr39693614ybi.197.1491983730040; 
	Wed, 12 Apr 2017 00:55:30 -0700 (PDT)
MIME-Version: 1.0
References: <1491947516.31748.4.camel@gmail.com>
	<CAEaD8JNcgJzTt5+5Fcg7aF8tTq8wtVPMXtY11PGpRjj=9RLDsA@mail.gmail.com>
	<19ced075-c8ea-d5bd-489e-5e57a87bd9d5@gmail.com>
In-Reply-To: <19ced075-c8ea-d5bd-489e-5e57a87bd9d5@gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Wed, 12 Apr 2017 07:55:19 +0000
Message-ID: <CAEaD8JO4A4aFy_ePxy7B5Dc_ogYcDi8iuV4KZwrGPn8+CBxeQQ@mail.gmail.com>
Subject: Re: Grub2, can the following be done
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=94eb2c13a2ac3d6440054cf38868
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2607:f8b0:4002:c09::233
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
X-List-Received-Date: Wed, 12 Apr 2017 07:55:34 -0000

--94eb2c13a2ac3d6440054cf38868
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On Wed, Apr 12, 2017, 13:26 Andrei Borzenkov <arvidjaar@gmail.com> wrote:

12.04.2017 02:28, Vladimir 'phcoder' Serbinenko =D0=BF=D0=B8=D1=88=D0=B5=D1=
=82:
> I documented this in the manual. See "standalone multi-OS setup"
>

There is no such section. You probably mean Configuration - Multi-boot
manual config.

Unfortunately this is not as simple.

1. Sourcing full configuration file from another distribution is not
safe. It may refer to components (modules, fonts, themes, ...) not
present in "parent" grub. We do not change $prefix when executing
different config. And even if we did we cannot obviously load modules
from completely different build.

I'm working on proposal for a new config language to be used in addition to
current format to solve all of those problems.


2. The most generic is to load another GRUB, but for now there is no
cross-platform method to do it. Chainloader, multiboot, efi - pick your
choice. We probably need platform independent "grub" loader that
resolves to whatever method is valid for current platform.

For PCBIOS having each distribution install its GRUB in own partition
and chainloading it is well understood and established practice, but it
makes it rather hard to auto-detect and incorporate such boot blocks.

For EFI the problem starts already with the fact that we are using
distribution name as \EFI subdirectory, so it is impossible to install
several instances of the same distribution side by side. Some (like
SUSE) expose GRUB_DISTRIBUTOR in system configuration tools, but as it
is also used to build menu, we get something like

openSUSE_1 with linux ...

which is not ideal either. We probably need to have separate
configuration option for subdirectory that can be then set to something
like \EFI\<distro>\<UUID> where UUID is machine UUID or even simply root
filesystem.

Of course existence of secure boot and shim do not make auto-detection
easier.


> On Wed, Apr 12, 2017, 09:27 Leslie Satenstein <leslie.satenstein@gmail.co=
m
>
> wrote:
>
>> Current-Setup
>> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
>> SYSTEM-A Grub2 >-----+ Points to A,B,C,D,E
>>                      +-->SYSTEM-B Grub2 Points to B,A,C,D,E
>>                      +-->SYSTEM-C Grub2 Points to C,A,B,D,E
>>                      +-->SYSTEM-D Grub2 Points to D,A,B,C,E
>>                      +-->SYSTEM-E Grub2 Points to E,A,B,C,D
>>
>> Problem
>> =3D=3D=3D=3D=3D=3D=3D
>> any update to A,B.C.D.E needs a recreation of grub.cfg for each (all)
>> the others
>>
>>
>> Is it possible to do the following?
>>
>> SYSTEM-A Grub2 >-----+A,[MASTER=3DGrub2]
>>                      +-->SYSTEM-B Grub2 Points to B,[MASTER=3DGrub2]
>>                      +-->SYSTEM-C Grub2 Points to C,[MASTER=3DGrub2]
>>                      +-->SYSTEM-D Grub2 Points to D,[MASTER=3DGrub2]
>>                      +-->SYSTEM-E Grub2 Points to E,[MASTER=3DGrub2]
>>
>> [Master-Grub2]
>>      Copy of all Grub.cfgs, neatly organized?
>>
>> Any update of any system must also update MASTER-GRUB2
>>
>>
>>
>> _______________________________________________
>> Grub-devel mailing list
>> Grub-devel@gnu.org
>> https://lists.gnu.org/mailman/listinfo/grub-devel
>>
>
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>


_______________________________________________
Grub-devel mailing list
Grub-devel@gnu.org
https://lists.gnu.org/mailman/listinfo/grub-devel

--94eb2c13a2ac3d6440054cf38868
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<br class=3D"gmail_msg"><br class=3D"gmail_msg"><div class=3D"gmail_quote g=
mail_msg"><div dir=3D"ltr" class=3D"gmail_msg">On Wed, Apr 12, 2017, 13:26 =
Andrei Borzenkov &lt;<a href=3D"mailto:arvidjaar@gmail.com" class=3D"gmail_=
msg" target=3D"_blank">arvidjaar@gmail.com</a>&gt; wrote:<br class=3D"gmail=
_msg"></div><blockquote class=3D"gmail_quote gmail_msg" style=3D"margin:0 0=
 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">12.04.2017 02:28, Vlad=
imir &#39;phcoder&#39; Serbinenko =D0=BF=D0=B8=D1=88=D0=B5=D1=82:<br class=
=3D"gmail_msg">
&gt; I documented this in the manual. See &quot;standalone multi-OS setup&q=
uot;<br class=3D"gmail_msg">
&gt;<br class=3D"gmail_msg">
<br class=3D"gmail_msg">
There is no such section. You probably mean Configuration - Multi-boot<br c=
lass=3D"gmail_msg">
manual config.<br class=3D"gmail_msg">
<br class=3D"gmail_msg">
Unfortunately this is not as simple.<br class=3D"gmail_msg">
<br class=3D"gmail_msg">
1. Sourcing full configuration file from another distribution is not<br cla=
ss=3D"gmail_msg">
safe. It may refer to components (modules, fonts, themes, ...) not<br class=
=3D"gmail_msg">
present in &quot;parent&quot; grub. We do not change $prefix when executing=
<br class=3D"gmail_msg">
different config. And even if we did we cannot obviously load modules<br cl=
ass=3D"gmail_msg">
from completely different build.<br class=3D"gmail_msg"></blockquote></div>=
<div class=3D"gmail_msg">I&#39;m working on proposal for a new config langu=
age to be used in addition to current format to solve all of those problems=
.</div><div class=3D"gmail_quote gmail_msg"><blockquote class=3D"gmail_quot=
e gmail_msg" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-=
left:1ex">
<br class=3D"gmail_msg">
2. The most generic is to load another GRUB, but for now there is no<br cla=
ss=3D"gmail_msg">
cross-platform method to do it. Chainloader, multiboot, efi - pick your<br =
class=3D"gmail_msg">
choice. We probably need platform independent &quot;grub&quot; loader that<=
br class=3D"gmail_msg">
resolves to whatever method is valid for current platform.<br class=3D"gmai=
l_msg">
<br class=3D"gmail_msg">
For PCBIOS having each distribution install its GRUB in own partition<br cl=
ass=3D"gmail_msg">
and chainloading it is well understood and established practice, but it<br =
class=3D"gmail_msg">
makes it rather hard to auto-detect and incorporate such boot blocks.<br cl=
ass=3D"gmail_msg">
<br class=3D"gmail_msg">
For EFI the problem starts already with the fact that we are using<br class=
=3D"gmail_msg">
distribution name as \EFI subdirectory, so it is impossible to install<br c=
lass=3D"gmail_msg">
several instances of the same distribution side by side. Some (like<br clas=
s=3D"gmail_msg">
SUSE) expose GRUB_DISTRIBUTOR in system configuration tools, but as it<br c=
lass=3D"gmail_msg">
is also used to build menu, we get something like<br class=3D"gmail_msg">
<br class=3D"gmail_msg">
openSUSE_1 with linux ...<br class=3D"gmail_msg">
<br class=3D"gmail_msg">
which is not ideal either. We probably need to have separate<br class=3D"gm=
ail_msg">
configuration option for subdirectory that can be then set to something<br =
class=3D"gmail_msg">
like \EFI\&lt;distro&gt;\&lt;UUID&gt; where UUID is machine UUID or even si=
mply root<br class=3D"gmail_msg">
filesystem.<br class=3D"gmail_msg">
<br class=3D"gmail_msg">
Of course existence of secure boot and shim do not make auto-detection<br c=
lass=3D"gmail_msg">
easier.<br class=3D"gmail_msg">
<br class=3D"gmail_msg">
<br class=3D"gmail_msg">
&gt; On Wed, Apr 12, 2017, 09:27 Leslie Satenstein &lt;<a href=3D"mailto:le=
slie.satenstein@gmail.com" class=3D"gmail_msg" target=3D"_blank">leslie.sat=
enstein@gmail.com</a>&gt;<br class=3D"gmail_msg">
&gt; wrote:<br class=3D"gmail_msg">
&gt;<br class=3D"gmail_msg">
&gt;&gt; Current-Setup<br class=3D"gmail_msg">
&gt;&gt; =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D<br class=3D"gmail_msg">
&gt;&gt; SYSTEM-A Grub2 &gt;-----+ Points to A,B,C,D,E<br class=3D"gmail_ms=
g">
&gt;&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 +--&gt;SYSTEM-B Grub2 Points to B,A,C,D,E<br class=3D"gmail_msg"=
>
&gt;&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 +--&gt;SYSTEM-C Grub2 Points to C,A,B,D,E<br class=3D"gmail_msg"=
>
&gt;&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 +--&gt;SYSTEM-D Grub2 Points to D,A,B,C,E<br class=3D"gmail_msg"=
>
&gt;&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 +--&gt;SYSTEM-E Grub2 Points to E,A,B,C,D<br class=3D"gmail_msg"=
>
&gt;&gt;<br class=3D"gmail_msg">
&gt;&gt; Problem<br class=3D"gmail_msg">
&gt;&gt; =3D=3D=3D=3D=3D=3D=3D<br class=3D"gmail_msg">
&gt;&gt; any update to A,B.C.D.E needs a recreation of grub.cfg for each (a=
ll)<br class=3D"gmail_msg">
&gt;&gt; the others<br class=3D"gmail_msg">
&gt;&gt;<br class=3D"gmail_msg">
&gt;&gt;<br class=3D"gmail_msg">
&gt;&gt; Is it possible to do the following?<br class=3D"gmail_msg">
&gt;&gt;<br class=3D"gmail_msg">
&gt;&gt; SYSTEM-A Grub2 &gt;-----+A,[MASTER=3DGrub2]<br class=3D"gmail_msg"=
>
&gt;&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 +--&gt;SYSTEM-B Grub2 Points to B,[MASTER=3DGrub2]<br class=3D"g=
mail_msg">
&gt;&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 +--&gt;SYSTEM-C Grub2 Points to C,[MASTER=3DGrub2]<br class=3D"g=
mail_msg">
&gt;&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 +--&gt;SYSTEM-D Grub2 Points to D,[MASTER=3DGrub2]<br class=3D"g=
mail_msg">
&gt;&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 +--&gt;SYSTEM-E Grub2 Points to E,[MASTER=3DGrub2]<br class=3D"g=
mail_msg">
&gt;&gt;<br class=3D"gmail_msg">
&gt;&gt; [Master-Grub2]<br class=3D"gmail_msg">
&gt;&gt;=C2=A0 =C2=A0 =C2=A0 Copy of all Grub.cfgs, neatly organized?<br cl=
ass=3D"gmail_msg">
&gt;&gt;<br class=3D"gmail_msg">
&gt;&gt; Any update of any system must also update MASTER-GRUB2<br class=3D=
"gmail_msg">
&gt;&gt;<br class=3D"gmail_msg">
&gt;&gt;<br class=3D"gmail_msg">
&gt;&gt;<br class=3D"gmail_msg">
&gt;&gt; _______________________________________________<br class=3D"gmail_=
msg">
&gt;&gt; Grub-devel mailing list<br class=3D"gmail_msg">
&gt;&gt; <a href=3D"mailto:Grub-devel@gnu.org" class=3D"gmail_msg" target=
=3D"_blank">Grub-devel@gnu.org</a><br class=3D"gmail_msg">
&gt;&gt; <a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=
=3D"noreferrer" class=3D"gmail_msg" target=3D"_blank">https://lists.gnu.org=
/mailman/listinfo/grub-devel</a><br class=3D"gmail_msg">
&gt;&gt;<br class=3D"gmail_msg">
&gt;<br class=3D"gmail_msg">
&gt;<br class=3D"gmail_msg">
&gt;<br class=3D"gmail_msg">
&gt; _______________________________________________<br class=3D"gmail_msg"=
>
&gt; Grub-devel mailing list<br class=3D"gmail_msg">
&gt; <a href=3D"mailto:Grub-devel@gnu.org" class=3D"gmail_msg" target=3D"_b=
lank">Grub-devel@gnu.org</a><br class=3D"gmail_msg">
&gt; <a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"n=
oreferrer" class=3D"gmail_msg" target=3D"_blank">https://lists.gnu.org/mail=
man/listinfo/grub-devel</a><br class=3D"gmail_msg">
&gt;<br class=3D"gmail_msg">
<br class=3D"gmail_msg">
<br class=3D"gmail_msg">
_______________________________________________<br class=3D"gmail_msg">
Grub-devel mailing list<br class=3D"gmail_msg">
<a href=3D"mailto:Grub-devel@gnu.org" class=3D"gmail_msg" target=3D"_blank"=
>Grub-devel@gnu.org</a><br class=3D"gmail_msg">
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" class=3D"gmail_msg" target=3D"_blank">https://lists.gnu.org/mailman/l=
istinfo/grub-devel</a><br class=3D"gmail_msg">
</blockquote></div>

--94eb2c13a2ac3d6440054cf38868--

