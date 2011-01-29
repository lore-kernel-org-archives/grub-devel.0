Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Pj0aI-0001h3-L3
	for mharc-grub-devel@gnu.org; Fri, 28 Jan 2011 21:30:42 -0500
Received: from [140.186.70.92] (port=53937 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Pj0aF-0001dg-4n
	for grub-devel@gnu.org; Fri, 28 Jan 2011 21:30:40 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <jeff.chua.linux@gmail.com>) id 1Pj0aD-0006F8-Kq
	for grub-devel@gnu.org; Fri, 28 Jan 2011 21:30:39 -0500
Received: from mail-iy0-f169.google.com ([209.85.210.169]:56387)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <jeff.chua.linux@gmail.com>) id 1Pj0aD-0006Ey-Eu
	for grub-devel@gnu.org; Fri, 28 Jan 2011 21:30:37 -0500
Received: by iyj17 with SMTP id 17so3710760iyj.0
	for <grub-devel@gnu.org>; Fri, 28 Jan 2011 18:30:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:in-reply-to:references:date
	:message-id:subject:from:to:content-type;
	bh=hwPeLfA9witDxIEjvfv9QqPDF2Bjh99DEk6CV//Kxfw=;
	b=Wfw8N1COTaqyp1CJ8upp8IWT+rSOJP1MP3cD9v070J9tZlXfhQUtaMUoloRK5EnjLC
	80iHFQJB16KyQKmKVyb5iwFhJd1qJe56ttu8jaWIzKZ8+8ljWL3nvrXhkhlgtTdEVKGw
	Ksg5llobqUyqk+R2v3a8DDZ8ZSXL6i2dwudb8=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=BCChiDYv4Zcd9S+zpeIUyFyAZHSxwK4Q1cJAL/yl8QVV+73UPeIjasy5vfIuEJXWwu
	mkMq2NF66Pk1hHdBCZ/FGrZntd95Dr7ddBlU1iVrFzPP8vS2VlZPsAIJONn0NCCHcVAr
	jKGpm0a40d/+pTD8b7VNVxfwywULpRCRbuCVk=
MIME-Version: 1.0
Received: by 10.42.164.138 with SMTP id g10mr4746686icy.389.1296268236486;
	Fri, 28 Jan 2011 18:30:36 -0800 (PST)
Received: by 10.42.165.194 with HTTP; Fri, 28 Jan 2011 18:30:36 -0800 (PST)
In-Reply-To: <4D43418B.1040102@gmail.com>
References: <Pine.LNX.4.64.1101282233550.2966@boston.corp.fedex.com>
	<4D43418B.1040102@gmail.com>
Date: Sat, 29 Jan 2011 10:30:36 +0800
Message-ID: <AANLkTi=GDVQeC1gS9iF3G7iEROX2Kp5PVctSxhfBaVNF@mail.gmail.com>
From: Jeff Chua <jeff.chua.linux@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=90e6ba6e8c96c4f8d0049af2f720
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 209.85.210.169
Subject: Re: grub2 vga problem with [revno: 3054]
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sat, 29 Jan 2011 02:30:40 -0000

--90e6ba6e8c96c4f8d0049af2f720
Content-Type: text/plain; charset=ISO-8859-7
Content-Transfer-Encoding: quoted-printable

2011/1/29 Vladimir '=F6-coder/phcoder' Serbinenko <phcoder@gmail.com>

> On 01/28/2011 05:35 PM, Jeff Chua wrote:
> >
> > It seems after revno: 3504 is applied, booting linux with
> > terminal_output gfxterm and background_image caused the screen to
> > hang. Reverting the patch solves the problem.
> >
> Have you tried
> gfxpayloadforcelfb=3Dy
>

Here's my grub.cfg ...

set default=3D0
set gfxmode=3D"1024x768x32,800x600x32,640x480x32,1024x768,800x600"
set timeout=3D0
set gfxpayload=3Dkeep
set gfxpayloadforcelfb=3Dy

insmod vbe
insmod gfxterm
insmod font
insmod jpeg

loadfont /grub/ascii.pf2
terminal_output gfxterm
background_image /grub/img.jpg


Tried. It seems it switch to console mode after showing the splash screen,
and the fonts are not linux native fonts as when it is set to
"terminal_output console". I can boot up to X, but switching to the console
would hang the screen or hang when X terminates.

If I remove the "set gfxpayload=3Dkeep", the boot up will be ok. It'll swit=
ch
to console mode after displaying the splash screen. But, I would like the
previous behavior of hiding the console using "set gfxpayload=3Dkeep".

Thanks,
Jeff

--90e6ba6e8c96c4f8d0049af2f720
Content-Type: text/html; charset=ISO-8859-7
Content-Transfer-Encoding: quoted-printable

<br><br><div class=3D"gmail_quote">2011/1/29 Vladimir &#39;=F6-coder/phcode=
r&#39; Serbinenko <span dir=3D"ltr">&lt;<a href=3D"mailto:phcoder@gmail.com=
">phcoder@gmail.com</a>&gt;</span><br><blockquote class=3D"gmail_quote" sty=
le=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex;">
<div class=3D"im">On 01/28/2011 05:35 PM, Jeff Chua wrote:<br>
&gt;<br>
&gt; It seems after revno: 3504 is applied, booting linux with<br>
&gt; terminal_output gfxterm and background_image caused the screen to<br>
&gt; hang. Reverting the patch solves the problem.<br>
&gt;<br>
</div>Have you tried<br>
gfxpayloadforcelfb=3Dy<br></blockquote><div><br>Here&#39;s my grub.cfg ...<=
br><br>set default=3D0<br>set gfxmode=3D&quot;1024x768x32,800x600x32,640x48=
0x32,1024x768,800x600&quot;<br>set timeout=3D0<br>set gfxpayload=3Dkeep<br>=
set gfxpayloadforcelfb=3Dy<br>
<br>insmod vbe<br>insmod gfxterm<br>insmod font<br>insmod jpeg<br><br>loadf=
ont /grub/ascii.pf2<br>terminal_output gfxterm<br>background_image /grub/im=
g.jpg<br><br><br>Tried. It seems it switch to console mode after showing th=
e splash screen, and the fonts are not linux native fonts as when it is set=
 to &quot;terminal_output console&quot;. I can boot up to X, but switching =
to the console would hang the screen or hang when X terminates.<br>
<br>If I remove the &quot;set gfxpayload=3Dkeep&quot;, the boot up will be =
ok. It&#39;ll switch to console mode after displaying the splash screen. Bu=
t, I would like the previous behavior of hiding the console using &quot;set=
 gfxpayload=3Dkeep&quot;.<br>
<br>Thanks,<br>Jeff<br><br><br></div></div>

--90e6ba6e8c96c4f8d0049af2f720--

