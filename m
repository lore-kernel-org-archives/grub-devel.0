Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Z9yxq-0004wn-V8
	for mharc-grub-devel@gnu.org; Tue, 30 Jun 2015 13:04:54 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:49602)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <42656e@gmail.com>) id 1Z9yxi-0004lu-QV
	for grub-devel@gnu.org; Tue, 30 Jun 2015 13:04:52 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <42656e@gmail.com>) id 1Z9yxd-0005jo-Dg
	for grub-devel@gnu.org; Tue, 30 Jun 2015 13:04:46 -0400
Received: from mail-vn0-x232.google.com ([2607:f8b0:400c:c0f::232]:43408)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <42656e@gmail.com>) id 1Z9yxd-0005jG-6b
	for grub-devel@gnu.org; Tue, 30 Jun 2015 13:04:41 -0400
Received: by vnbf190 with SMTP id f190so2553769vnb.10
	for <grub-devel@gnu.org>; Tue, 30 Jun 2015 10:04:39 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type; bh=1A2Vs34qh6n9TfBehctIms46HgXxgjG925H0H/TBgbw=;
	b=yTocUuC+aaPzK+2B6Xz7isARQvubaKQcPAwRHzbj+hPfMGdl8uKLTSXSIjO6BVwp0n
	Tli8na8FWkVsDVvgcuHVu4GFhefQVT6q/DyO2vkDecYLaeACbnZfUXgSaMKGeALdJYTe
	Tov71fbEatJBdIRr8yAca9ZxOVKHHQ4KCRlElHDXZQYi0mtQV5d79eigyHGFvlxA7c87
	UJDw0ZFfJG/SQWYkckk93bZQbHMQnPFujSMbBwIPJBRT8R7G/ZV6HUZZsuWfE157aGyL
	LWOkcIoLARHtDIszMV05dC6jWhKmt+w1qIpAWGxu0xcRWWmYn8MlB3piGW97xzVwF03Z
	BnJQ==
MIME-Version: 1.0
X-Received: by 10.52.71.203 with SMTP id x11mr20769952vdu.48.1435683879363;
	Tue, 30 Jun 2015 10:04:39 -0700 (PDT)
Received: by 10.31.194.148 with HTTP; Tue, 30 Jun 2015 10:04:39 -0700 (PDT)
In-Reply-To: <9341557282950222253@scdbackup.webframe.org>
References: <55924C00.3030107@jelmail.com>
	<9341557282950222253@scdbackup.webframe.org>
Date: Tue, 30 Jun 2015 11:04:39 -0600
Message-ID: <CAKcyEGq5QOnWnu3DEK8K0Voxz0DukYdrQJya9zVQ55qsokwTfQ@mail.gmail.com>
Subject: Re: Help output inconsistency: -v vs. -V
From: Ben Hildred <42656e@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=001a113637faa3ab860519bf3355
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:400c:c0f::232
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
X-List-Received-Date: Tue, 30 Jun 2015 17:04:53 -0000

--001a113637faa3ab860519bf3355
Content-Type: text/plain; charset=UTF-8

On Tue, Jun 30, 2015 at 3:13 AM, Thomas Schmitt <scdbackup@gmx.net> wrote:
>
> >  So, "-V for --version and -v for --verbose" works for me.
>
Have another endorsement from me, no charge.

> <snip>
> I personally would drop "-V" as grub-mkrescue option. It
> collides with the traditional option set of mkisofs, which is
> in use by many scripts for bootable ISOs.
> Consuming it by grub-mkrescue would hamper the migration
> from such scripts to grub-mkrescue.
>
Seconded.

>
> Well, "--version" collides with the mkisofs-ish option set,
> too. But i cannot think of a use case which needs to print
> the version information in the course of ISO production.
>
>  the one time when using grub-mkrescue where you would want to pass the
--version to the underlying tools is when you are using --version anyway.
How about when you run grub-mkrescue --version, it also calls the tools
with --version so you get something like :

grub-mkrescue (GRUB) 2.02~beta2-23 using /usr/bin/xorriso:
xorriso 1.3.2 : RockRidge filesystem manipulator, libburnia project.

mkisofs 2.01-Emulation Copyright (C) 2013 see libburnia-project.org xorriso
xorriso 1.3.2
ISO 9660 Rock Ridge filesystem manipulator and CD/DVD/BD burn program
Copyright (C) 2013, Thomas Schmitt <scdbackup@gmx.net>, libburnia project.
xorriso version   :  1.3.2
Version timestamp :  2013.08.07.110001
Build timestamp   :  -none-given-
libisofs   in use :  1.3.2  (min. 1.3.2)
libjte     in use :  1.0.0  (min. 1.0.0)
libburn    in use :  1.3.2  (min. 1.3.2)
libburn OS adapter:  internal GNU/Linux SG_IO adapter sg-linux
libisoburn in use :  1.3.2  (min. 1.3.2)
Provided under GNU GPL version 2 or later.
There is NO WARRANTY, to the extent permitted by law.

