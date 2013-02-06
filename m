Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1U2wDi-0006K9-Pf
	for mharc-grub-devel@gnu.org; Tue, 05 Feb 2013 23:02:50 -0500
Received: from eggs.gnu.org ([208.118.235.92]:50454)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <djringjr@gmail.com>) id 1U2wDc-0006K3-T4
	for grub-devel@gnu.org; Tue, 05 Feb 2013 23:02:49 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <djringjr@gmail.com>) id 1U2wDX-0003rM-BS
	for grub-devel@gnu.org; Tue, 05 Feb 2013 23:02:44 -0500
Received: from mail-lb0-f175.google.com ([209.85.217.175]:60250)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <djringjr@gmail.com>) id 1U2wDW-0003rG-Vu
	for grub-devel@gnu.org; Tue, 05 Feb 2013 23:02:39 -0500
Received: by mail-lb0-f175.google.com with SMTP id n3so825649lbo.6
	for <grub-devel@gnu.org>; Tue, 05 Feb 2013 20:02:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:x-received:sender:in-reply-to:references:date
	:x-google-sender-auth:message-id:subject:from:to:content-type;
	bh=hLEj81O4w3EhO00+IZaW3r+N5knk2Qg0lHmW/CQd1pQ=;
	b=i2vTcJi/pX57IpkNQ8uhNZ1Ut4I27QPC/Nop6J8huV/6hLbaqZpoLGa01zsa1W1ahz
	tOMOfq5HR1BwDoBfjHxjWSB6lYB8SvyqA5hTkoWcR9ttddAn5mBgAhAhFFPFIBkDppLI
	uN5CLeoR37I0j7nklxy/iHkKims9HKwXZqa7iF+bETOifs6AY+5bxIH2a2Nv3TMJSPaf
	GbVNIvJOmS8PahsG+DIIFnyoG55g9qCwlSmzTad6e/Agzj9uPtyVcNHWc9bso7AtiIb5
	Xru4VfW6B4pdc+1OofMb7D4RKHjDmW0v5JHmuau1xtOR/6XnjZa7p8O4K/FnSNga50x5
	JIQQ==
MIME-Version: 1.0
X-Received: by 10.112.26.41 with SMTP id i9mr10672492lbg.77.1360123357732;
	Tue, 05 Feb 2013 20:02:37 -0800 (PST)
Sender: djringjr@gmail.com
Received: by 10.114.69.47 with HTTP; Tue, 5 Feb 2013 20:02:37 -0800 (PST)
Received: by 10.114.69.47 with HTTP; Tue, 5 Feb 2013 20:02:37 -0800 (PST)
In-Reply-To: <CADO5Rbi_0sC33nSfohfFFALRVHPoftPmNx7FAbtWmSwoxiYoUw@mail.gmail.com>
References: <CADO5Rbh-=WhzRaJ3kX8KPNcoOwQDnWQ-9vUykOPYPYmRn9b55w@mail.gmail.com>
	<7BA83AD3-3A95-48E9-A48D-32A2EA555D7C@colorremedies.com>
	<5110B696.6040705@gmail.com>
	<CADO5Rbhi5Z80MeDv5X58f8r1VBqG9pGr1PnZMMaCw6wZ=g4KpQ@mail.gmail.com>
	<CADO5Rbi_0sC33nSfohfFFALRVHPoftPmNx7FAbtWmSwoxiYoUw@mail.gmail.com>
Date: Tue, 5 Feb 2013 23:02:37 -0500
X-Google-Sender-Auth: 8xA-kBRgE2yJCDefsZeusswNs0g
Message-ID: <CADO5Rbg7yp34JWdyz1+NoAr0Z2HO9EUTYs1Dr9ieFc-06pH4zw@mail.gmail.com>
Subject: Re: Console Resolution with GRUB2
From: "D.J.J. Ring, Jr." <n1ea@arrl.net>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=bcaec553ff3896a1c504d50665ae
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [fuzzy]
X-Received-From: 209.85.217.175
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
X-List-Received-Date: Wed, 06 Feb 2013 04:02:49 -0000

--bcaec553ff3896a1c504d50665ae
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

I don't know if this message was seen  by the list.

DR
 On Feb 5, 2013 10:18 AM, "D.J.J. Ring, Jr." <n1ea@arrl.net> wrote:

