Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1hXxkU-0002zD-AX
	for mharc-grub-devel@gnu.org; Mon, 03 Jun 2019 20:56:22 -0400
Received: from eggs.gnu.org ([209.51.188.92]:57666)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <sonnie.hook@gmail.com>) id 1hXxkR-0002ya-O5
	for grub-devel@gnu.org; Mon, 03 Jun 2019 20:56:21 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <sonnie.hook@gmail.com>) id 1hXxkQ-0001CU-0I
	for grub-devel@gnu.org; Mon, 03 Jun 2019 20:56:19 -0400
Received: from mail-ed1-x530.google.com ([2a00:1450:4864:20::530]:32773)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <sonnie.hook@gmail.com>)
	id 1hXxkO-0001A8-RV
	for grub-devel@gnu.org; Mon, 03 Jun 2019 20:56:17 -0400
Received: by mail-ed1-x530.google.com with SMTP id y17so11375421edr.0
	for <grub-devel@gnu.org>; Mon, 03 Jun 2019 17:56:13 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to
	:cc; bh=oc63SZ2cCRZEI5CBNYqIhkGNc7hWwjeGmeOOJeDD/QU=;
	b=kE3TqXdf4QUOTslwOjMCN+hw7b5QH/LJwvNmXtA+NFTie878TQpti2R0Th9K/+GZCg
	RtHXe8AkEH6H3H19Sx8av9mO1mq/eClSGybViFrVCgLwxAI2vtRBUkSTtnjKAw1bwiuv
	K/XnKtXfm1dNyjqRS8YSauc0FZpebBt9IwukuthGG4igwwULmoUJ6VmW0e3Xuq+qS1VB
	axix7EHbjS2EYGoJV8UH3JRjehxBbmrKJsm0l+Fc9DRCoxHFKgzArVM/Z2uxDkY+SumD
	AO83Muj09VM7uLcWP0Cd42JYGdOymz1vhyscVdehvFCAMMSN5k8/XTrMz3x8aoCf8U5j
	ZR/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to:cc;
	bh=oc63SZ2cCRZEI5CBNYqIhkGNc7hWwjeGmeOOJeDD/QU=;
	b=MKWD/gscLHGBOD8QFFuMDOs2W750czqcnjPRlwXOEkqTGv8xzRt6mkTi3RKJFONOPc
	s7am9gafknYACd2zOQl6LPQ6zsbCYpPIn4Cf88t4gybIgMa+lpeaCbhUF+LC4fU9DSF4
	DyWoZtYfTttuxi2sogycL7e6Of9HuTrku/DjficnBlbX/5dj0GLXJSPiyoIDXLQlHjKS
	koJofutGmo4MjXMSL3Pp0r0l4Go9HUBujel80SJCNuGtZgTsUAwHby4rg1W3E8zMwpJJ
	l7lmzRkgr9PVNkVKCmNM0YBS/EcQbNu5e9qIyR5RjFx13+LOOuJ/h2XatP2OTFjARudl
	D/6g==
X-Gm-Message-State: APjAAAWtVxawhnsFRKGwlfLcu9YAEOKyZIexBuHSCKaTWGL71eves/yv
	ml1sgvNrk1an8A8vBqwz3n/bPxphliVDXcuUnA0=
X-Google-Smtp-Source: APXvYqypZujVQJR+dxsDsCYdvpGljlvNDQOjwwBtJ/RA+dH2/V4YM9XSGimFU4a8EavJAffGdD5KdeYSxUQ9YilSllY=
X-Received: by 2002:a50:cb45:: with SMTP id h5mr32374006edi.12.1559609772259; 
	Mon, 03 Jun 2019 17:56:12 -0700 (PDT)
MIME-Version: 1.0
References: <CAKKxTjT5v-KqyxMV6ew=gEGZ+LBJO85=emAQqCNPvBXZTK5J2g@mail.gmail.com>
	<AA4525C2-9E35-4ED5-BA29-52199CDA6F6E@oracle.com>
In-Reply-To: <AA4525C2-9E35-4ED5-BA29-52199CDA6F6E@oracle.com>
From: Sonnie Hook <sonnie.hook@gmail.com>
Date: Tue, 4 Jun 2019 08:56:01 +0800
Message-ID: <CAKKxTjRL4LAZf5DiqUuLi20Jua91cDSVKoDTNgq5B4b1+WV0ew@mail.gmail.com>
Subject: Re: GRUB failed to install on Fujitsu M10-4
To: Eric Snowberg <eric.snowberg@oracle.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary="00000000000076bcb4058a74f292"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2a00:1450:4864:20::530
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
X-List-Received-Date: Tue, 04 Jun 2019 00:56:21 -0000

--00000000000076bcb4058a74f292
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Model: LSI Logical Volume (scsi)
Disk /dev/sda: 599GB
Sector size (logical/physical): 512B/4096B
Partition Table: gpt
Disk Flags:

Number  Start   End     Size    File system     Name  Flags
 1      1049kB  10.5MB  9437kB                        bios_grub
 2      10.5MB  533GB   533GB   ext4
 3      533GB   599GB   66.4GB  linux-swap(v1)

Now I re-installed from cdrom. When installing GRUB on disk, I got this
message:
It seems that this computer is configured to boot via EFI, but maybe that
configuration will not work for booting from the hard drive. Some EFI
firmware implementations do not meet the EFI specification ... blabla

I chose "No" and finished the installation.

When booting from disk(the path from ` grub-ofpathname /dev/sda2`), I got
"Can't open boot device".

