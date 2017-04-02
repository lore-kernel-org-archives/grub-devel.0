Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1cujsv-000451-Ri
	for mharc-grub-devel@gnu.org; Sun, 02 Apr 2017 14:05:53 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:51584)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <gailu96@gmail.com>) id 1cujss-00044n-JH
	for grub-devel@gnu.org; Sun, 02 Apr 2017 14:05:52 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <gailu96@gmail.com>) id 1cujsq-00080k-Jq
	for grub-devel@gnu.org; Sun, 02 Apr 2017 14:05:50 -0400
Received: from mail-vk0-x233.google.com ([2607:f8b0:400c:c05::233]:36802)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <gailu96@gmail.com>) id 1cujsq-0007xu-DN
	for grub-devel@gnu.org; Sun, 02 Apr 2017 14:05:48 -0400
Received: by mail-vk0-x233.google.com with SMTP id s68so117738950vke.3
	for <grub-devel@gnu.org>; Sun, 02 Apr 2017 11:05:46 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to
	:cc; bh=+jvNqa49bTxArfyIdQCQNi5LDaPXVSCG6/MTFbzfG/U=;
	b=KIRLJ3gLZ4lqvSC9mQ8pZw8NZ3PuTvEHO7wbezbRBFi6wmwbKekaD+JHgBfp6fBYuO
	WEeU4r5JN7VtiKrlMPZv3tt7WF4o00ZM4q1G5SRWZ7F9f+al7pqcbFePMIN0/V1xbSB9
	wI/cMH9/7xqMcWULM/RDE3710K5KRmotEvJqNOh2ZISvB4FWQctmUnjFAzHr6w5PWQAx
	PFJDyr7NdxXbke3Nb18Se5z89GELBmUC/hn4g+1frVov/m/4mGb1Ka/wt19jEu2yW7Kl
	dzJfL4JU/XiNbO94phMnoOsyGsuwfwkhQpJ9IDAI2WEPzhOjAXuOgookR5b4X8qTcYKZ
	7dAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:in-reply-to:references:from:date
	:message-id:subject:to:cc;
	bh=+jvNqa49bTxArfyIdQCQNi5LDaPXVSCG6/MTFbzfG/U=;
	b=BylVeiCE4b+0tArqUTdM7WCCxnILQ/3QKYnyH/7xAzY5SMm+stPwCvePy8UqP/gDhd
	p/jMm04ZBb+6dh1HMC3pfS0KpXuIxWmg44MJOOpO53/dIiI2LPcff93kdxgbYG0AaJ4y
	9cxVLsXrJuchv7n9X2Y/DMltKsMBxE3gUzL63OsvAzvZ6ZChGonyImLpKKJ2tS0DXp3U
	dP5yMNmA7Y9cf+pKyxKltSyna2JF4c8mCLR+ERpegeV/V3O4uGLslWikMEZSO9yoJTe0
	jA7E6enDZboDhcfEaUss8Ec/9R16WjpljIq+UieKHzc0XKMJyLnD9hQk8DJmdtXETNRT
	GRCA==
X-Gm-Message-State: AFeK/H3KV10eht3mSYdMjD+Tnzh42aJaGyH8amjpIedJl53Q8XnbZ3o1fmJQO+rLj969Hompc+XaRZrRArZR1g==
X-Received: by 10.31.183.19 with SMTP id h19mr5074005vkf.110.1491156346125;
	Sun, 02 Apr 2017 11:05:46 -0700 (PDT)
MIME-Version: 1.0
Received: by 10.159.54.233 with HTTP; Sun, 2 Apr 2017 11:05:45 -0700 (PDT)
In-Reply-To: <CAOifn+3FyCx=ALCnyUeAy8BiwbiBonUjj_MDR849NQbyY-1MeQ@mail.gmail.com>
References: <CAOifn+3gTwnp_u5Z_5DLcEX=XwWo6c_tC8GgzzvQvnYEqHsSBg@mail.gmail.com>
	<CAOifn+281=_+w9cvyU2ztEp=ix_o44aCG7RPuNuKsnAoVFNv+g@mail.gmail.com>
	<CAA91j0UNn=3qjj92yNemx+kg6qCBAbCzc-EJLCQYsP5z4UZnWQ@mail.gmail.com>
	<CAEYzJUH6UMEUv-_BzeBih+fs32qeX2qT4ktZ074uEHBXz87+YQ@mail.gmail.com>
	<CAOifn+0M519+xF-pcM_dBtEWydHTwdQNgkz2u1O3AvaoG2O+CA@mail.gmail.com>
	<fd49791b-dc92-fa6b-88d8-9e6e2428a69d@gmail.com>
	<CAOifn+3Q=fdB1hEk2tceL26rDZm-d3eD-9Ddd9wZeszuTDo51g@mail.gmail.com>
	<CAOifn+2tYtaX4ZE2xDagSOPHXsd+J5miGAPC1SB6bn5SDtGTaQ@mail.gmail.com>
	<CAEYzJUFhKtPqVUL=CYf=zxro-YKgWPgULoaTDHqg2siq+YBNGA@mail.gmail.com>
	<CAOifn+3=-xcd1wDPoxkEPfHOTHne=_a7UA8R1qjvJRpgNGZgLg@mail.gmail.com>
	<CAEYzJUHqEynNPatwXm79zHw13VcrwsHNxq6dYZOEhBijD1tTSw@mail.gmail.com>
	<CAOifn+3FyCx=ALCnyUeAy8BiwbiBonUjj_MDR849NQbyY-1MeQ@mail.gmail.com>
