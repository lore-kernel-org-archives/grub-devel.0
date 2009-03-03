Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LeWed-0004cm-Gl
	for mharc-grub-devel@gnu.org; Tue, 03 Mar 2009 10:35:35 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LeWeb-0004cB-9L
	for grub-devel@gnu.org; Tue, 03 Mar 2009 10:35:33 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LeWeZ-0004bx-TL
	for grub-devel@gnu.org; Tue, 03 Mar 2009 10:35:32 -0500
Received: from [199.232.76.173] (port=40608 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LeWeZ-0004bu-Ly
	for grub-devel@gnu.org; Tue, 03 Mar 2009 10:35:31 -0500
Received: from mail-gx0-f160.google.com ([209.85.217.160]:48187)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <aleaxander@gmail.com>) id 1LeWeZ-0000vX-8V
	for grub-devel@gnu.org; Tue, 03 Mar 2009 10:35:31 -0500
Received: by gxk4 with SMTP id 4so5498661gxk.18
	for <grub-devel@gnu.org>; Tue, 03 Mar 2009 07:35:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:date:message-id:subject
	:from:to:content-type;
	bh=6A/g9HSqZ3W/534jfN3STWvhiGCdeNElF+etkWmi0tk=;
	b=FpF2IhrqfO+DwMqodHKmfPGvarUNYhhFpZjT4oQKSsVicQKT/qfq60vF5OiiDSPQOh
	dAkid1gDY5xKG4ZA6pkD4zRiTTYj/oQMYs0OV4JV+gk10MKijE3Rhd0Zx1KQN1nej+Ls
	Y1UZuMGs4Uh2TsEl0DaU7Xdy4Vc5EdjcSlK/c=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:date:message-id:subject:from:to:content-type;
	b=ejY+uVPJ2OT/NpaibML7ao8aZ5tnlVtylrNp2OgHisIY/6fRg/Iy9clnx82uD0i9Ve
	QBJb84Hg/S2fehB8p/nobOBCHkufDSKbWaWTAWf4uNKOzksg3E7MHTa2romD9ZMvKgnJ
	hKF+xIRHcxuuwizYvxTAmORLd2ciaI4oGX4tM=
MIME-Version: 1.0
Received: by 10.151.38.12 with SMTP id q12mr12664879ybj.113.1236094529730; 
	Tue, 03 Mar 2009 07:35:29 -0800 (PST)
Date: Tue, 3 Mar 2009 23:35:29 +0800
Message-ID: <b741c2440903030735r10d3a923xc3db9ffc8a8e1705@mail.gmail.com>
From: liu Aleaxander <aleaxander@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=0015175110325a7a2b046438af61
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: the question about grub_fs_probe.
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
X-List-Received-Date: Tue, 03 Mar 2009 15:35:34 -0000

--0015175110325a7a2b046438af61
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit

Hi, all.

in the function grub_fs_probe, there something i can't understand.
the environment i'm on is :
a bootable image create by grub-mkrescue, boot with bochs. so in the grub's
view, there are two devieces, fd0 and memdisk.
fd0 with no filesystemm, memdisk with a tarfs filesystem.
i have set the fs debug on.

here is the key code;

for (p = grub_fs_list; p; p = p->next)
    {
      grub_dprintf ("fs", "Detecting %s...\n", p->name);
      (p->dir) (device, "/", dummy_func);
      if (grub_errno == GRUB_ERR_NONE)
        return p;

      grub_error_push ();
      grub_dprintf ("fs", "%s detection failed.\n", p->name);
      grub_error_pop ();

      if (grub_errno != GRUB_ERR_BAD_FS)
        return 0;

      grub_errno = GRUB_ERR_NONE;
    }

      /* Let's load modules automatically.  */
      if (grub_fs_autoload_hook && count == 0)
    {
      count++;

      while (grub_fs_autoload_hook ())
        {
          p = grub_fs_list;

          (p->dir) (device, "/", dummy_func);
          if (grub_errno == GRUB_ERR_NONE)
        {
          count--;
          return p;
        }

          if (grub_errno != GRUB_ERR_BAD_FS)
        {
          count--;
          return 0;
        }

          grub_errno = GRUB_ERR_NONE;
        }

      count--;
    }

in my environment,  when i using command ls (fd0), it will put something i
can't understand.
cause, in the first time, there is only one fs in the grub_fs_list list, and
can't dir the fd0, so,  it will do the while loop for autoloading the fs
mode one by one, but the place where i can't understand happens here:
say, it will autoload the affs first, then p=grub_fs_list, and try
p->dir(device, "/",dummy_func), but why it will goto the above sentence in
the for loop, that's to say, why it puts the debug message : Detecting
affs...     and something like this.

