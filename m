Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1X8cRD-0004f3-9C
	for mharc-grub-devel@gnu.org; Sat, 19 Jul 2014 17:45:03 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:49728)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <noel.hunt@gmail.com>) id 1X8cRA-0004en-WF
	for grub-devel@gnu.org; Sat, 19 Jul 2014 17:45:02 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <noel.hunt@gmail.com>) id 1X8cR9-00061J-0N
	for grub-devel@gnu.org; Sat, 19 Jul 2014 17:45:00 -0400
Received: from mail-wg0-x22a.google.com ([2a00:1450:400c:c00::22a]:39802)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <noel.hunt@gmail.com>) id 1X8cR8-00061F-Ly
	for grub-devel@gnu.org; Sat, 19 Jul 2014 17:44:58 -0400
Received: by mail-wg0-f42.google.com with SMTP id l18so4842242wgh.25
	for <grub-devel@gnu.org>; Sat, 19 Jul 2014 14:44:57 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:date:message-id:subject:from:to:content-type;
	bh=v8TgGp5eovxv7AhMXqMBuZCCKuGFNgbU/oAAVDt4vYY=;
	b=A1fn/9dM17L52eZiwslsre4x5X3mbsBa3bWnz8VdSxxy2St0lX4daQXv1j4XidE+Zw
	eHYWfufZl13cs6jrUeaJXTg7bj1/TcdrA4TskWmVaDbMo+Wv28vt6V3tqDrhaulwf0Yj
	nP2gvplOwNCmrDgPSri1RFugbVC2AHbj5w0Oblb24LxEmZEfGjlxBjmkj8gZpylO2wZI
	2/kumJV4/Ic3WYG8Qka52WE64X7M8wYR+QW5MK7uS61oBerz6WUd+ynumrEEO0Wu9QOy
	LUGnhYorRWPNFmBdfge+xR14bBYZIQNBWEjUci6ICQc/dJJECyLexHz1Au0uardPTuoh
	2R0Q==
MIME-Version: 1.0
X-Received: by 10.180.104.132 with SMTP id ge4mr18543660wib.0.1405806297145;
	Sat, 19 Jul 2014 14:44:57 -0700 (PDT)
Received: by 10.180.207.42 with HTTP; Sat, 19 Jul 2014 14:44:57 -0700 (PDT)
Date: Sun, 20 Jul 2014 07:44:57 +1000
Message-ID: <CAGfO01xqQ0wVYp91Pz9kZFe4VC44YKOzkGCEzgOVQivBGphJAA@mail.gmail.com>
Subject: Booting FreeBSD 10 from grub on Solaris 11.1 (grub 1.99)
From: Noel Hunt <noel.hunt@gmail.com>
To: grub-devel@gnu.org
Content-Type: multipart/alternative; boundary=f46d043bdc32f6e85804fe92c8b8
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c00::22a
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
X-List-Received-Date: Sat, 19 Jul 2014 21:45:02 -0000

--f46d043bdc32f6e85804fe92c8b8
Content-Type: text/plain; charset=UTF-8

I have a FreeBSD 10.0/Solaris 11.1 dual-boot machine. Solaris was
installed after FreeBSD and since it uses grub by default I am using
that to boot. Currently I am just invoking /boot/loader from grub.cfg
in Solaris to boot FreeBSD, but I would like to boot directly. This
just doesn't work.