From: Gailu Singh <gailu96@gmail.com>
Date: Sun, 2 Apr 2017 23:35:45 +0530
Message-ID: <CAOifn+3y3E-ZE9_nWCtPMdX3KJNyyb5cmWY5egJaOApzpSQRAQ@mail.gmail.com>
Subject: Re: USB3.0 XHCI support on GRUB2
To: =?UTF-8?Q?Bj=C3=B8rn_Forsman?= <bjorn.forsman@gmail.com>
Cc: Andrei Borzenkov <arvidjaar@gmail.com>,
	The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=001a1143a44a50c489054c32e48a
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2607:f8b0:400c:c05::233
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
X-List-Received-Date: Sun, 02 Apr 2017 18:05:52 -0000

--001a1143a44a50c489054c32e48a
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Hi Bj=C3=B8rn,

This is to confirm you that xhci worked fine on my board with pen drive
though still my usb keyboard is not working but that is not so critical and
will look in to that later. It was the problem at my end while including
the module in my elf image.

Thanks for your great effort on this.

Need some input on naming convention though. when I run ls command I find
that usb pen drive pluged in to same port is sometime listed as usb1, on
next reboot usb7, sometime usb5 and so on. Is there a way to fix that usb
plugged in to same port is always listed as same on every power recycle.

in grub menu if I specify (usb1) next time menu does not work automatically
and I need to edit it on nearly every power cycle, occasionally it is
listed with same name as in last power cycle.

Thank you once again for taking initiative on this feature.

On Mon, Mar 6, 2017 at 3:28 PM, Gailu Singh <gailu96@gmail.com> wrote:

