Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1X8e9x-0000Vo-0z
	for mharc-grub-devel@gnu.org; Sat, 19 Jul 2014 19:35:21 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:35349)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1X8e9t-0000V4-Jv
	for grub-devel@gnu.org; Sat, 19 Jul 2014 19:35:18 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1X8e9s-0001MM-G3
	for grub-devel@gnu.org; Sat, 19 Jul 2014 19:35:17 -0400
Received: from mail-yh0-x230.google.com ([2607:f8b0:4002:c01::230]:47822)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1X8e9s-0001MH-AN
	for grub-devel@gnu.org; Sat, 19 Jul 2014 19:35:16 -0400
Received: by mail-yh0-f48.google.com with SMTP id i57so3181235yha.35
	for <grub-devel@gnu.org>; Sat, 19 Jul 2014 16:35:15 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type; bh=V8IETs+uOwT47GQ8sPFp2Q6M/Z8KSUrFVQojBiitv7g=;
	b=qfVeMAAWWQq9RkbbwNZF76CHyX9Soi56LPm9XjAmCF7RScgYLpjYmMFUw1AQ1dGkmI
	7mxRkwGJA9VRnVlqQJWnQYeC+ldlZKLhbC5KexcLWMMi3gSOwXB/3wDT8pBItrd2gLsX
	REO7fY5KxqQVmnq2O4JxKvyvxcstt7hCEYke7xC+u1zXisZsBH7bdKR2RqYp2Xy2uzcE
	CYOg+VgM7Fbui00HCqa8OqaBMMDGitqwBC3qIfWLPGVHaI95MGtz7TI9bVf9kq9EXyOf
	CUoN7qmHuQpvp0NrSus1DVz86LByZgK66dcyaTLPLxOC3DhrIz1rOrC0q3Ji2TtKg5IO
	rTCA==
MIME-Version: 1.0
X-Received: by 10.236.31.135 with SMTP id m7mr23339384yha.104.1405812915448;
	Sat, 19 Jul 2014 16:35:15 -0700 (PDT)
Received: by 10.170.92.85 with HTTP; Sat, 19 Jul 2014 16:35:15 -0700 (PDT)
Received: by 10.170.92.85 with HTTP; Sat, 19 Jul 2014 16:35:15 -0700 (PDT)
In-Reply-To: <CAGfO01xqQ0wVYp91Pz9kZFe4VC44YKOzkGCEzgOVQivBGphJAA@mail.gmail.com>
References: <CAGfO01xqQ0wVYp91Pz9kZFe4VC44YKOzkGCEzgOVQivBGphJAA@mail.gmail.com>
Date: Sun, 20 Jul 2014 01:35:15 +0200
Message-ID: <CAEaD8JOD+FUo9oqV=Xzr5yXB0fyKhNXXA4PfA3LVdKEz34tq-A@mail.gmail.com>
Subject: Re: Booting FreeBSD 10 from grub on Solaris 11.1 (grub 1.99)
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=089e0160d10072317d04fe94530c
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:4002:c01::230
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
X-List-Received-Date: Sat, 19 Jul 2014 23:35:19 -0000

--089e0160d10072317d04fe94530c
Content-Type: text/plain; charset=UTF-8

Please upgrade your grub
On 19 Jul 2014 23:45, "Noel Hunt" <noel.hunt@gmail.com> wrote:

