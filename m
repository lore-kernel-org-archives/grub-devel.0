Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1cD584-0001NM-N9
	for mharc-grub-devel@gnu.org; Sat, 03 Dec 2016 02:53:04 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:53348)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <grigore@arista.com>) id 1cD582-0001Lp-J9
	for grub-devel@gnu.org; Sat, 03 Dec 2016 02:53:03 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <grigore@arista.com>) id 1cD581-0003Fz-K6
	for grub-devel@gnu.org; Sat, 03 Dec 2016 02:53:02 -0500
Received: from mail-io0-x230.google.com ([2607:f8b0:4001:c06::230]:36409)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <grigore@arista.com>) id 1cD581-0003Fb-AD
	for grub-devel@gnu.org; Sat, 03 Dec 2016 02:53:01 -0500
Received: by mail-io0-x230.google.com with SMTP id m5so382662681ioe.3
	for <grub-devel@gnu.org>; Fri, 02 Dec 2016 23:53:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arista.com; s=google;
	h=mime-version:from:date:message-id:subject:to;
	bh=xC/M9VFtSjbCmJV66TAPD2YvrNHvO/Zb2rKpz89pt+A=;
	b=fSPWnwaCb1lpkg9VEenridSvoWQd95rtA15j8Y4s32YqCcNIoJoKS/6dilhRXtoF5l
	7Mysa3DW/ulB65n2QskFJPbrjm50nsIwSxZSoYkZe6ttqaxEuTRtayxDyFbLjxYyhBYN
	IPPIZ8+mVuZlGF0OylHF29TWr+huqoGPEzgWc=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:from:date:message-id:subject:to;
	bh=xC/M9VFtSjbCmJV66TAPD2YvrNHvO/Zb2rKpz89pt+A=;
	b=IPP92msfBoOT/sG9Kfvr99HURDfYybUALL7hsS0fZgfoydRX9efqoV8m0eRquIguF8
	9G5+Ij/EEh/FOFpLDK/48V0I4cK0MFrs+b/v1MLwwU6VZsE9m/BTfrxuf1Qh8HAgyDwx
	1rdMeo2gu4wqClo1SZsPFb3SwrhzaHeoQH/Mr4vm2Vi6hzrNen7s9bFJASDnjBzCwveI
	YPoENnLxUWEy1vbWdZyGqjB7Y8QY09FTppLzhCcmbAV963PNBZlLuKIY8NmhWfqYEWa2
	UVwHgDJv4GNU+YZrlh0i54MPlCEiKqaRgWPuo9CJixcROflJWmpBl5GOMq83MGIQNEg4
	xGFQ==
X-Gm-Message-State: AKaTC00bVeAvzNWOqNk1kJPLaFfecp4RkfPtnC4MgguQYOHfEt/0dAowF9cWQf/3bfCLbzPtkgaB2M7kPvYXgQOJ
X-Received: by 10.107.165.149 with SMTP id o143mr41736270ioe.21.1480751579528; 
	Fri, 02 Dec 2016 23:52:59 -0800 (PST)
MIME-Version: 1.0
Received: by 10.79.27.150 with HTTP; Fri, 2 Dec 2016 23:52:59 -0800 (PST)
From: Grigore Lupescu <grigore@arista.com>
Date: Sat, 3 Dec 2016 07:52:59 +0000
Message-ID: <CAC=inJiS4N6pon7H95m9CXzCKGijznAREeAjCxUNpJ63fW6gLg@mail.gmail.com>
Subject: Re: Boot Linux through GRUB2 on AMD DB-FT3b-LC
To: grub-devel@gnu.org
Content-Type: multipart/alternative; boundary=001a1141d474e645770542bc57b3
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2607:f8b0:4001:c06::230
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
X-List-Received-Date: Sat, 03 Dec 2016 07:53:03 -0000

--001a1141d474e645770542bc57b3
Content-Type: text/plain; charset=UTF-8

Hello Andrei,

The "Keep VESA framebuffer" is a setting in Coreboot and without it the
*gfxterm* mode is not properly configured or unusable. As a consequence
*vga_text* mode is set which causes the restart issue and boot problems
with Linux.