> Though I get shell but I am unable to use it as keyboard is not working
> and serial console also does not work because board has only memory mappe=
d
> UART not supported in grub
>
> There seems to be two controller with vendor and device id as follows
> 8086:5aa8
> 8086:5aaa
>
> This is based on lspci output on Linux
>
> root@localhost:~# lspci -nn
> 00:00.0 Host bridge [0600]: Intel Corporation Device [8086:5af0] (rev 0b)
> 00:00.1 Signal processing controller [1180]: Intel Corporation Device
> [8086:5a8c] (rev 0b)
> 00:02.0 VGA compatible controller [0300]: Intel Corporation Device
> [8086:5a84] (rev 0b)
> 00:0e.0 Audio device [0403]: Intel Corporation Device [8086:5a98] (rev 0b=
)
> 00:0f.0 Communication controller [0780]: Intel Corporation Device
> [8086:5a9a] (rev 0b)
> 00:11.0 Unclassified device [0050]: Intel Corporation Device [8086:5aa2]
> (rev 0b)
> 00:12.0 SATA controller [0106]: Intel Corporation Device [8086:5ae3] (rev
> 0b)
> 00:13.0 PCI bridge [0604]: Intel Corporation Device [8086:5ad8] (rev fb)
> 00:13.2 PCI bridge [0604]: Intel Corporation Device [8086:5ada] (rev fb)
> 00:13.3 PCI bridge [0604]: Intel Corporation Device [8086:5adb] (rev fb)
> 00:14.0 PCI bridge [0604]: Intel Corporation Device [8086:5ad6] (rev fb)
> 00:14.1 PCI bridge [0604]: Intel Corporation Device [8086:5ad7] (rev fb)
> 00:15.0 USB controller [0c03]: Intel Corporation Device [8086:5aa8] (rev
> 0b)
> 00:15.1 USB controller [0c03]: Intel Corporation Device [8086:5aaa] (rev
> 0b)
> 00:16.0 Signal processing controller [1180]: Intel Corporation Device
> [8086:5aac] (rev 0b)
> 00:16.1 Signal processing controller [1180]: Intel Corporation Device
> [8086:5aae] (rev 0b)
> 00:16.2 Signal processing controller [1180]: Intel Corporation Device
> [8086:5ab0] (rev 0b)
> 00:16.3 Signal processing controller [1180]: Intel Corporation Device
> [8086:5ab2] (rev 0b)
> 00:17.0 Signal processing controller [1180]: Intel Corporation Device
> [8086:5ab4] (rev 0b)
> 00:17.1 Signal processing controller [1180]: Intel Corporation Device
> [8086:5ab6] (rev 0b)
> 00:17.2 Signal processing controller [1180]: Intel Corporation Device
> [8086:5ab8] (rev 0b)
> 00:17.3 Signal processing controller [1180]: Intel Corporation Device
> [8086:5aba] (rev 0b)
> 00:18.0 Signal processing controller [1180]: Intel Corporation Device
> [8086:5abc] (rev 0b)
> 00:18.1 Signal processing controller [1180]: Intel Corporation Device
> [8086:5abe] (rev 0b)
> 00:18.2 Signal processing controller [1180]: Intel Corporation Device
> [8086:5ac0] (rev 0b)
> 00:18.3 Signal processing controller [1180]: Intel Corporation Device
> [8086:5aee] (rev 0b)
> 00:19.0 Signal processing controller [1180]: Intel Corporation Device
> [8086:5ac2] (rev 0b)
> 00:19.1 Signal processing controller [1180]: Intel Corporation Device
> [8086:5ac4] (rev 0b)
> 00:19.2 Signal processing controller [1180]: Intel Corporation Device
> [8086:5ac6] (rev 0b)
> 00:1b.0 SD Host controller [0805]: Intel Corporation Device [8086:5aca]
> (rev 0b)
> 00:1c.0 SD Host controller [0805]: Intel Corporation Device [8086:5acc]
> (rev 0b)
> 00:1e.0 SD Host controller [0805]: Intel Corporation Device [8086:5ad0]
> (rev 0b)
> 00:1f.0 ISA bridge [0601]: Intel Corporation Device [8086:5ae8] (rev 0b)
> 00:1f.1 SMBus [0c05]: Intel Corporation Device [8086:5ad4] (rev 0b)
> 02:00.0 Ethernet controller [0200]: Intel Corporation I210 Gigabit Networ=
k
> Connection [8086:157b] (rev 03)
> root@localhost:~#
>
> On Mon, Mar 6, 2017 at 3:13 PM, Bj=C3=B8rn Forsman <bjorn.forsman@gmail.c=
om>
> wrote:
>
>> On 5 March 2017 at 18:22, Gailu Singh <gailu96@gmail.com> wrote:
>> > git clone https://github.com/bjornfor/grub/
>> > git checkout add-coreboot-xhci-driver-2nd-attempt-v2
>> > ./autogen.sh
>> > ./configure --with-platform=3Dcoreboot
>> > make
>> > ------------------
>> >
>> > BTW I changed the include directive in C files just to compile it and
>> would
>> > like to update that I included xhci module in grub.elf but there is no
>> sign
>> > of life on USB keyboard that is connected to USB3.0 on Intel Oxbohill
>> CRB
>> > (Apollolake SOC).
>>
>> Just for reference, what is the PCI product and device ID of that
>> controller? If you get to the grub shell, type "xhci" to view it.
>>
>> Best regards,
>> Bj=C3=B8rn Forsman
>>
>
>

--001a1143a44a50c489054c32e48a
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">Hi=C2=A0<span style=3D"font-size:12.8px">Bj=C3=B8rn,</span=
><div><span style=3D"font-size:12.8px"><br></span></div><div><span style=3D=
"font-size:12.8px">This is to confirm you that xhci worked fine on my board=
 with pen drive though still my usb keyboard is not working but that is not=
 so critical and will look in to that later. It was the problem at my end w=
hile including the module in my elf image.=C2=A0</span></div><div><span sty=
le=3D"font-size:12.8px"><br></span></div><div><span style=3D"font-size:12.8=
px">Thanks for your great effort on this.</span></div><div><span style=3D"f=
ont-size:12.8px"><br></span></div><div>Need some input on naming convention=
 though. when I run ls command I find that usb pen drive pluged in to same =
port is sometime listed as usb1, on next reboot usb7, sometime usb5 and so =
on. Is there a way to fix that usb plugged in to same port is always listed=
 as same on every power recycle.</div><div><br></div><div>in grub menu if I=
 specify (usb1) next time menu does not work automatically and I need to ed=