> I understand that Chris typed the wrong directory.  Instead of mis it
> should have been misc.
>
> I also found I did not have the package unifont installed.
>
> I installed unifont, and now I have the file in the misc folder:
>
>  locate unifont.pcf.gz
> /usr/share/fonts/X11/misc/unifont.pcf.gz
>
> However when I run this command I receive an error that I cannot generate
> 24x24 font size.
>
> # grub-mkfont -s 24 -o unicode.pf2 /usr/share/fonts/X11/misc/unifont.pcf.=
gz
> grub-mkfont: error: can't set 24x24 font size.
>
> Do I need a package to generate these font sizes, if so, which ones?
>
> Thanks,
>
> DR
>
> On Tue, Feb 5, 2013 at 10:10 AM, D.J.J. Ring, Jr. <n1ea@arrl.net> wrote:
>
>> I understand now.  The config files are up to the Distibution.
>>
>> I tried what you advised, Chris, but I have no such directory:
>>
>>  ls /usr/share/fonts/X11/
>> 100dpi/    75dpi/     encodings/ misc/      Type1/     util/
>>
>> So the command:
>>
>>
>> grub-mkfont -s 24 -o unicode.pf2 /usr/share/fonts/X11/mis/unifont.pcf.gz
>>
>> fails on me.
>> # can't open file /usr/share/fonts/X11/mis/unifont.pcf.gz, index 0: erro=
r
>> 1: cannot open resource
>>
>> Furthermore, I have no such file unifont.pcf.gz on the system.
>>
>> Can you be of further help, I very much appreciate your help.
>>
>> David J. Ring, Jr.
>>
>> =3D30=3D
>>
>>
>> On Tue, Feb 5, 2013 at 2:36 AM, Vladimir '=CF=86-coder/phcoder' Serbinen=
ko <
>> phcoder@gmail.com> wrote:
>>
>>> On 05.02.2013 06:32, Chris Murphy wrote:
>>>
>>> >
>>> > On Feb 4, 2013, at 9:35 PM, "D.J.J. Ring, Jr." <n1ea@arrl.net> wrote:
>>> >
>>> >> Hello everyone,
>>> >>
>>> >> I thought I'd post here as my post is not exactly help, but that als=
o
>>> will be welcome.
>>> >>
>>> >> Prior to GRUB2 it was quite easy to change virtual console resolutio=
n.
>>> >>
>>> >> There are some of us who still use console without  X windows.  One
>>> such group is older persons who cannot see at anything except 640x480
>>> resolution.
>>> >
>>> > Well technically that's a terrible resolution for reading due to
>>> pixelization. The better way to deal with this is setting a larger font
>>> size for the higher resolution of the display. I can't even think of an=
y
>>> laptop or desktop LCD's with a native resolution of 640x480. So to forc=
e it
>>> to a lower, and thus non-native resolution, makes the problem worse.
>>> >
>>>
>>> Agreed. To increase font size regenerate unicode.pf2 using grub-mkfont
>>> with appropriate -s option. E.g.
>>> grub-mkfont -s 24 -o unicode.pf2 /usr/share/fonts/X11/mis/unifont.pcf.g=
z
>>>
>>> Put resulting file in /boot/grub/unicode_24.pf2 and add
>>> GRUB_FONT_PATH=3D/boot/grub/unicode_24.pf2
>>> to /etc/default/grub
>>>
>>> > Chris Murphy
>>> > _______________________________________________
>>> > Grub-devel mailing list
>>> > Grub-devel@gnu.org
>>> > https://lists.gnu.org/mailman/listinfo/grub-devel
>>> >
>>>
>>>
>>>
>>> --
>>> Regards
>>> Vladimir '=CF=86-coder/phcoder' Serbinenko
>>>
>>>
>>> _______________________________________________
>>> Grub-devel mailing list
>>> Grub-devel@gnu.org
>>> https://lists.gnu.org/mailman/listinfo/grub-devel
>>>
>>>
>>
>

--bcaec553ff3896a1c504d50665ae
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<p>I don&#39;t know if this message was seen=C2=A0 by the list.</p>
<p>DR<br>
</p>
<div class=3D"gmail_quote">On Feb 5, 2013 10:18 AM, &quot;D.J.J. Ring, Jr.&=
quot; &lt;<a href=3D"mailto:n1ea@arrl.net">n1ea@arrl.net</a>&gt; wrote:<br =
type=3D"attribution"><blockquote class=3D"gmail_quote" style=3D"margin:0 0 =
0 .8ex;border-left:1px #ccc solid;padding-left:1ex">
I understand that Chris typed the wrong directory.=C2=A0 Instead of mis it =
should have been misc.<br><br>I also found I did not have the package unifo=
nt installed.<br><br>I installed unifont, and now I have the file in the mi=
sc folder:<br>