Also as a consequence of the below error, by setting "set debug=all" GRUB2
would output a lot of text and become unusable (with the below code) - as
opposed to other modules where by setting "set pager=1" would make it quite
usable.

Regarding the restart issue I traced the cause to the function
call screen_read_char() from ./grub-core/term/i386/pc/vga_text.c. This gets
called when (grub_curr_pos.y == ROWS - 1) -- my bad on forgetting the -1.

static void
inc_y (void)
{
  grub_curr_pos.x = 0;
  if (grub_curr_pos.y < ROWS - 1)
    grub_curr_pos.y++;
  else
    {
#if 0
      int x, y;
      for (y = 0; y < ROWS - 1; y++)
        for (x = 0; x < COLS; x++)
*          screen_write_char (x, y, screen_read_char (x, y + 1)); //
restart happens on this call*
      for (x = 0; x < COLS; x++)
        screen_write_char (x, ROWS - 1, ' ' | (cur_color << 8));
#else
     int x, y;
      for (y = 0; y < ROWS; y++)
        for (x = 0; x < COLS; x++)
          screen_write_char (x, y, ' ');
        grub_curr_pos.y = 0;
#endif
    }
}

Regards,
Grigore

--001a1141d474e645770542bc57b3
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">Hello Andrei,<div><br></div><div>The &quot;Keep VESA frame=
buffer&quot; is a setting in Coreboot and without it the <b>gfxterm</b>=C2=
=A0mode is not properly configured or unusable. As a consequence <b>vga_tex=
t</b> mode is set which causes the restart issue and boot problems with Lin=
ux.=C2=A0</div><div><br></div><div>Also as a consequence of the below error=
, by setting &quot;set debug=3Dall&quot; GRUB2 would output a lot of text a=
nd become unusable (with the below code) - as opposed to other modules wher=
e by setting &quot;set pager=3D1&quot; would make it quite usable.</div><di=
v><br></div><div>Regarding the restart issue I traced the cause to the func=
tion call=C2=A0screen_read_char() from=C2=A0./grub-core/term/i386/pc/vga_te=
xt.c. This gets called when (grub_curr_pos.y =3D=3D ROWS - 1) -- my bad on =
forgetting the -1.</div><div><br></div><div><div>static void</div><div>inc_=
y (void)</div><div>{</div><div>=C2=A0 grub_curr_pos.x =3D 0;</div><div>=C2=
=A0 if (grub_curr_pos.y &lt; ROWS - 1)</div><div>=C2=A0 =C2=A0 grub_curr_po=
s.y++;</div><div>=C2=A0 else</div><div>=C2=A0 =C2=A0 {</div><div>#if 0</div=
><div>=C2=A0 =C2=A0 =C2=A0 int x, y;</div><div>=C2=A0 =C2=A0 =C2=A0 for (y =
=3D 0; y &lt; ROWS - 1; y++)</div><div>=C2=A0 =C2=A0 =C2=A0 =C2=A0 for (x =
=3D 0; x &lt; COLS; x++)</div><div><b>=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 sc=
reen_write_char (x, y, screen_read_char (x, y + 1)); // restart happens on =
this call</b></div><div>=C2=A0 =C2=A0 =C2=A0 for (x =3D 0; x &lt; COLS; x++=
)</div><div>=C2=A0 =C2=A0 =C2=A0 =C2=A0 screen_write_char (x, ROWS - 1, &#3=
9; &#39; | (cur_color &lt;&lt; 8));</div><div>#else</div><div>=C2=A0 =C2=A0=
 =C2=A0int x, y;</div><div>=C2=A0 =C2=A0 =C2=A0 for (y =3D 0; y &lt; ROWS; =
y++)</div><div>=C2=A0 =C2=A0 =C2=A0 =C2=A0 for (x =3D 0; x &lt; COLS; x++)<=
/div><div>=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 screen_write_char (x, y, &#39;=
 &#39;);</div><div>=C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_curr_pos.y =3D 0;</div>=
<div>#endif</div><div>=C2=A0 =C2=A0 }</div><div>}</div></div><div><br></div=
><div>Regards,</div><div>Grigore</div><div><br></div></div>

--001a1141d474e645770542bc57b3--