it it on nearly every power cycle, occasionally it is listed with same name=
 as in last power cycle.</div><div><br></div><div>Thank you once again for =
taking initiative on this feature.=C2=A0<br></div></div><div class=3D"gmail=
_extra"><br><div class=3D"gmail_quote">On Mon, Mar 6, 2017 at 3:28 PM, Gail=
u Singh <span dir=3D"ltr">&lt;<a href=3D"mailto:gailu96@gmail.com" target=
=3D"_blank">gailu96@gmail.com</a>&gt;</span> wrote:<br><blockquote class=3D=
"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding=
-left:1ex"><div dir=3D"ltr"><div>Though I get shell but I am unable to use =
it as keyboard is not working and serial console also does not work because=
 board has only memory mapped UART not supported in grub</div><div><br></di=
v><div>There seems to be two controller with vendor and device id as follow=
s</div><div><span style=3D"font-size:12.8px">8086:5aa8</span><br></div><div=
><span style=3D"font-size:12.8px">8086:5aaa</span><span style=3D"font-size:=
12.8px"><br></span></div><div><span style=3D"font-size:12.8px"><br></span><=
/div><div><span style=3D"font-size:12.8px">This is based on lspci output on=
 Linux</span></div><div><br></div><div><div style=3D"font-size:12.8px">root=
@localhost:~# lspci -nn</div><div style=3D"font-size:12.8px">00:00.0 Host b=
ridge [0600]: Intel Corporation Device [8086:5af0] (rev 0b)</div><div style=
=3D"font-size:12.8px">00:00.1 Signal processing controller [1180]: Intel Co=
rporation Device [8086:5a8c] (rev 0b)</div><div style=3D"font-size:12.8px">=
00:02.0 VGA compatible controller [0300]: Intel Corporation Device [8086:5a=
84] (rev 0b)</div><div style=3D"font-size:12.8px">00:0e.0 Audio device [040=
3]: Intel Corporation Device [8086:5a98] (rev 0b)</div><div style=3D"font-s=
ize:12.8px">00:0f.0 Communication controller [0780]: Intel Corporation Devi=
ce [8086:5a9a] (rev 0b)</div><div style=3D"font-size:12.8px">00:11.0 Unclas=
sified device [0050]: Intel Corporation Device [8086:5aa2] (rev 0b)</div><d=
iv style=3D"font-size:12.8px">00:12.0 SATA controller [0106]: Intel Corpora=
tion Device [8086:5ae3] (rev 0b)</div><div style=3D"font-size:12.8px">00:13=
.0 PCI bridge [0604]: Intel Corporation Device [8086:5ad8] (rev fb)</div><d=
iv style=3D"font-size:12.8px">00:13.2 PCI bridge [0604]: Intel Corporation =
Device [8086:5ada] (rev fb)</div><div style=3D"font-size:12.8px">00:13.3 PC=
I bridge [0604]: Intel Corporation Device [8086:5adb] (rev fb)</div><div st=
yle=3D"font-size:12.8px">00:14.0 PCI bridge [0604]: Intel Corporation Devic=
e [8086:5ad6] (rev fb)</div><div style=3D"font-size:12.8px">00:14.1 PCI bri=
dge [0604]: Intel Corporation Device [8086:5ad7] (rev fb)</div><div style=
=3D"font-size:12.8px">00:15.0 USB controller [0c03]: Intel Corporation Devi=
ce [8086:5aa8] (rev 0b)</div><div style=3D"font-size:12.8px">00:15.1 USB co=
ntroller [0c03]: Intel Corporation Device [8086:5aaa] (rev 0b)</div><div st=
yle=3D"font-size:12.8px">00:16.0 Signal processing controller [1180]: Intel=
 Corporation Device [8086:5aac] (rev 0b)</div><div style=3D"font-size:12.8p=