> I have a FreeBSD 10.0/Solaris 11.1 dual-boot machine. Solaris was
> installed after FreeBSD and since it uses grub by default I am using
> that to boot. Currently I am just invoking /boot/loader from grub.cfg
> in Solaris to boot FreeBSD, but I would like to boot directly. This
> just doesn't work.
>
> I have installed grub2 on FreeBSD via ports, and run `grub-mkconfig'
> to get some entries for grub.cfg which I have simply applied to the
> Solaris installation (via the custom.cfg script).
>
> But, this entry just doesn't work. I have tried running each command
> by hand at the grub CLI with debugging but after all the debug output
>  is printed (not revealing anything abnormal) the screen goes black
> and the machine reverts to the normal power-on screen, and the
> boot selection process starts all over again.
>
> This is the entry:
>
> menuentry 'FreeBSD, with kFreeBSD kernel' {
>         insmod part_gpt
>         insmod ufs2
>         search --no-floppy --fs-uuid --set=root 53a87fa1e9b6256d
>         echo 'Loading kernel of FreeBSD kernel ...'
>         kfreebsd  /boot/kernel/kernel
>         kfreebsd_loadenv   /boot/device.hints
>         kfreebsd_module_elf     /boot/kernel/ufs.ko
>         set kFreeBSD.vfs.root.mountfrom=ufs:ufsid/53a87fa1e9b6256d
>         set kFreeBSD.vfs.root.mountfrom.options=rw
> }
>
> If I could see what actually happens at the grub `boot' I might be
> able to fix this, but it doesn't look like there are any other debug
> mechanisms for grub apart from `set debug=all'.
>
> I tried to add different flags to the kernel invocation, -v and -d but
> nothing happened. The screen goes black and reverts to a normal
> grub boot menu.
>
> Are there any mechanisms inside grub to get more debugging
> information?
>
> Noel Hunt
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>
>

--089e0160d10072317d04fe94530c
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<p dir=3D"ltr">Please upgrade your grub</p>
<div class=3D"gmail_quote">On 19 Jul 2014 23:45, &quot;Noel Hunt&quot; &lt;=
<a href=3D"mailto:noel.hunt@gmail.com">noel.hunt@gmail.com</a>&gt; wrote:<b=
r type=3D"attribution"><blockquote class=3D"gmail_quote" style=3D"margin:0 =
0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">
<div dir=3D"ltr">I have a FreeBSD 10.0/Solaris 11.1 dual-boot machine. Sola=
ris was<div>installed after FreeBSD and since it uses <span>grub</span> by =
default I am using</div><div>that to boot. Currently I am just invoking /bo=
ot/loader from <span>grub</span>.cfg</div>


<div>in Solaris to boot FreeBSD, but I would like to boot directly. This<br=
>just doesn&#39;t work.</div><div><br></div><div>I have installed grub2 on =
FreeBSD via ports, and run `<span>grub</span>-mkconfig&#39;</div>
<div>to get some entries for <span>grub</span>.cfg which I have simply appl=
ied to the</div>
<div>Solaris installation (via the custom.cfg script).</div><div><br></div>=
<div>But, this entry just doesn&#39;t work. I have tried running each comma=
nd</div><div>by hand at the <span>grub</span> CLI with debugging but after =
all the debug output<br>

</div>
<div>is printed (not revealing anything abnormal) the screen goes black<br>=
and the machine reverts to the normal power-on screen, and the<br>boot sele=
ction process starts all over again.</div><div><br></div><div>This is the e=
ntry:</div>

<div>
<br></div><div><div>menuentry &#39;FreeBSD, with kFreeBSD kernel&#39; {</di=
v><div>=C2=A0 =C2=A0 =C2=A0 =C2=A0 insmod part_gpt</div><div>=C2=A0 =C2=A0 =
=C2=A0 =C2=A0 insmod ufs2</div><div>=C2=A0 =C2=A0 =C2=A0 =C2=A0 search --no=
-floppy --fs-uuid --set=3Droot 53a87fa1e9b6256d</div><div>


=C2=A0 =C2=A0 =C2=A0 =C2=A0 echo &#39;Loading kernel of FreeBSD kernel ...&=
#39;</div><div>=C2=A0 =C2=A0 =C2=A0 =C2=A0 kfreebsd =C2=A0/boot/kernel/kern=
el</div><div>=C2=A0 =C2=A0 =C2=A0 =C2=A0 kfreebsd_loadenv =C2=A0 /boot/devi=
ce.hints</div><div>=C2=A0 =C2=A0 =C2=A0 =C2=A0 kfreebsd_module_elf =C2=A0 =
=C2=A0 /boot/kernel/ufs.ko</div>


<div>=C2=A0 =C2=A0 =C2=A0 =C2=A0 set kFreeBSD.vfs.root.mountfrom=3Dufs:ufsi=
d/53a87fa1e9b6256d</div><div>=C2=A0 =C2=A0 =C2=A0 =C2=A0 set kFreeBSD.vfs.r=
oot.mountfrom.options=3Drw</div><div>}</div></div><div><br></div><div>If I =
could see what actually happens at the <span>grub</span> `boot&#39; I might=
 be</div>

<div>able to fix this, but it doesn&#39;t look like there are any other deb=
ug</div><div>mechanisms for <span>grub</span> apart from `set debug=3Dall&#=
39;.</div>
<div><br></div><div>I tried to add different flags to the kernel invocation=
, -v and -d but</div><div>nothing happened. The screen goes black and rever=
ts to a normal</div><div><span>grub</span> boot menu.</div><div>
<br></div><div>Are there any mechanisms inside grub to get more debugging<b=
r>information?<br><br>Noel Hunt<br></div></div>
<br>_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" target=3D"_bl=
ank">https://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
<br></blockquote></div>

--089e0160d10072317d04fe94530c--

