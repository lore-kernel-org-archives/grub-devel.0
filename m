Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1hXnnE-0005PX-5Q
	for mharc-grub-devel@gnu.org; Mon, 03 Jun 2019 10:18:32 -0400
Received: from eggs.gnu.org ([209.51.188.92]:57650)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <sonnie.hook@gmail.com>) id 1hXnnC-0005ND-8b
	for grub-devel@gnu.org; Mon, 03 Jun 2019 10:18:31 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <sonnie.hook@gmail.com>) id 1hXnnA-0002oK-S3
	for grub-devel@gnu.org; Mon, 03 Jun 2019 10:18:30 -0400
Received: from mail-ed1-x534.google.com ([2a00:1450:4864:20::534]:38267)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <sonnie.hook@gmail.com>)
	id 1hXnnA-0002mB-KU
	for grub-devel@gnu.org; Mon, 03 Jun 2019 10:18:28 -0400
Received: by mail-ed1-x534.google.com with SMTP id g13so27158610edu.5
	for <grub-devel@gnu.org>; Mon, 03 Jun 2019 07:18:28 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to
	:cc; bh=Eivc0iLiCMZ9y5w6AfKGyOPCIveXJQxiXcfiuF3XQIA=;
	b=cp7cyX6uCb1VO9/UXyNZowR5t3nf0W+/KvvMoTMg8MBGZsfvhDdUOPDpZXWIB+Wg9c
	354/jAQMoJq3Yc2iKB6YpdlxNkQhWnUrQSJMq4VuQ2AeF3KopCeZQASv0DgX5XrGTm9t
	steWJ4uqkkmoZM4sLS7U7oiwJ9hLKJAZygZfCYF3v32qo0oYlRcYLijrZedYj0NxCfr6
	kbS5UHAbZC8KSDUMuEKaF+wKqCT9jQJ2gHWFeEI4VXiIc7tJ1LmAGsooQ/GbBRUR1utS
	yBzLuciQK95tejNmKOYcaw+wdgS4w5QcftAYyZwjcoVYJaUnqsz0ix5cmEf3JSd/T5Aw
	c7/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to:cc;
	bh=Eivc0iLiCMZ9y5w6AfKGyOPCIveXJQxiXcfiuF3XQIA=;
	b=YnlWSR7d/xtsmGqwPJYIxaO8DvVwxFpH+iwDikvFcBmKYiJMLA4jCcVnkdIIhJOpPb
	79cOY4rR7AzwDO2TIAnqD0aQcW4gWyyp4c/wLBc2XJuTOSXLsDeIZgayzuk1nT/LwmyV
	Q19DSc5SXB5j8kgn37AoWvE0Q+APkadPM2i69Q1k2k/jsS2v6dXjQXUdoXsiW9RemE5D
	sFQNB9RWVWLfTxV4n5+jCzisUokAFJUxXk7qRbBKmqpJeQpNZ5g+8ALySeLmzes80NMj
	CmuDEN6PLMbZB+SDs5S9PxsWc+jGU3YO3NRGJjE9hSq/1qmm8FdK80TL20QgK1r0yfd8
	ooHg==
X-Gm-Message-State: APjAAAVoF1JYPfP50N5W6+bBQ8QeI6G7dQm2R3S+poVcsuzm3wKlzwY0
	vLQaSBWo2bo5yY/mgpfjTodXhk5wfVvbx0Cyj44CReJZI5c=
X-Google-Smtp-Source: APXvYqyEcMMwY61vapicn+VTc0YI8NGH6YcRKAwevTA6nsKcpYTVH2KG455YQpdOzBthkBFzypfCOMY1GP7zstOQ60k=
X-Received: by 2002:a17:906:3e92:: with SMTP id
	a18mr7120220ejj.170.1559571507185; 
	Mon, 03 Jun 2019 07:18:27 -0700 (PDT)
MIME-Version: 1.0
References: <CAKKxTjT5v-KqyxMV6ew=gEGZ+LBJO85=emAQqCNPvBXZTK5J2g@mail.gmail.com>
	<f2d16599-8462-bfdb-5bb4-bff8e854441d@physik.fu-berlin.de>
