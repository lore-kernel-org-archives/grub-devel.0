Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Xr82c-0006v6-SV
	for mharc-grub-devel@gnu.org; Wed, 19 Nov 2014 11:23:38 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:39466)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <sevenbitstech@gmail.com>) id 1Xr82Z-0006tX-Qj
	for grub-devel@gnu.org; Wed, 19 Nov 2014 11:23:36 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <sevenbitstech@gmail.com>) id 1Xr82Y-0008Nu-N8
	for grub-devel@gnu.org; Wed, 19 Nov 2014 11:23:35 -0500
Received: from mail-wg0-x229.google.com ([2a00:1450:400c:c00::229]:36314)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <sevenbitstech@gmail.com>) id 1Xr82Y-0008Nl-FP
	for grub-devel@gnu.org; Wed, 19 Nov 2014 11:23:34 -0500
Received: by mail-wg0-f41.google.com with SMTP id y19so1237573wgg.0
	for <grub-devel@gnu.org>; Wed, 19 Nov 2014 08:23:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type; bh=G80hhU9dshllgxSN/fzTRzhwL3bCpmuZQwIo+8/6bEQ=;
	b=uqdd6rM9Q/Lec+zXaJcTnGjAurv+4nV1+8ONZKtpUX8Ymee6JHjbB1iZjfeNOEXKxd
	q9eIMx4bWdAtsC2sehr07hxAYBEiZgz/I6bMlKsMVMsb+4NBsJgAc+tlbA7y0SZEUtV0
	9ndOsApgM7SP5nI0aSVJcSLmmka3LeWPwEPBMtD31r78gx1Mz8jwDShFWTJ1Ci5GGlHM
	FIZ6IPbexX51GmCPX8vy4sDjFjiJA4WxoDQodjsHN6cu+hh75IIu/nNvC94Gooxpf9EE
	8zCjWpSM4WSOUyyx6VwVXEzv1eh7eeD78Eea7MpPoLBWduDvlMlFo8E9K5M1tdMRwzrU
	HDLA==
MIME-Version: 1.0
X-Received: by 10.194.77.142 with SMTP id s14mr60855444wjw.94.1416414213338;
	Wed, 19 Nov 2014 08:23:33 -0800 (PST)
Received: by 10.27.212.208 with HTTP; Wed, 19 Nov 2014 08:23:33 -0800 (PST)
In-Reply-To: <trinity-3f3a394e-7d3c-40e5-8786-06629e926450-1416323164165@3capp-gmx-bs69>
References: <trinity-3f3a394e-7d3c-40e5-8786-06629e926450-1416323164165@3capp-gmx-bs69>
Date: Wed, 19 Nov 2014 11:23:33 -0500
Message-ID: <CAKCeAn8zmQrxV=a+HUH=jS=f_MWyMyiQOJyA7LYTZpPhBDrqdQ@mail.gmail.com>
Subject: Re: IDE compilation
From: SevenBits <sevenbitstech@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=047d7bfd02920a7c0b050838a266
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c00::229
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
X-List-Received-Date: Wed, 19 Nov 2014 16:23:36 -0000

--047d7bfd02920a7c0b050838a266
Content-Type: text/plain; charset=UTF-8

On Tuesday, November 18, 2014, Michael Heng <jon-z@gmx.de> wrote:

>  Hello,
>
> I want to know what a IDE do you all use? I just have download the grub 2
> project. Can you advise me how to setting up eclipse to import as a
> project, how can I debug it?
>

Please, don't post mail in HTML format. That's not good manners.

As I stated to you on help-grub, low-level projects like GRUB are typically
built without IDEs, as they can get in the way. In you want to debug, use a
hardware debugger or go old school and use print statements. It's
surprisingly effective, considering you can't typically develop code the
"normal" way with a boot loader as low-level as GRUB.

There is limited for x86 debugging with gdb, but this isn't documented all
that well (GRUB's documentation is falling behind).


>
> Kindly regards
>
>
> Michael
>

--047d7bfd02920a7c0b050838a266
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On Tuesday, November 18, 2014, Michael Heng &lt;<a href=3D"mailto:jon-z@gmx=
.de">jon-z@gmx.de</a>&gt; wrote:<br><blockquote class=3D"gmail_quote" style=
=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex"><div><di=
v style=3D"font-family:Verdana;font-size:12.0px"><div>
<div style=3D"font-family:Verdana;font-size:12.0px">
<div>Hello,</div>

<div>=C2=A0</div>

<div>I want to know what a IDE do you all use? I just have download the gru=
b 2 project. Can you advise me how to setting up eclipse to import as a pro=
ject, how can I debug it?</div></div></div></div></div></blockquote><div><b=
r></div><div>Please, don&#39;t post mail in HTML format. That&#39;s not goo=
d manners.</div><div><br></div><div>As I stated to you=C2=A0on help-grub, l=
ow-level projects like GRUB are typically built without IDEs, as they can g=
et in the way. In you want to debug, use a hardware debugger or go old scho=
ol and use print statements. It&#39;s surprisingly effective, considering y=
ou can&#39;t typically develop code the &quot;normal&quot; way with a boot =
loader as low-level as GRUB.</div><div><br></div><div>There is limited for =
x86 debugging with gdb, but this isn&#39;t documented all that well (GRUB&#=
39;s documentation is falling behind).</div><div>=C2=A0</div><blockquote cl=
ass=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;p=
adding-left:1ex"><div><div style=3D"font-family:Verdana;font-size:12.0px"><=
div><div style=3D"font-family:Verdana;font-size:12.0px">

<div>=C2=A0</div>

<div>Kindly regards</div>

<div>=C2=A0</div>

<div>=C2=A0</div>

<div>Michael</div>
</div>
</div></div></div>

</blockquote>

--047d7bfd02920a7c0b050838a266--

