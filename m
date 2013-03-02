Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1UBfcR-0003mq-4c
	for mharc-grub-devel@gnu.org; Sat, 02 Mar 2013 01:08:27 -0500
Received: from eggs.gnu.org ([208.118.235.92]:58005)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <djringjr@gmail.com>) id 1UBfcK-0003fY-PB
	for grub-devel@gnu.org; Sat, 02 Mar 2013 01:08:24 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <djringjr@gmail.com>) id 1UBfcG-0005MI-Qo
	for grub-devel@gnu.org; Sat, 02 Mar 2013 01:08:20 -0500
Received: from mail-ob0-x233.google.com ([2607:f8b0:4003:c01::233]:51016)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <djringjr@gmail.com>) id 1UBfcG-0005MC-JV
	for grub-devel@gnu.org; Sat, 02 Mar 2013 01:08:16 -0500
Received: by mail-ob0-f179.google.com with SMTP id un3so1077552obb.10
	for <grub-devel@gnu.org>; Fri, 01 Mar 2013 22:08:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:x-received:sender:in-reply-to:references:date
	:x-google-sender-auth:message-id:subject:from:to:content-type;
	bh=9DvbTUKrpa5KUGIaGDWBQZLH+OwpB9qLEx7nLY+HAiw=;
	b=u8zYybIHpNbOA80syOWbz0e7COwBoGBjwrzAiZXh+2wwJK7SmpSEAa8uXMPRZxG2r/
	lrnOeil9N8jT/6JP6YPDhy7aHWswYkFatWnWKdogWTjbbQThIstWee7TRWwAUHqbxkDd
	ZWOU5d91HThXVUM8qs2uv3urXVNYXARct2DoIF3deMKjGxdpJem6rx3DUoKFwNrOMIAH
	UxTsZLks4cmEcjrKLwm9qrMM3Sudzj1PqIJY0L7Y6Oungt6vcCL2tFFvVTKu5MPP4d3E
	Q9t4BIcy26jws/fITuRBNtAyvgQ8iyA4Kc4iu76AKTQ77qUFEyta/cz/M0CxfyQI+Uym
	JN0A==
MIME-Version: 1.0
X-Received: by 10.60.5.165 with SMTP id t5mr10820282oet.117.1362204495696;
	Fri, 01 Mar 2013 22:08:15 -0800 (PST)
Sender: djringjr@gmail.com
Received: by 10.76.87.5 with HTTP; Fri, 1 Mar 2013 22:08:15 -0800 (PST)
Received: by 10.76.87.5 with HTTP; Fri, 1 Mar 2013 22:08:15 -0800 (PST)
In-Reply-To: <BLU002-W38C02C7D622E3B031DD59CFDF80@phx.gbl>
References: <BLU002-W38C02C7D622E3B031DD59CFDF80@phx.gbl>
Date: Sat, 2 Mar 2013 01:08:15 -0500
X-Google-Sender-Auth: HfyETelQTQE1uIL61Vwq4Y-SfHQ
Message-ID: <CADO5RbhvmjqQsKbMBdK31xWMigAyGQxgCSC6P8oB2Ry5EGvdCw@mail.gmail.com>
Subject: RE: Console Resolution with GRUB2
From: "D.J.J. Ring, Jr." <n1ea@arrl.net>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=e89a8ff253f613db6e04d6eaf399
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:4003:c01::233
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
X-List-Received-Date: Sat, 02 Mar 2013 06:08:24 -0000

--e89a8ff253f613db6e04d6eaf399
Content-Type: text/plain; charset=UTF-8

Yes but making a large font still does not cange the resolution down to
640x480 as needed by ncurses programs like Debian's aptitude.

Why cannot GRUB put back the easy to use command to change the boot screen.

I am not looking to make large fonts in high resolution, I am trying to get
console resolution to what ncurses and ASCII graphics use.

I am using a kernel from kernel.org, there was a eay to do this by
modifying gfxpayload=keep and such lines but with the latest version of
grub even this difficult system no longer works.

Also if I install Grub-legacy, I can change the boot parameters to specify
resolution.  Everything is the same except those files  that were removed
by purging grub and installing grub-legacy.

Why can't this feature be kept?  It ensures compatability for those users
who wish to have a console only system.

If I can get what I want by removing grub and installing grub legacy, what
is changing is just grub.  Grub generates grub.cfg and that is the
problem:  tell Grub to allow an easy to enter resolution parameter like
grub-legacy allows.  Just bring back that feature for us console users.
Some day you wont be able to see the high resolution console with the tiny
letters :-)

Can you do this for us.

David
On Mar 1, 2013 11:07 PM, "Gerard Butler" <legendary_bibo@hotmail.com> wrote:

> A few things, you can lower the resolution of grub to make the console
> look bigger I guess, or you can use grub-mkfont to generate a larger font
> and set that as your grub font. From the sounds of it you're also having
> issue with the tty font which I googled and found that yjou could
> reconfigure the font size (I don't know what distro you're using, but
> there's stuff on Ask Ubuntu).
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>
>

--e89a8ff253f613db6e04d6eaf399
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<p>Yes but making a large font still does not cange the resolution down to =
640x480 as needed by ncurses programs like Debian&#39;s aptitude.</p>
<p>Why cannot GRUB put back the easy to use command to change the boot scre=
en.</p>
<p>I am not looking to make large fonts in high resolution, I am trying to =
get console resolution to what ncurses and ASCII graphics use.</p>
<p>I am using a kernel from <a href=3D"http://kernel.org">kernel.org</a>, t=
here was a eay to do this by modifying gfxpayload=3Dkeep and such lines but=
 with the latest version of grub even this difficult system no longer works=
.</p>

<p>Also if I install Grub-legacy, I can change the boot parameters to speci=
fy resolution.=C2=A0 Everything is the same except those files=C2=A0 that w=
ere removed by purging grub and installing grub-legacy.</p>
<p>Why can&#39;t this feature be kept?=C2=A0 It ensures compatability for t=
hose users who wish to have a console only system.</p>
<p>If I can get what I want by removing grub and installing grub legacy, wh=
at is changing is just grub.=C2=A0 Grub generates grub.cfg and that is the =
problem:=C2=A0 tell Grub to allow an easy to enter resolution parameter lik=
e grub-legacy allows.=C2=A0 Just bring back that feature for us console use=
rs.=C2=A0 Some day you wont be able to see the high resolution console with=
 the tiny letters :-)</p>

<p>Can you do this for us.</p>
<p>David</p>
<div class=3D"gmail_quote">On Mar 1, 2013 11:07 PM, &quot;Gerard Butler&quo=
t; &lt;<a href=3D"mailto:legendary_bibo@hotmail.com">legendary_bibo@hotmail=
.com</a>&gt; wrote:<br type=3D"attribution"><blockquote class=3D"gmail_quot=
e" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">



<div><div dir=3D"ltr">A few things, you can lower the resolution of grub to=
 make the console look bigger I guess, or you can use grub-mkfont to genera=
te a larger font and set that as your grub font. From the sounds of it you&=
#39;re also having issue with the tty font which I googled and found that y=
jou could reconfigure the font size (I don&#39;t know what distro you&#39;r=
e using, but there&#39;s stuff on Ask Ubuntu).<br>
 		 	   		  </div></div>
<br>_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" target=3D"_bl=
ank">https://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
<br></blockquote></div>

--e89a8ff253f613db6e04d6eaf399--