In-Reply-To: <f2d16599-8462-bfdb-5bb4-bff8e854441d@physik.fu-berlin.de>
From: Sonnie Hook <sonnie.hook@gmail.com>
Date: Mon, 3 Jun 2019 22:18:15 +0800
Message-ID: <CAKKxTjRPpBJJaA6t7SxyRgAkqsMK961vtzCTnjGrbL-4g8VECw@mail.gmail.com>
Subject: Re: GRUB failed to install on Fujitsu M10-4
To: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>
Cc: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary="000000000000b00c81058a6c09b1"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2a00:1450:4864:20::534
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
X-List-Received-Date: Mon, 03 Jun 2019 14:18:31 -0000

--000000000000b00c81058a6c09b1
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

You are right. In the past few mails, the messages I pasted were all from
rescue mode until I re-installed the whole OS tonight.
Besides, after bind-mount those directories, those "Unknown device" errors
disappeared. Manual installation of GRUB succeeded.
`grub-ofpathname /dev/sda` output: /pci@8000/pci@4/pci@0/pci@0/scsi@0
/disk@w0,0
And... still can't open boot device :(

John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de> =E4=BA=8E2019=E5=
=B9=B46=E6=9C=883=E6=97=A5=E5=91=A8=E4=B8=80
=E4=B8=8B=E5=8D=889:47=E5=86=99=E9=81=93=EF=BC=9A

> On 6/3/19 3:37 PM, Sonnie Hook wrote:
> > When installing Debian SPARC 10.0(2019-05-24) on Fujitsu M10-4,
> everything
> > seemed OK except that the GRUB installation reported an EFI warning.
>
> Wait, you didn't say that there was an "EFI warning" when you posted this
> to the debian-sparc mailing list. And there shouldn't be one as the machi=
ne
> uses OpenFirmware plus GPT for the partitions tables.
>
> I forced to install GRUB on /dev/sda, finally the installation finished
> without any error...but failed to boot with "Can't open boot device".
> >
> > Then I re-installed the whole OS and before rebooting, I executed a
> shell and tried to find the real OBP boot path.
> > # chroot /target grub-ofpathname /dev/sda
> > grub-ofpathname: error: failed to get canonical path of `/sys/block/sda=
'.
>
> You need to bind-mount /dev, /proc and /sys into the chroot before
> that command works:
>
> # mount -o bind /dev /target/dev
> # mount -o bind /proc /target/proc
> # mount -o bind /sys /target/sys
>
> > It seemed that there was something wrong with GRUB installation , so I
> manually executed:
> > # chroot /target grub-install  --force-extra-removable --force "/dev/sd=
a"
> > Installing for sparc64-ieee1275 platform.
> > /proc/devices: fopen failed: No such file or directory
> > Unknown device "/dev/sda2": No such device
> > Unknown device "/dev/sda1": No such device
> > Unknown device "/dev/sda1": No such device
> > Unknown device "/dev/sda2": No such device
> > Unknown device "/dev/sda1": No such device
> > Unknown device "/dev/sda2": No such device
> > Unknown device "/dev/sda3": No such device
> > Unknown device "/dev/sda2": No such device
> > /proc/devices: fopen failed: No such file or directory
> > Unknown device "/dev/sda2": No such device
> > /proc/devices: fopen failed: No such file or directory
> > Unknown device "/dev/sda2": No such device
> > /proc/devices: fopen failed: No such file or directory
> > Unknown device "/dev/sda2": No such device
> > Installation finished. No error reported.
>
> Those above error messages are also a result of the missing bind mounts.
>
> Adrian
>
> --
>  .''`.  John Paul Adrian Glaubitz
> : :' :  Debian Developer - glaubitz@debian.org
> `. `'   Freie Universitaet Berlin - glaubitz@physik.fu-berlin.de
>   `-    GPG: 62FF 8A75 84E0 2956 9546  0006 7426 3B37 F5B5 F913
>

--000000000000b00c81058a6c09b1
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div>You are right. In the past few mails, the messages I =
pasted were all from rescue mode until I re-installed the whole OS tonight.=
<br></div><div>Besides, after bind-mount those directories, those &quot;Unk=
nown device&quot; errors disappeared. Manual installation of GRUB succeeded=
.</div><div><span style=3D"color:rgb(80,0,80)">`grub-ofpathname /dev/sda`</=
span>=C2=A0output: /pci@8000/pci@4/pci@0/pci@0/scsi@0/disk@w0,0</div><div>A=
nd... still can&#39;t open boot device :(</div></div><br><div class=3D"gmai=
l_quote"><div dir=3D"ltr" class=3D"gmail_attr">John Paul Adrian Glaubitz &l=
t;<a href=3D"mailto:glaubitz@physik.fu-berlin.de">glaubitz@physik.fu-berlin=
.de</a>&gt; =E4=BA=8E2019=E5=B9=B46=E6=9C=883=E6=97=A5=E5=91=A8=E4=B8=80 =
=E4=B8=8B=E5=8D=889:47=E5=86=99=E9=81=93=EF=BC=9A<br></div><blockquote clas=
s=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-left:1px solid r=
gb(204,204,204);padding-left:1ex">On 6/3/19 3:37 PM, Sonnie Hook wrote:<br>
&gt; When installing Debian SPARC 10.0(2019-05-24) on=C2=A0Fujitsu M10-4, e=
verything<br>
&gt; seemed OK except that the GRUB installation reported an EFI warning.<b=
r>
<br>
Wait, you didn&#39;t say that there was an &quot;EFI warning&quot; when you=
 posted this<br>
to the debian-sparc mailing list. And there shouldn&#39;t be one as the mac=
hine<br>
uses OpenFirmware plus GPT for the partitions tables.<br>
<br>
I forced to install GRUB on /dev/sda, finally the installation finished wit=
hout any error...but failed to boot with &quot;Can&#39;t open boot device&q=
uot;.<br>
&gt; <br>
&gt; Then I re-installed the whole OS and before rebooting, I executed a sh=
ell and tried to find the real OBP boot path.=C2=A0<br>
&gt; # chroot /target grub-ofpathname /dev/sda<br>
&gt; grub-ofpathname: error: failed to get canonical path of `/sys/block/sd=
a&#39;.<br>
<br>
You need to bind-mount /dev, /proc and /sys into the chroot before<br>
that command works:<br>
<br>
# mount -o bind /dev /target/dev<br>
# mount -o bind /proc /target/proc<br>
# mount -o bind /sys /target/sys<br>
<br>
&gt; It seemed that there was something wrong with GRUB installation , so I=
 manually executed:<br>
