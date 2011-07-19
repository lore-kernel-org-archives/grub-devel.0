Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1QjE9s-0002LR-8n
	for mharc-grub-devel@gnu.org; Tue, 19 Jul 2011 13:32:36 -0400
Received: from eggs.gnu.org ([140.186.70.92]:60282)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <jeromepoulin@gmail.com>) id 1QjE9o-0002KS-6D
	for grub-devel@gnu.org; Tue, 19 Jul 2011 13:32:33 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <jeromepoulin@gmail.com>) id 1QjE9m-00027M-W6
	for grub-devel@gnu.org; Tue, 19 Jul 2011 13:32:31 -0400
Received: from mail-iy0-f169.google.com ([209.85.210.169]:60309)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <jeromepoulin@gmail.com>) id 1QjE9m-00027G-OF
	for grub-devel@gnu.org; Tue, 19 Jul 2011 13:32:30 -0400
Received: by iyb14 with SMTP id 14so3468059iyb.0
	for <grub-devel@gnu.org>; Tue, 19 Jul 2011 10:32:29 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=references:from:in-reply-to:mime-version:date:message-id:subject:to
	:content-type; bh=2elq6wf3UDtzuDHcUbk1J9RcTs7A+1eZC/jEOiNDPqE=;
	b=JErE7mbr5u5hEKc9M/TeazO3l7bD69F9FcHP2lhhpYfTzQvZer66y4l9uQx8f9fTHD
	w2g/yUi96Enmw4lTYIPcSLQ7OAWy0cO9yoavPXcXy/NE3o4ebH0WlMIKa5NlcwbLN0Hn
	m9FmNnYlmJs5VZoyv7xmVfiA5SoCFPTJcMS/o=
Received: by 10.231.171.201 with SMTP id i9mr6408680ibz.89.1311096749637; Tue,
	19 Jul 2011 10:32:29 -0700 (PDT)
References: <20070608040212.GA2257@ws3.vdp.com>
	<22991850.525.1311095881463.JavaMail.mobile-sync@vbbfs23>
From: =?UTF-8?B?SsOpcsO0bWUgUG91bGlu?= <jeromepoulin@gmail.com>
In-Reply-To: <22991850.525.1311095881463.JavaMail.mobile-sync@vbbfs23>
Mime-Version: 1.0 (iPhone Mail 8J2)
Date: Tue, 19 Jul 2011 13:32:27 -0400
Message-ID: <-1320435355318330207@unknownmsgid>
Subject: Re: Alternative booting method for grub2
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=0050450141e50740c404a86f80b7
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 209.85.210.169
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
X-List-Received-Date: Tue, 19 Jul 2011 17:32:34 -0000

--0050450141e50740c404a86f80b7
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

-O i386-pc as a target would work.

Envoy=C3=A9 de mon appareil mobile.

J=C3=A9r=C3=B4me Poulin
Solutions G.A.

On 2011-07-19, at 07:48, "=EA=B9=80=EB=AF=BC=EC=A4=80" <goodwin7hongyang@gm=
ail.com> wrote:

If I command

grub-mkimage -d . -o core.img pc fat ntfs


The result is

Target format not specified (use the -O option).
Try `grub-mkimage --help' for more information

How can I create a kernel?

Thanks.

_______________________________________________
Grub-devel mailing list
Grub-devel@gnu.org
https://lists.gnu.org/mailman/listinfo/grub-devel

--0050450141e50740c404a86f80b7
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<html><body bgcolor=3D"#FFFFFF"><div>-O i386-pc as a target would work.=C2=
=A0<br><br><div>Envoy=C3=A9 de mon appareil mobile.</div><div><br></div><di=
v>J=C3=A9r=C3=B4me Poulin</div><div>Solutions G.A.</div></div><div><br>On 2=
011-07-19, at 07:48, &quot;=EA=B9=80=EB=AF=BC=EC=A4=80&quot; &lt;<a href=3D=
"mailto:goodwin7hongyang@gmail.com">goodwin7hongyang@gmail.com</a>&gt; wrot=
e:<br>
<br></div><div></div><blockquote type=3D"cite"><div>

    If I command <br>
    <span class=3D"Apple-style-span" style=3D"border-collapse: separate;
      color: rgb(0, 0, 0); font-family: UnDotum; font-style: normal;
      font-variant: normal; font-weight: normal; letter-spacing: normal;
      line-height: normal; orphans: 2; text-indent: 0px; text-transform:
      none; white-space: normal; widows: 2; word-spacing: 0px;
      font-size: medium;"><span class=3D"Apple-style-span" style=3D"font-fa=
mily: monospace;">
        <pre>grub-mkimage -d . -o core.img pc fat ntfs

</pre>
      </span></span>The result is <span class=3D"Apple-style-span" style=3D=
"border-collapse: separate; color: rgb(0, 0, 0);
      font-family: UnDotum; font-style: normal; font-variant: normal;
      font-weight: normal; letter-spacing: normal; line-height: normal;
      orphans: 2; text-indent: 0px; text-transform: none; white-space:
      normal; widows: 2; word-spacing: 0px; font-size: medium;"><span class=
=3D"Apple-style-span" style=3D"font-family:
        Verdana,Arial,Tahoma; font-size: 12px;"><br>
        <br>
        Target format not specified (use the -O option).<span class=3D"Appl=
e-converted-space">=C2=A0</span><br>
        Try `grub-mkimage --help&#39; for more information<br>
        <br>
        How can I create a kernel?<br>
        <br>
        Thanks.</span></span>
 =20

</div></blockquote><blockquote type=3D"cite"><div><span>___________________=
____________________________</span><br><span>Grub-devel mailing list</span>=
<br><span><a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a></spa=
n><br>
<span><a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel">https:/=
/lists.gnu.org/mailman/listinfo/grub-devel</a></span><br></div></blockquote=
></body></html>

--0050450141e50740c404a86f80b7--

