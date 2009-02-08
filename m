Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LWElo-0008Rm-Fa
	for mharc-grub-devel@gnu.org; Sun, 08 Feb 2009 13:52:44 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LWElm-0008QI-SQ
	for grub-devel@gnu.org; Sun, 08 Feb 2009 13:52:43 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LWElm-0008Pf-8A
	for grub-devel@gnu.org; Sun, 08 Feb 2009 13:52:42 -0500
Received: from [199.232.76.173] (port=51450 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LWEll-0008PN-Us
	for grub-devel@gnu.org; Sun, 08 Feb 2009 13:52:42 -0500
Received: from fg-out-1718.google.com ([72.14.220.153]:9956)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <florian.idelberger@gmail.com>) id 1LWEll-0004Uc-6l
	for grub-devel@gnu.org; Sun, 08 Feb 2009 13:52:41 -0500
Received: by fg-out-1718.google.com with SMTP id l27so1018642fgb.30
	for <grub-devel@gnu.org>; Sun, 08 Feb 2009 10:52:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:sender:received:in-reply-to
	:references:date:x-google-sender-auth:message-id:subject:from:to
	:content-type; bh=X5ICtgEcYRryqmuR2NYTMFEv8HcfcpDv+3XeK+yF1XE=;
	b=ELJPyH438bsbkxpQ3/uhHsnBhXv/dxaS+BmeUsSFBnxi9YsJsoptTiX6ARoewnyn9t
	lQsmYNWBUiNwNQBuc1dvS0OV4/7pS5ppFnuWLLX05JR6iTgBlpQWUQiuoNzuhiuzV6Nd
	x/KElT+gYEibJvtLalmEdxxa/o1SS35iaMZjg=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:sender:in-reply-to:references:date
	:x-google-sender-auth:message-id:subject:from:to:content-type;
	b=cv51O2JVpuKB9fcaH5cWAw8fnKATnGenJ/+ZQbnJLKH5N4kXolBVxYZMy5iY3zfTBu
	ATC/VFNXu3cgfI1b2NEdd0BsXPPKI7iLZj4I8rgT8Ynqhb+LjUfwqmvkIwOTb6hiPAHL
	G1jTq0XuxbdXwDTkcezpPXv3rwPsmI70oJol4=
MIME-Version: 1.0
Sender: florian.idelberger@gmail.com
Received: by 10.86.72.15 with SMTP id u15mr1277657fga.8.1234119159663; Sun, 08 
	Feb 2009 10:52:39 -0800 (PST)
In-Reply-To: <20090208180059.GA22127@thorin>
References: <4988B758.5060408@gmail.com> <1233698760.17258.5.camel@dv>
	<49894A2C.7040509@gmail.com> <20090207223437.GP6343@thorin>
	<acc911d90902080902p572ed0d5vfd416a99cc3a9141@mail.gmail.com>
	<20090208180059.GA22127@thorin>
Date: Sun, 8 Feb 2009 19:52:39 +0100
X-Google-Sender-Auth: 2fa2f9d1c37f79c8
Message-ID: <acc911d90902081052k5ebd28d5wa2c334f27bff96cb@mail.gmail.com>
From: step21 <flo@terrorpop.de>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=000e0cd2a1801f4e1c04626cc229
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [Bugfix] Hang on new mac laptops
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sun, 08 Feb 2009 18:52:43 -0000

--000e0cd2a1801f4e1c04626cc229
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit

ok makes sense. I did set debug=at_keyboard (before insmod I think)
but not output at all.


On Sun, Feb 8, 2009 at 7:00 PM, Robert Millan <rmh@aybabtu.com> wrote:

> On Sun, Feb 08, 2009 at 06:02:27PM +0100, step21 wrote:
> > I made an *.efi with a few modules (for convenience and cause the minimal
> > build somehow didn't want to load anything, but that could have been me)
> > Then I loaded at_keyboard with "insmod at_keyboard" that worked. Then
> when I
> > do "terminal_input at_keyboard" it doesn't give me a new prompt and seems
> to
> > "hang".
> > How to further debug this?
>
> Before insmod:
>
>  set debug=at_keyboard
>
> and check the output (of both commands)
>
> > What is expected behaviour?
>
> Expected behaviour is that your prompt doesn't hang like you described,
> but lets you continue typing instead.
>
> --
> Robert Millan
>
>  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
>  how) you may access your data; but nobody's threatening your freedom: we
>  still allow you to remove your data and not access it at all."
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>

--000e0cd2a1801f4e1c04626cc229
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

ok makes sense. I did set debug=3Dat_keyboard (before insmod I think)<br>bu=
t not output at all.<br>
<br><br><div class=3D"gmail_quote">On Sun, Feb 8, 2009 at 7:00 PM, Robert M=
illan <span dir=3D"ltr">&lt;<a href=3D"mailto:rmh@aybabtu.com">rmh@aybabtu.=
com</a>&gt;</span> wrote:<br><blockquote class=3D"gmail_quote" style=3D"bor=
der-left: 1px solid rgb(204, 204, 204); margin: 0pt 0pt 0pt 0.8ex; padding-=
left: 1ex;">
<div class=3D"Ih2E3d">On Sun, Feb 08, 2009 at 06:02:27PM +0100, step21 wrot=
e:<br>
&gt; I made an *.efi with a few modules (for convenience and cause the mini=
mal<br>
&gt; build somehow didn&#39;t want to load anything, but that could have be=
en me)<br>
&gt; Then I loaded at_keyboard with &quot;insmod at_keyboard&quot; that wor=
ked. Then when I<br>
&gt; do &quot;terminal_input at_keyboard&quot; it doesn&#39;t give me a new=
 prompt and seems to<br>
&gt; &quot;hang&quot;.<br>
&gt; How to further debug this?<br>
<br>
</div>Before insmod:<br>
<br>
 =A0set debug=3Dat_keyboard<br>
<br>
and check the output (of both commands)<br>
<br>
&gt; What is expected behaviour?<br>
<br>
Expected behaviour is that your prompt doesn&#39;t hang like you described,=
<br>
but lets you continue typing instead.<br>
<font color=3D"#888888"><br>
--<br>
</font><div><div></div><div class=3D"Wj3C7c">Robert Millan<br>
<br>
 =A0The DRM opt-in fallacy: &quot;Your data belongs to us. We will decide w=
hen (and<br>
 =A0how) you may access your data; but nobody&#39;s threatening your freedo=
m: we<br>
 =A0still allow you to remove your data and not access it at all.&quot;<br>
<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
<a href=3D"http://lists.gnu.org/mailman/listinfo/grub-devel" target=3D"_bla=
nk">http://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
</div></div></blockquote></div><br>

--000e0cd2a1801f4e1c04626cc229--