I have installed grub2 on FreeBSD via ports, and run `grub-mkconfig'
to get some entries for grub.cfg which I have simply applied to the
Solaris installation (via the custom.cfg script).

But, this entry just doesn't work. I have tried running each command
by hand at the grub CLI with debugging but after all the debug output
is printed (not revealing anything abnormal) the screen goes black
and the machine reverts to the normal power-on screen, and the
boot selection process starts all over again.

This is the entry:

menuentry 'FreeBSD, with kFreeBSD kernel' {
        insmod part_gpt
        insmod ufs2
        search --no-floppy --fs-uuid --set=root 53a87fa1e9b6256d
        echo 'Loading kernel of FreeBSD kernel ...'
        kfreebsd  /boot/kernel/kernel
        kfreebsd_loadenv   /boot/device.hints
        kfreebsd_module_elf     /boot/kernel/ufs.ko
        set kFreeBSD.vfs.root.mountfrom=ufs:ufsid/53a87fa1e9b6256d
        set kFreeBSD.vfs.root.mountfrom.options=rw
}

If I could see what actually happens at the grub `boot' I might be
able to fix this, but it doesn't look like there are any other debug
mechanisms for grub apart from `set debug=all'.

I tried to add different flags to the kernel invocation, -v and -d but
nothing happened. The screen goes black and reverts to a normal
grub boot menu.

Are there any mechanisms inside grub to get more debugging
information?

Noel Hunt

--f46d043bdc32f6e85804fe92c8b8
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">I have a FreeBSD 10.0/Solaris 11.1 dual-boot machine. Sola=
ris was<div>installed after FreeBSD and since it uses <span class=3D"">grub=
</span> by default I am using</div><div>that to boot. Currently I am just i=
nvoking /boot/loader from <span class=3D"">grub</span>.cfg</div>

<div>in Solaris to boot FreeBSD, but I would like to boot directly. This<br=
>just doesn&#39;t work.</div><div><br></div><div>I have installed grub2 on =
FreeBSD via ports, and run `<span class=3D"">grub</span>-mkconfig&#39;</div=
>
<div>to get some entries for <span class=3D"">grub</span>.cfg which I have =
simply applied to the</div>
<div>Solaris installation (via the custom.cfg script).</div><div><br></div>=
<div>But, this entry just doesn&#39;t work. I have tried running each comma=
nd</div><div>by hand at the <span class=3D"">grub</span> CLI with debugging=
 but after all the debug output<br>
</div>
<div>is printed (not revealing anything abnormal) the screen goes black<br>=
and the machine reverts to the normal power-on screen, and the<br>boot sele=
ction process starts all over again.</div><div><br></div><div>This is the e=
ntry:</div>
<div>
<br></div><div><div>menuentry &#39;FreeBSD, with kFreeBSD kernel&#39; {</di=
v><div>=C2=A0 =C2=A0 =C2=A0 =C2=A0 insmod part_gpt</div><div>=C2=A0 =C2=A0 =
=C2=A0 =C2=A0 insmod ufs2</div><div>=C2=A0 =C2=A0 =C2=A0 =C2=A0 search --no=
-floppy --fs-uuid --set=3Droot 53a87fa1e9b6256d</div><div>

=C2=A0 =C2=A0 =C2=A0 =C2=A0 echo &#39;Loading kernel of FreeBSD kernel ...&=
#39;</div><div>=C2=A0 =C2=A0 =C2=A0 =C2=A0 kfreebsd =C2=A0/boot/kernel/kern=
el</div><div>=C2=A0 =C2=A0 =C2=A0 =C2=A0 kfreebsd_loadenv =C2=A0 /boot/devi=
ce.hints</div><div>=C2=A0 =C2=A0 =C2=A0 =C2=A0 kfreebsd_module_elf =C2=A0 =
=C2=A0 /boot/kernel/ufs.ko</div>

<div>=C2=A0 =C2=A0 =C2=A0 =C2=A0 set kFreeBSD.vfs.root.mountfrom=3Dufs:ufsi=
d/53a87fa1e9b6256d</div><div>=C2=A0 =C2=A0 =C2=A0 =C2=A0 set kFreeBSD.vfs.r=
oot.mountfrom.options=3Drw</div><div>}</div></div><div><br></div><div>If I =
could see what actually happens at the <span class=3D"">grub</span> `boot&#=
39; I might be</div>
<div>able to fix this, but it doesn&#39;t look like there are any other deb=
ug</div><div>mechanisms for <span class=3D"">grub</span> apart from `set de=
bug=3Dall&#39;.</div>
<div><br></div><div>I tried to add different flags to the kernel invocation=
, -v and -d but</div><div>nothing happened. The screen goes black and rever=
ts to a normal</div><div><span class=3D"">grub</span> boot menu.</div><div>
<br></div><div>Are there any mechanisms inside grub to get more debugging<b=
r>information?<br><br>Noel Hunt<br></div></div>

--f46d043bdc32f6e85804fe92c8b8--