This would make debugging easier in some cases. Also notice I included the
path to the executable being used, which also helps with path issues.

>
> Have a nice day :)
>
> Thomas
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>



-- 
--
Ben Hildred
Automation Support Services
303 815 6721

--001a113637faa3ab860519bf3355
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><br><div class=3D"gmail_extra"><br><div class=3D"gmail_quo=
te">On Tue, Jun 30, 2015 at 3:13 AM, Thomas Schmitt <span dir=3D"ltr">&lt;<=
a href=3D"mailto:scdbackup@gmx.net" target=3D"_blank">scdbackup@gmx.net</a>=
&gt;</span> wrote:<blockquote class=3D"gmail_quote" style=3D"margin:0px 0px=
 0px 0.8ex;border-left-width:1px;border-left-color:rgb(204,204,204);border-=
left-style:solid;padding-left:1ex">
&gt;=C2=A0 So, &quot;-V for --version and -v for --verbose&quot; works for =
me.<br></blockquote><div>Have another endorsement from me, no charge.</div>=
<blockquote class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-=
left-width:1px;border-left-color:rgb(204,204,204);border-left-style:solid;p=
adding-left:1ex">&lt;snip&gt;<br>
I personally would drop &quot;-V&quot; as grub-mkrescue option. It<br>
collides with the traditional option set of mkisofs, which is<br>
in use by many scripts for bootable ISOs.<br>
Consuming it by grub-mkrescue would hamper the migration<br>
from such scripts to grub-mkrescue.<br></blockquote><div>Seconded.=C2=A0</d=
iv><blockquote class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;bord=
er-left-width:1px;border-left-color:rgb(204,204,204);border-left-style:soli=
d;padding-left:1ex">
<br>
Well, &quot;--version&quot; collides with the mkisofs-ish option set,<br>
too. But i cannot think of a use case which needs to print<br>
the version information in the course of ISO production.<br>
<br></blockquote><div>=C2=A0the one time when using=C2=A0grub-mkrescue wher=
e you would want to pass the --version to the underlying tools is when you =
are using --version anyway. How about when you run grub-mkrescue --version,=
 it also calls the tools with --version so you get something like :</div><d=
iv><br></div><div>grub-mkrescue (GRUB) 2.02~beta2-23 using=C2=A0/usr/bin/xo=
rriso:</div><div><div>xorriso 1.3.2 : RockRidge filesystem manipulator, lib=
burnia project.</div><div><br></div><div>mkisofs 2.01-Emulation Copyright (=
C) 2013 see <a href=3D"http://libburnia-project.org">libburnia-project.org<=
/a> xorriso</div><div>xorriso 1.3.2</div><div>ISO 9660 Rock Ridge filesyste=
m manipulator and CD/DVD/BD burn program</div><div>Copyright (C) 2013, Thom=
as Schmitt &lt;<a href=3D"mailto:scdbackup@gmx.net">scdbackup@gmx.net</a>&g=
t;, libburnia project.</div><div>xorriso version =C2=A0 : =C2=A01.3.2</div>=
<div>Version timestamp : =C2=A02013.08.07.110001</div><div>Build timestamp =
=C2=A0 : =C2=A0-none-given-</div><div>libisofs =C2=A0 in use : =C2=A01.3.2 =
=C2=A0(min. 1.3.2)</div><div>libjte =C2=A0 =C2=A0 in use : =C2=A01.0.0 =C2=
=A0(min. 1.0.0)</div><div>libburn =C2=A0 =C2=A0in use : =C2=A01.3.2 =C2=A0(=
min. 1.3.2)</div><div>libburn OS adapter: =C2=A0internal GNU/Linux SG_IO ad=
apter sg-linux</div><div>libisoburn in use : =C2=A01.3.2 =C2=A0(min. 1.3.2)=
</div><div>Provided under GNU GPL version 2 or later.</div><div>There is NO=
 WARRANTY, to the extent permitted by law.</div></div><div><br></div><div>T=
his would make debugging easier in some cases. Also notice I included the p=
ath to the executable being used, which also helps with path issues.</div><=
blockquote class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-l=
eft-width:1px;border-left-color:rgb(204,204,204);border-left-style:solid;pa=
dding-left:1ex">
<br>
Have a nice day :)<br>
<span class=3D""><font color=3D"#888888"><br>
Thomas<br>
</font></span><div class=3D""><div class=3D"h5"><br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/grub-devel</=
a><br>
</div></div></blockquote></div><br><br clear=3D"all"><div><br></div>-- <br>=
<div class=3D"gmail_signature"><div>--</div><div><div>Ben Hildred</div><div=
>Automation Support Services</div></div><div>303 815 6721</div></div>
</div></div>

--001a113637faa3ab860519bf3355--

