Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1WEsng-00005r-Bp
	for mharc-grub-devel@gnu.org; Sat, 15 Feb 2014 22:53:52 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:39276)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <gregg.drwho8@gmail.com>) id 1WEsnc-00005k-Hi
	for grub-devel@gnu.org; Sat, 15 Feb 2014 22:53:51 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <gregg.drwho8@gmail.com>) id 1WEsna-0007j2-1C
	for grub-devel@gnu.org; Sat, 15 Feb 2014 22:53:48 -0500
Received: from mail-pa0-x22b.google.com ([2607:f8b0:400e:c03::22b]:42629)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <gregg.drwho8@gmail.com>) id 1WEsnZ-0007it-Kv
	for grub-devel@gnu.org; Sat, 15 Feb 2014 22:53:45 -0500
Received: by mail-pa0-f43.google.com with SMTP id rd3so13875088pab.16
	for <grub-devel@gnu.org>; Sat, 15 Feb 2014 19:53:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type; bh=JCxfo/JsfVEqDNbzSRrxCMGNq1nDMHMW5MPYdrBTwGU=;
	b=YQ1kGAOlEkewJb9dg6w2o0GmGnxDwBfFrZnnb8p36IMBeDiW1dfcJhU58SJt2BNMu5
	jbmqtsTnFQoryqsLp2sql9mmuwH/p3riu16KTAM2V7Y3YSd25Rl+XN/rjJaMf0eMO0LT
	ZDa/Z8phRdK8IZULwtbnVyMqrpryrcWTIXeykxwKWt/RX3p8v3Fkgw36WxkBP7QZIOh8
	/ENjmPcxL9Dhh49rd5ska5QMf7n8P1V+cCN9RMmj6AGkKgH+H400Njc0FREYDagBt/lr
	L2LxA+bpiIGft1GKZBth1uYteGBCgdYj+0vijDFu9Zte1Z7w5p6Rjsz7uPQoFCBF40Zv
	jJnw==
MIME-Version: 1.0
X-Received: by 10.67.3.68 with SMTP id bu4mr171384pad.144.1392522824074; Sat,
	15 Feb 2014 19:53:44 -0800 (PST)
Received: by 10.68.244.198 with HTTP; Sat, 15 Feb 2014 19:53:44 -0800 (PST)
In-Reply-To: <CAP0tArCJ4HynAs-dstEFasE4AYZs2Om+WtdwEv4VkLDqG9xrSQ@mail.gmail.com>
References: <CAP0tArCJ4HynAs-dstEFasE4AYZs2Om+WtdwEv4VkLDqG9xrSQ@mail.gmail.com>
Date: Sat, 15 Feb 2014 22:53:44 -0500
Message-ID: <CAC5iaNHATqFc4=GnA8x28vua6G0=xayiSNSjzH5o0zLLMfuKbg@mail.gmail.com>
Subject: Re: Help me please!
From: Gregg Levine <gregg.drwho8@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=047d7b15fcc7454d0704f27dfcda
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:400e:c03::22b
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
X-List-Received-Date: Sun, 16 Feb 2014 03:53:51 -0000

--047d7b15fcc7454d0704f27dfcda
Content-Type: text/plain; charset=ISO-8859-1

Hello!
I see.
You do realize that this isn't the Coreboot List, but one on GRUB2? You
will need to join that list and explain your problems to them, in plain
text, not HTML formatted e-mail. And using the exact same steps that you
used to create that problem.

It may be possible then to revert back to your original OS, however from
this perspective it sadly isn't. And especially not from reading something
in HTML mail.

-----
Gregg C Levine gregg.drwho8@gmail.com
"This signature fought the Time Wars, time and again."


On Sat, Feb 15, 2014 at 3:13 PM, Juan David Alejandro Cadena Cedano <
jacadenac@unal.edu.co> wrote:

> Hi!
>
>
> I want to enable usb serial ... as it appears on the page:
> http://www.coreboot.org/GRUB2, but the terminal_output command print it:
>
>
> "Active output Terminals:
>
> vga_text
>
> Available output terminals:
>
> gfxterm spkmodem serial_ * mda_text cbmemc serial audio"
>
>
>
> then ls command print it:
>
> "(usb0) (memdisk)"
>
>
>
> but when I write "serial --speed=115200 --word=8 --parity=no --stop=1
> usb0" this print it:
>
> "serial port 'usb0' is not found"
>
>
>
> My computer is an Acer c710-2847 and it has a chromium OS, I wanted to add
> the seaBios to install Ubuntu from USB, but I overwrote the flash ROM and
> now my computer will not start, the seaBios not working. Not even shows me
> the options to choose... therefore I can't read the USB. I don't know what
> to do; I don't know how to come back to "Chrome OS" and I can't boot from
> the USB ...the only option is to use the GRUB2 command-line but I don't
> know how to use the serial usb on grub2
>
> I thank you so much
>
> --
> *Juan David Alejandro Cadena Cedano*
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>
>