there are no callback or directly call, why it exectue the back instruction?

Thanks!

--0015175110325a7a2b046438af61
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

Hi, all.<br><br>in the function grub_fs_probe, there something i can&#39;t =
understand. <br>the environment i&#39;m on is :<br>a bootable image create =
by grub-mkrescue, boot with bochs. so in the grub&#39;s view, there are two=
 devieces, fd0 and memdisk.<br>
fd0 with no filesystemm, memdisk with a tarfs filesystem.<br>i have set the=
 fs debug on.<br><br>here is the key code;<br><br>for (p =3D grub_fs_list; =
p; p =3D p-&gt;next)<br>=A0=A0=A0 {<br>=A0=A0=A0 =A0 grub_dprintf (&quot;fs=
&quot;, &quot;Detecting %s...\n&quot;, p-&gt;name);<br>
=A0=A0=A0 =A0 (p-&gt;dir) (device, &quot;/&quot;, dummy_func);<br>=A0=A0=A0=
 =A0 if (grub_errno =3D=3D GRUB_ERR_NONE)<br>=A0=A0=A0 =A0=A0=A0 return p;<=
br><br>=A0=A0=A0 =A0 grub_error_push ();<br>=A0=A0=A0 =A0 grub_dprintf (&qu=
ot;fs&quot;, &quot;%s detection failed.\n&quot;, p-&gt;name);<br>
=A0=A0=A0 =A0 grub_error_pop ();<br><br>=A0=A0=A0 =A0 if (grub_errno !=3D G=
RUB_ERR_BAD_FS)<br>=A0=A0=A0 =A0=A0=A0 return 0;<br><br>=A0=A0=A0 =A0 grub_=
errno =3D GRUB_ERR_NONE;<br>=A0=A0=A0 }<br><br>=A0=A0=A0=A0=A0 /* Let&#39;s=
 load modules automatically.=A0 */<br>=A0=A0=A0=A0=A0 if (grub_fs_autoload_=
hook &amp;&amp; count =3D=3D 0)<br>
=A0=A0=A0 {<br>=A0=A0=A0 =A0 count++;<br>=A0=A0=A0 =A0 <br>=A0=A0=A0 =A0 wh=
ile (grub_fs_autoload_hook ())<br>=A0=A0=A0 =A0=A0=A0 {<br>=A0=A0=A0 =A0=A0=
=A0=A0=A0 p =3D grub_fs_list;<br>=A0=A0=A0 =A0=A0=A0=A0=A0 <br>=A0=A0=A0 =
=A0=A0=A0=A0=A0 (p-&gt;dir) (device, &quot;/&quot;, dummy_func);<br>=A0=A0=
=A0 =A0=A0=A0=A0=A0 if (grub_errno =3D=3D GRUB_ERR_NONE)<br>
=A0=A0=A0 =A0=A0=A0 {<br>=A0=A0=A0 =A0=A0=A0 =A0 count--;<br>=A0=A0=A0 =A0=
=A0=A0 =A0 return p;<br>=A0=A0=A0 =A0=A0=A0 }<br>=A0=A0=A0 =A0=A0=A0=A0=A0 =
<br>=A0=A0=A0 =A0=A0=A0=A0=A0 if (grub_errno !=3D GRUB_ERR_BAD_FS)<br>=A0=
=A0=A0 =A0=A0=A0 {<br>=A0=A0=A0 =A0=A0=A0 =A0 count--;<br>=A0=A0=A0 =A0=A0=
=A0 =A0 return 0;<br>=A0=A0=A0 =A0=A0=A0 }<br>=A0=A0=A0 =A0=A0=A0=A0=A0 <br=
>=A0=A0=A0 =A0=A0=A0=A0=A0 grub_errno =3D GRUB_ERR_NONE;<br>
=A0=A0=A0 =A0=A0=A0 }<br><br>=A0=A0=A0 =A0 count--;<br>=A0=A0=A0 }<br><br>i=
n my environment,=A0 when i using command ls (fd0), it will put something i=
 can&#39;t understand.<br>cause, in the first time, there is only one fs in=
 the grub_fs_list list, and can&#39;t dir the fd0, so,=A0 it will do the wh=
ile loop for autoloading the fs mode one by one, but the place where i can&=
#39;t understand happens here:<br>
say, it will autoload the affs first, then p=3Dgrub_fs_list, and try p-&gt;=
dir(device, &quot;/&quot;,dummy_func), but why it will goto the above sente=
nce in the for loop, that&#39;s to say, why it puts the debug message : Det=
ecting affs...=A0=A0=A0=A0 and something like this.<br>
<br>there are no callback or directly call, why it exectue the back instruc=
tion?<br><br>Thanks!<br><br>

--0015175110325a7a2b046438af61--