Eric Snowberg <eric.snowberg@oracle.com> =E4=BA=8E2019=E5=B9=B46=E6=9C=884=
=E6=97=A5=E5=91=A8=E4=BA=8C =E4=B8=8A=E5=8D=8812:36=E5=86=99=E9=81=93=EF=BC=
=9A

>
> > On Jun 3, 2019, at 7:37 AM, Sonnie Hook <sonnie.hook@gmail.com> wrote:
> >
> > When installing Debian SPARC 10.0(2019-05-24) on Fujitsu M10-4,
> everything seemed OK except that the GRUB installation reported an EFI
> warning. I forced to install GRUB on /dev/sda, finally the installation
> finished without any error...but failed to boot with "Can't open boot
> device".
> >
> > Then I re-installed the whole OS and before rebooting, I executed a
> shell and tried to find the real OBP boot path.
> > # chroot /target grub-ofpathname /dev/sda
> > grub-ofpathname: error: failed to get canonical path of `/sys/block/sda=
'.
> >
> > It seemed that there was something wrong with GRUB installation , so I
> manually executed:
> > # chroot /target grub-install  --force-extra-removable --force "/dev/sd=
a=E2=80=9D
>
> To debug this, I would recommend removing the =E2=80=94-force above.  Add=
ing this
> option causes all errors to be ignored.
>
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
> as can be seen above.
>
> What does your partition table look like? (parted /dev/sda print)
>
>

--00000000000076bcb4058a74f292
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">Model: LSI Logical Volume (scsi)<br>Disk /dev/sda: 599GB<b=
r>Sector size (logical/physical): 512B/4096B<br>Partition Table: gpt<br>Dis=
k Flags: <br><br>Number =C2=A0Start =C2=A0 End =C2=A0 =C2=A0 Size =C2=A0 =
=C2=A0File system =C2=A0 =C2=A0 Name =C2=A0Flags<br>=C2=A01 =C2=A0 =C2=A0 =
=C2=A01049kB =C2=A010.5MB =C2=A09437kB =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0bios_grub<br>=C2=A02 =C2=A0=
 =C2=A0 =C2=A010.5MB =C2=A0533GB =C2=A0 533GB =C2=A0 ext4<br>=C2=A03 =C2=A0=
 =C2=A0 =C2=A0533GB =C2=A0 599GB =C2=A0 66.4GB =C2=A0linux-swap(v1)<br><div=
><br></div><div>Now I re-installed from cdrom. When installing GRUB on disk=
, I got this message:</div><div>It seems that this computer is configured t=
o boot via EFI, but maybe=C2=A0that configuration will not work for booting=
 from the hard drive.=C2=A0Some EFI firmware implementations do not meet th=
e EFI specification ... blabla<br></div><div><br></div><div>I chose &quot;N=
o&quot; and finished the installation.=C2=A0</div><div><br></div><div>When =
booting from disk(the path from `<span style=3D"font-family:Calibri,sans-se=
rif;font-size:10.5pt">=C2=A0</span><span style=3D"font-family:Calibri,sans-=
serif;font-size:10.5pt">grub-ofpathname /dev/sda2</span>`), I got &quot;Can=
&#39;t open boot device&quot;.</div></div><br><div class=3D"gmail_quote"><d=
iv dir=3D"ltr" class=3D"gmail_attr">Eric Snowberg &lt;<a href=3D"mailto:eri=
c.snowberg@oracle.com">eric.snowberg@oracle.com</a>&gt; =E4=BA=8E2019=E5=B9=
=B46=E6=9C=884=E6=97=A5=E5=91=A8=E4=BA=8C =E4=B8=8A=E5=8D=8812:36=E5=86=99=
=E9=81=93=EF=BC=9A<br></div><blockquote class=3D"gmail_quote" style=3D"marg=
in:0px 0px 0px 0.8ex;border-left:1px solid rgb(204,204,204);padding-left:1e=
x"><br>
&gt; On Jun 3, 2019, at 7:37 AM, Sonnie Hook &lt;<a href=3D"mailto:sonnie.h=
ook@gmail.com" target=3D"_blank">sonnie.hook@gmail.com</a>&gt; wrote:<br>
&gt; <br>
&gt; When installing Debian SPARC 10.0(2019-05-24) on Fujitsu M10-4, everyt=
hing seemed OK except that the GRUB installation reported an EFI warning. I=
 forced to install GRUB on /dev/sda, finally the installation finished with=
out any error...but failed to boot with &quot;Can&#39;t open boot device&qu=
ot;.<br>
&gt; <br>
&gt; Then I re-installed the whole OS and before rebooting, I executed a sh=
ell and tried to find the real OBP boot path. <br>
&gt; # chroot /target grub-ofpathname /dev/sda<br>
&gt; grub-ofpathname: error: failed to get canonical path of `/sys/block/sd=
a&#39;.<br>
&gt; <br>
&gt; It seemed that there was something wrong with GRUB installation , so I=
 manually executed:<br>
&gt; # chroot /target grub-install=C2=A0 --force-extra-removable --force &q=
uot;/dev/sda=E2=80=9D<br>
<br>
To debug this, I would recommend removing the =E2=80=94-force above.=C2=A0 =
Adding this option causes all errors to be ignored.<br>
<br>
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
as can be seen above.<br>
<br>
What does your partition table look like? (parted /dev/sda print)<br>
<br>
</blockquote></div>

--00000000000076bcb4058a74f292--