--047d7b15fcc7454d0704f27dfcda
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">Hello!<div>I see.</div><div>You do realize that this isn&#=
39;t the Coreboot List, but one on GRUB2? You will need to join that list a=
nd explain your problems to them, in plain text, not HTML formatted e-mail.=
 And using the exact same steps that you used to create that problem.</div>
<div><br></div><div>It may be possible then to revert back to your original=
 OS, however from this perspective it sadly isn&#39;t. And especially not f=
rom reading something in HTML mail.<br><div class=3D"gmail_extra"><br clear=
=3D"all">
<div>-----<br>Gregg C Levine <a href=3D"mailto:gregg.drwho8@gmail.com">greg=
g.drwho8@gmail.com</a><br>&quot;This signature fought the Time Wars, time a=
nd again.&quot;</div>
<br><br><div class=3D"gmail_quote">On Sat, Feb 15, 2014 at 3:13 PM, Juan Da=
vid Alejandro Cadena Cedano <span dir=3D"ltr">&lt;<a href=3D"mailto:jacaden=
ac@unal.edu.co" target=3D"_blank">jacadenac@unal.edu.co</a>&gt;</span> wrot=
e:<br>
<blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1p=
x #ccc solid;padding-left:1ex"><div dir=3D"ltr"><div><p class=3D"MsoNormal"=
><span lang=3D"EN-US">Hi! </span></p><p class=3D"MsoNormal"><span lang=3D"E=
N-US"><br>
</span></p>

<p class=3D"MsoNormal"><span lang=3D"EN-US">I want to
enable usb serial ... as it appears on the page: <a href=3D"http://www.core=
boot.org/GRUB2" target=3D"_blank">http://www.coreboot.org/GRUB2</a>,
but the terminal_output command print it: </span></p>

<p class=3D"MsoNormal" style=3D"margin-bottom:0.0001pt"><span lang=3D"EN-US=
"><br></span></p><p class=3D"MsoNormal" style=3D"margin-bottom:0.0001pt"><s=
pan lang=3D"EN-US">&quot;Active output Terminals: </span></p>

<p class=3D"MsoNormal" style=3D"margin-bottom:0.0001pt"><span lang=3D"EN-US=
">vga_text </span></p>

<p class=3D"MsoNormal" style=3D"margin-bottom:0.0001pt"><span lang=3D"EN-US=
">Available output terminals: </span></p>

<p class=3D"MsoNormal" style=3D"margin-bottom:0.0001pt"><span lang=3D"EN-US=
">gfxterm spkmodem serial_ * mda_text
cbmemc serial audio&quot;</span></p>

<p class=3D"MsoNormal"><span lang=3D"EN-US">&nbsp;</span></p>

<p class=3D"MsoNormal"><span lang=3D"EN-US">then ls command
print it:</span></p>

<p class=3D"MsoNormal"><span lang=3D"EN-US">&quot;(usb0)
(memdisk)&quot;</span></p>

<p class=3D"MsoNormal"><span lang=3D"EN-US">&nbsp;</span></p>

<p class=3D"MsoNormal"><span lang=3D"EN-US">but when I
write &quot;serial --speed=3D115200 --word=3D8 --parity=3Dno --stop=3D1
usb0&quot; this print it:</span></p>

<p class=3D"MsoNormal"><span lang=3D"EN-US">&quot;serial
port &#39;usb0&#39; is not found&quot;</span></p>

<p class=3D"MsoNormal"><span lang=3D"EN-US">&nbsp;</span></p>

<p class=3D"MsoNormal"><span lang=3D"EN-US">My computer
is an Acer c710-2847 and it has a chromium OS, I wanted to add the seaBios =
to
install Ubuntu from USB, but I overwrote the flash ROM and now my computer =
will
not start, the seaBios not working. Not even shows me the options to choose=
...
therefore I can&rsquo;t read the USB. I don&rsquo;t know what to do; I don&=
rsquo;t know how to
come back to &quot;Chrome OS&quot; and I can&rsquo;t boot from the USB ...t=
he only
option is to use the GRUB2 command-line but I don&rsquo;t know how to use t=
he serial
usb on grub2</span></p><div><br></div><div>I thank you so much<span class=
=3D"HOEnZb"><font color=3D"#888888"><br></font></span></div><span class=3D"=
HOEnZb"><font color=3D"#888888"><div><br></div>-- <br><div dir=3D"ltr"><i><=
font face=3D"times new roman, serif">Juan David Alejandro Cadena Cedano</fo=
nt></i></div>

</font></span></div></div>
<br>_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" target=3D"_bl=
ank">https://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
<br></blockquote></div><br></div></div></div>

--047d7b15fcc7454d0704f27dfcda--