x">00:16.1 Signal processing controller [1180]: Intel Corporation Device [8=
086:5aae] (rev 0b)</div><div style=3D"font-size:12.8px">00:16.2 Signal proc=
essing controller [1180]: Intel Corporation Device [8086:5ab0] (rev 0b)</di=
v><div style=3D"font-size:12.8px">00:16.3 Signal processing controller [118=
0]: Intel Corporation Device [8086:5ab2] (rev 0b)</div><div style=3D"font-s=
ize:12.8px">00:17.0 Signal processing controller [1180]: Intel Corporation =
Device [8086:5ab4] (rev 0b)</div><div style=3D"font-size:12.8px">00:17.1 Si=
gnal processing controller [1180]: Intel Corporation Device [8086:5ab6] (re=
v 0b)</div><div style=3D"font-size:12.8px">00:17.2 Signal processing contro=
ller [1180]: Intel Corporation Device [8086:5ab8] (rev 0b)</div><div style=
=3D"font-size:12.8px">00:17.3 Signal processing controller [1180]: Intel Co=
rporation Device [8086:5aba] (rev 0b)</div><div style=3D"font-size:12.8px">=
00:18.0 Signal processing controller [1180]: Intel Corporation Device [8086=
:5abc] (rev 0b)</div><div style=3D"font-size:12.8px">00:18.1 Signal process=
ing controller [1180]: Intel Corporation Device [8086:5abe] (rev 0b)</div><=
div style=3D"font-size:12.8px">00:18.2 Signal processing controller [1180]:=
 Intel Corporation Device [8086:5ac0] (rev 0b)</div><div style=3D"font-size=
:12.8px">00:18.3 Signal processing controller [1180]: Intel Corporation Dev=
ice [8086:5aee] (rev 0b)</div><div style=3D"font-size:12.8px">00:19.0 Signa=
l processing controller [1180]: Intel Corporation Device [8086:5ac2] (rev 0=
b)</div><div style=3D"font-size:12.8px">00:19.1 Signal processing controlle=
r [1180]: Intel Corporation Device [8086:5ac4] (rev 0b)</div><div style=3D"=
font-size:12.8px">00:19.2 Signal processing controller [1180]: Intel Corpor=
ation Device [8086:5ac6] (rev 0b)</div><div style=3D"font-size:12.8px">00:1=
b.0 SD Host controller [0805]: Intel Corporation Device [8086:5aca] (rev 0b=
)</div><div style=3D"font-size:12.8px">00:1c.0 SD Host controller [0805]: I=
ntel Corporation Device [8086:5acc] (rev 0b)</div><div style=3D"font-size:1=
2.8px">00:1e.0 SD Host controller [0805]: Intel Corporation Device [8086:5a=
d0] (rev 0b)</div><div style=3D"font-size:12.8px">00:1f.0 ISA bridge [0601]=
: Intel Corporation Device [8086:5ae8] (rev 0b)</div><div style=3D"font-siz=
e:12.8px">00:1f.1 SMBus [0c05]: Intel Corporation Device [8086:5ad4] (rev 0=
b)</div><div style=3D"font-size:12.8px">02:00.0 Ethernet controller [0200]:=
 Intel Corporation I210 Gigabit Network Connection [8086:157b] (rev 03)</di=
v><div style=3D"font-size:12.8px">root@localhost:~#</div></div></div><div c=
lass=3D"HOEnZb"><div class=3D"h5"><div class=3D"gmail_extra"><br><div class=
=3D"gmail_quote">On Mon, Mar 6, 2017 at 3:13 PM, Bj=C3=B8rn Forsman <span d=
ir=3D"ltr">&lt;<a href=3D"mailto:bjorn.forsman@gmail.com" target=3D"_blank"=
>bjorn.forsman@gmail.com</a>&gt;</span> wrote:<br><blockquote class=3D"gmai=
l_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left=
:1ex"><span>On 5 March 2017 at 18:22, Gailu Singh &lt;<a href=3D"mailto:gai=
lu96@gmail.com" target=3D"_blank">gailu96@gmail.com</a>&gt; wrote:<br>
&gt; git clone <a href=3D"https://github.com/bjornfor/grub/" rel=3D"norefer=
rer" target=3D"_blank">https://github.com/bjornfor/gr<wbr>ub/</a><br>
&gt; git checkout add-coreboot-xhci-driver-2nd-a<wbr>ttempt-v2<br>
&gt; ./autogen.sh<br>
&gt; ./configure --with-platform=3Dcoreboot<br>
&gt; make<br>
&gt; ------------------<br>
&gt;<br>
&gt; BTW I changed the include directive in C files just to compile it and =
would<br>
&gt; like to update that I included xhci module in grub.elf but there is no=
 sign<br>
&gt; of life on USB keyboard that is connected to USB3.0 on Intel Oxbohill =
CRB<br>
&gt; (Apollolake SOC).<br>
<br>
</span>Just for reference, what is the PCI product and device ID of that<br=
>
controller? If you get to the grub shell, type &quot;xhci&quot; to view it.=
<br>
<br>
Best regards,<br>
Bj=C3=B8rn Forsman<br>
</blockquote></div><br></div>
</div></div></blockquote></div><br></div>

--001a1143a44a50c489054c32e48a--

