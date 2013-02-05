Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1U2kBF-0005hP-R7
	for mharc-grub-devel@gnu.org; Tue, 05 Feb 2013 10:11:29 -0500
Received: from eggs.gnu.org ([208.118.235.92]:50551)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <djringjr@gmail.com>) id 1U2kBA-0005gm-BV
	for grub-devel@gnu.org; Tue, 05 Feb 2013 10:11:28 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <djringjr@gmail.com>) id 1U2kB2-000338-6T
	for grub-devel@gnu.org; Tue, 05 Feb 2013 10:11:24 -0500
Received: from mail-la0-x22d.google.com ([2a00:1450:4010:c03::22d]:45776)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <djringjr@gmail.com>) id 1U2kB1-000333-Pi
	for grub-devel@gnu.org; Tue, 05 Feb 2013 10:11:16 -0500
Received: by mail-la0-f45.google.com with SMTP id er20so264612lab.4
	for <grub-devel@gnu.org>; Tue, 05 Feb 2013 07:11:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=x-received:mime-version:sender:in-reply-to:references:from:date
	:x-google-sender-auth:message-id:subject:to:content-type;
	bh=js3YD2JpoMGhck5ORThkFGkiDGilsiqd86ZeAYUgKdk=;
	b=n7mOGGQjTEF6loCd4Qrp7l5iC6EH9/wLFhsSHEZCdlrnr4Py8DgE9jChoBHbpMsD5D
	mUAay88qU4zRfwr42YL75n9bcF/u960DDx5CfXG7Pg2BGJpbbAT/LDH05p4oewLZSHgQ
	qDRug5TPfcPhoOr42KTzlqSOqNM/vY+lP+JQ447Hut/Ty/gT5a1RXT/t1emS0RbYhRsk
	9+rv6P9N8pcdbWTQDCI/0zVZRs8RSKmksSOvR2eSQaApT4XAGu7PR8Bu9ck5zQbgA0ek
	4D4hI1uGeUXP/5tgbDVPxY+lHVTW74CRxzDwJ6svrFDe97U8kmch6rrkRpvPDeuW3Aom
	gC9w==
X-Received: by 10.152.144.130 with SMTP id sm2mr23283726lab.49.1360077074452; 
	Tue, 05 Feb 2013 07:11:14 -0800 (PST)
MIME-Version: 1.0
Sender: djringjr@gmail.com
Received: by 10.114.69.47 with HTTP; Tue, 5 Feb 2013 07:10:34 -0800 (PST)
In-Reply-To: <5110B696.6040705@gmail.com>
References: <CADO5Rbh-=WhzRaJ3kX8KPNcoOwQDnWQ-9vUykOPYPYmRn9b55w@mail.gmail.com>
	<7BA83AD3-3A95-48E9-A48D-32A2EA555D7C@colorremedies.com>
	<5110B696.6040705@gmail.com>
From: "D.J.J. Ring, Jr." <n1ea@arrl.net>
Date: Tue, 5 Feb 2013 10:10:34 -0500
X-Google-Sender-Auth: stWJBhbACxswKwJCHsaRsyAG22E
Message-ID: <CADO5Rbhi5Z80MeDv5X58f8r1VBqG9pGr1PnZMMaCw6wZ=g4KpQ@mail.gmail.com>
Subject: Re: Console Resolution with GRUB2
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=e89a8f2348a9e3d13504d4fb9e29
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4010:c03::22d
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
X-List-Received-Date: Tue, 05 Feb 2013 15:11:29 -0000

--e89a8f2348a9e3d13504d4fb9e29
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

I understand now.  The config files are up to the Distibution.

I tried what you advised, Chris, but I have no such directory:

 ls /usr/share/fonts/X11/
100dpi/    75dpi/     encodings/ misc/      Type1/     util/

So the command:

grub-mkfont -s 24 -o unicode.pf2 /usr/share/fonts/X11/mis/unifont.pcf.gz

fails on me.
# can't open file /usr/share/fonts/X11/mis/unifont.pcf.gz, index 0: error
1: cannot open resource

Furthermore, I have no such file unifont.pcf.gz on the system.

Can you be of further help, I very much appreciate your help.

David J. Ring, Jr.

=3D30=3D


On Tue, Feb 5, 2013 at 2:36 AM, Vladimir '=CF=86-coder/phcoder' Serbinenko =
<
phcoder@gmail.com> wrote:

> On 05.02.2013 06:32, Chris Murphy wrote:
>
> >
> > On Feb 4, 2013, at 9:35 PM, "D.J.J. Ring, Jr." <n1ea@arrl.net> wrote:
> >
> >> Hello everyone,
> >>
> >> I thought I'd post here as my post is not exactly help, but that also
> will be welcome.
> >>
> >> Prior to GRUB2 it was quite easy to change virtual console resolution.
> >>
> >> There are some of us who still use console without  X windows.  One
> such group is older persons who cannot see at anything except 640x480
> resolution.
> >
> > Well technically that's a terrible resolution for reading due to
> pixelization. The better way to deal with this is setting a larger font
> size for the higher resolution of the display. I can't even think of any
> laptop or desktop LCD's with a native resolution of 640x480. So to force =
it
> to a lower, and thus non-native resolution, makes the problem worse.
> >
>
> Agreed. To increase font size regenerate unicode.pf2 using grub-mkfont
> with appropriate -s option. E.g.
> grub-mkfont -s 24 -o unicode.pf2 /usr/share/fonts/X11/mis/unifont.pcf.gz
>
> Put resulting file in /boot/grub/unicode_24.pf2 and add
> GRUB_FONT_PATH=3D/boot/grub/unicode_24.pf2
> to /etc/default/grub
>
> > Chris Murphy
> > _______________________________________________
> > Grub-devel mailing list
> > Grub-devel@gnu.org
> > https://lists.gnu.org/mailman/listinfo/grub-devel
> >
>
>
>
> --
> Regards
> Vladimir '=CF=86-coder/phcoder' Serbinenko
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>
>