<br>=C2=A0locate unifont.pcf.gz<br>/usr/share/fonts/X11/misc/unifont.pcf.gz=
<br><br>However when I run this command I receive an error that I cannot ge=
nerate 24x24 font size.<br><br># grub-mkfont -s 24 -o unicode.pf2 /usr/shar=
e/fonts/X11/misc/unifont.pcf.gz<br>

grub-mkfont: error: can&#39;t set 24x24 font size.<br><br>Do I need a packa=
ge to generate these font sizes, if so, which ones?<br><br>Thanks,<br><br>D=
R<br><br><div class=3D"gmail_quote">On Tue, Feb 5, 2013 at 10:10 AM, D.J.J.=
 Ring, Jr. <span dir=3D"ltr">&lt;<a href=3D"mailto:n1ea@arrl.net" target=3D=
"_blank">n1ea@arrl.net</a>&gt;</span> wrote:<br>

<blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1p=
x #ccc solid;padding-left:1ex">I understand now.=C2=A0 The config files are=
 up to the Distibution.<br><br>I tried what you advised, Chris, but I have =
no such directory:<br>

<br>=C2=A0ls /usr/share/fonts/X11/<br>100dpi/=C2=A0=C2=A0=C2=A0 75dpi/=C2=
=A0=C2=A0=C2=A0=C2=A0 encodings/ misc/=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 Type1/=
=C2=A0=C2=A0=C2=A0=C2=A0 util/<br>
<br>So the command:<div><br>=C2=A0<br>
grub-mkfont -s 24 -o unicode.pf2 /usr/share/fonts/X11/mis/unifont.pcf.gz<br=
><br></div>fails on me.<br clear=3D"all"><div><div>


<div dir=3D"ltr" style=3D"font-size:13.3px;font-family:arial,sans-serif;pad=
ding:10px 0pt 5px"># can&#39;t open file /usr/share/fonts/X11/mis/unifont.p=
cf.gz, index 0: error 1: cannot open resource<br><br>Furthermore, I have no=
 such file unifont.pcf.gz on the system.<br>


<br>Can you be of further help, I very much appreciate your help.<br><br>Da=
vid J. Ring, Jr.<br><br><font style=3D"font-family:arial,sans-serif;font-si=
ze:13.3px;vertical-align:middle"></font></div></div><div style=3D"font-size=
:13.3px;padding-bottom:5px">


<span style=3D"font-size:13.3px">=3D30=3D</span></div></div><div><div>
<br><br><div class=3D"gmail_quote">On Tue, Feb 5, 2013 at 2:36 AM, Vladimir=
 &#39;=CF=86-coder/phcoder&#39; Serbinenko <span dir=3D"ltr">&lt;<a href=3D=
"mailto:phcoder@gmail.com" target=3D"_blank">phcoder@gmail.com</a>&gt;</spa=
n> wrote:<br>


<blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1p=
x #ccc solid;padding-left:1ex"><div>On 05.02.2013 06:32, Chris Murphy wrote=
:<br>
<br>
&gt;<br>
&gt; On Feb 4, 2013, at 9:35 PM, &quot;D.J.J. Ring, Jr.&quot; &lt;<a href=
=3D"mailto:n1ea@arrl.net" target=3D"_blank">n1ea@arrl.net</a>&gt; wrote:<br=
>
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
<div><br>
&gt; Chris Murphy<br>
&gt; _______________________________________________<br>
&gt; Grub-devel mailing list<br>
&gt; <a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-devel@gnu=
.org</a><br>
&gt; <a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" target=
=3D"_blank">https://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
&gt;<br>
<br>
<br>
<br>
</div><div><div>--<br>
Regards<br>
Vladimir &#39;=CF=86-coder/phcoder&#39; Serbinenko<br>
<br>
</div></div><br>_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-devel@gnu.org<=
/a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" target=3D"_bl=
ank">https://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
<br></blockquote></div><br>
</div></div></blockquote></div><br>
</blockquote></div>

--bcaec553ff3896a1c504d50665ae--