&gt; # chroot /target grub-install =C2=A0--force-extra-removable --force &q=
uot;/dev/sda&quot;<br>
&gt; Installing for sparc64-ieee1275 platform.<br>
&gt; /proc/devices: fopen failed: No such file or directory<br>
&gt; Unknown device &quot;/dev/sda2&quot;: No such device<br>
&gt; Unknown device &quot;/dev/sda1&quot;: No such device<br>
&gt; Unknown device &quot;/dev/sda1&quot;: No such device<br>
&gt; Unknown device &quot;/dev/sda2&quot;: No such device<br>
&gt; Unknown device &quot;/dev/sda1&quot;: No such device<br>
&gt; Unknown device &quot;/dev/sda2&quot;: No such device<br>
&gt; Unknown device &quot;/dev/sda3&quot;: No such device<br>
&gt; Unknown device &quot;/dev/sda2&quot;: No such device<br>
&gt; /proc/devices: fopen failed: No such file or directory<br>
&gt; Unknown device &quot;/dev/sda2&quot;: No such device<br>
&gt; /proc/devices: fopen failed: No such file or directory<br>
&gt; Unknown device &quot;/dev/sda2&quot;: No such device<br>
&gt; /proc/devices: fopen failed: No such file or directory<br>
&gt; Unknown device &quot;/dev/sda2&quot;: No such device<br>
&gt; Installation finished. No error reported.<br>
<br>
Those above error messages are also a result of the missing bind mounts.<br=
>
<br>
Adrian<br>
<br>
-- <br>
=C2=A0.&#39;&#39;`.=C2=A0 John Paul Adrian Glaubitz<br>
: :&#39; :=C2=A0 Debian Developer - <a href=3D"mailto:glaubitz@debian.org" =
target=3D"_blank">glaubitz@debian.org</a><br>
`. `&#39;=C2=A0 =C2=A0Freie Universitaet Berlin - <a href=3D"mailto:glaubit=
z@physik.fu-berlin.de" target=3D"_blank">glaubitz@physik.fu-berlin.de</a><b=
r>
=C2=A0 `-=C2=A0 =C2=A0 GPG: 62FF 8A75 84E0 2956 9546=C2=A0 0006 7426 3B37 F=
5B5 F913<br>
</blockquote></div>

--000000000000b00c81058a6c09b1--