--e89a8f2348a9e3d13504d4fb9e29
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

I understand now.=C2=A0 The config files are up to the Distibution.<br><br>=
I tried what you advised, Chris, but I have no such directory:<br><br>=C2=
=A0ls /usr/share/fonts/X11/<br>100dpi/=C2=A0=C2=A0=C2=A0 75dpi/=C2=A0=C2=A0=
=C2=A0=C2=A0 encodings/ misc/=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 Type1/=C2=A0=C2=
=A0=C2=A0=C2=A0 util/<br>

<br>So the command:<br>=C2=A0<br>
grub-mkfont -s 24 -o unicode.pf2 /usr/share/fonts/X11/mis/unifont.pcf.gz<br=
><br>fails on me.<br clear=3D"all"><div><div>


<div dir=3D"ltr" style=3D"color:rgb(0,0,0);padding:10px 0pt 5px;font-family=
:arial,sans-serif;font-size:13.3px"># can&#39;t open file /usr/share/fonts/=
X11/mis/unifont.pcf.gz, index 0: error 1: cannot open resource<br><br>Furth=
ermore, I have no such file unifont.pcf.gz on the system.<br>

<br>Can you be of further help, I very much appreciate your help.<br><br>Da=
vid J. Ring, Jr.<br><br><font style=3D"font-family:arial,sans-serif;font-si=
ze:13.3px;vertical-align:middle"></font></div></div><div style=3D"font-size=
:13.3px;padding-bottom:5px">

<span style=3D"font-size:13.3px">=3D30=3D</span></div></div>
<br><br><div class=3D"gmail_quote">On Tue, Feb 5, 2013 at 2:36 AM, Vladimir=
 &#39;=CF=86-coder/phcoder&#39; Serbinenko <span dir=3D"ltr">&lt;<a href=3D=
"mailto:phcoder@gmail.com" target=3D"_blank">phcoder@gmail.com</a>&gt;</spa=
n> wrote:<br>

<blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1p=
x #ccc solid;padding-left:1ex"><div class=3D"im">On 05.02.2013 06:32, Chris=
 Murphy wrote:<br>
<br>
&gt;<br>
&gt; On Feb 4, 2013, at 9:35 PM, &quot;D.J.J. Ring, Jr.&quot; &lt;<a href=
=3D"mailto:n1ea@arrl.net">n1ea@arrl.net</a>&gt; wrote:<br>
&gt;<br>
&gt;&gt; Hello everyone,<br>
&gt;&gt;<br>
&gt;&gt; I thought I&#39;d post here as my post is not exactly help, but th=
at also will be welcome.<br>
&gt;&gt;<br>
&gt;&gt; Prior to GRUB2 it was quite easy to change virtual console resolut=
ion.<br>
&gt;&gt;<br>
&gt;&gt; There are some of us who still use console without =C2=A0X windows=
. =C2=A0One such group is older persons who cannot see at anything except 6=
40x480 resolution.<br>
&gt;<br>
&gt; Well technically that&#39;s a terrible resolution for reading due to p=
ixelization. The better way to deal with this is setting a larger font size=
 for the higher resolution of the display. I can&#39;t even think of any la=
ptop or desktop LCD&#39;s with a native resolution of 640x480. So to force =
it to a lower, and thus non-native resolution, makes the problem worse.<br>


&gt;<br>
<br>
</div>Agreed. To increase font size regenerate unicode.pf2 using grub-mkfon=
t with appropriate -s option. E.g.<br>
grub-mkfont -s 24 -o unicode.pf2 /usr/share/fonts/X11/mis/unifont.pcf.gz<br=
>
<br>
Put resulting file in /boot/grub/unicode_24.pf2 and add<br>
GRUB_FONT_PATH=3D/boot/grub/unicode_24.pf2<br>
to /etc/default/grub<br>
<div class=3D"im HOEnZb"><br>
&gt; Chris Murphy<br>
&gt; _______________________________________________<br>
&gt; Grub-devel mailing list<br>
&gt; <a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
&gt; <a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" target=
=3D"_blank">https://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
&gt;<br>
<br>
<br>
<br>
</div><div class=3D"HOEnZb"><div class=3D"h5">--<br>
Regards<br>
Vladimir &#39;=CF=86-coder/phcoder&#39; Serbinenko<br>
<br>
</div></div><br>_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" target=3D"_bl=
ank">https://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
<br></blockquote></div><br>

--e89a8f2348a9e3d13504d4fb9e29--

