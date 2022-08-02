Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1oIypj-00035I-2B
	for mharc-grub-devel@gnu.org; Tue, 02 Aug 2022 16:49:43 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:35268)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <brutser@perso.be>) id 1oIypb-00034i-CO
 for grub-devel@gnu.org; Tue, 02 Aug 2022 16:49:35 -0400
Received: from msg-1.mailo.com ([213.182.54.11]:40414)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <brutser@perso.be>) id 1oIypX-0005q5-Ti
 for grub-devel@gnu.org; Tue, 02 Aug 2022 16:49:35 -0400
Received: by www.mailo.com with http webmail; Tue,  2 Aug 2022
 22:49:27 +0200 (CEST)
X-EA-Auth: 4FT19p7Nt1VDQ2YrGm9KAsYcT7IOlNPPI2EukhFCxX5dkp5Elt9RARQcXXDgpv2YGgxCQozLp9UdSgCl2+k/jhOhVC4+hnmF
From: brutser@perso.be
To: grub-devel@gnu.org
Cc: dkiper@net-space.pl,
 ps@pks.im
Date: Tue,  2 Aug 2022 22:49:27 +0200 (CEST)
Subject: Re: [PATCH v3 0/3] Cryptomount detached headers
X-Priority: 3
MIME-Version: 1.0
X-Mailer: COMS/EA22.05/r20220615
Message-ID: <ea-mime-62e98dd7-132f-224a6fcc@www.mailo.com>
In-Reply-To: <20220802135817.596d2d97@crass-HP-ZBook-15-G2>
Content-Type: multipart/alternative;
 boundary="----=_NextPart_001_62e98dd7_132f_4fc56562"
Received-SPF: pass client-ip=213.182.54.11; envelope-from=brutser@perso.be;
 helo=msg-1.mailo.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, HTML_MESSAGE=0.001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 02 Aug 2022 20:49:35 -0000

------=_NextPart_001_62e98dd7_132f_4fc56562
Content-Type: text/plain;
 charset="UTF-8"
Content-Transfer-Encoding: quoted-printable


Van: Glenn Washburn <development@efficientek.com>
Aan: brutser--- via Grub-devel <grub-devel@gnu.org>
Onderwerp: Re: [PATCH v3 0/3] Cryptomount detached headers
Datum: 02/08/2022 20:58:17 Europe/Paris
Cc: brutser@perso.be;
=C2=A0=C2=A0=C2=A0dkiper@net-space.pl;
=C2=A0=C2=A0=C2=A0ps@pks.im

Hi Bruster,

Are you able to add your responses inline like I have been doing in my
replies? And not top-post, which is posting at the top.

I will reply here, though my mail client is not really doing a great job t=
o get this inline response done, sorry for that.

Let me be clear on my testing environment, I was purely testing latest gru=
b as payload for coreboot, so even on qemu, I am using coreboot for BIOS wi=
th my compiled grub as one of the payloads.
I am testing on a basic Thinkpad laptop with x86_64 architecture.

"I'm not sure I understand why you're saying this.", I was basically just =
expressing that I was testing the functionality purely for my own setup, so=
 if you wanted me to test more general (for example without coreboot), then=
 you could say me.
Not that it shouldn't work with coreboot obviously, but if other testing c=
ould give more accurate results and debug logs for example, I am willing to=
 do that, that was all.

On Tue, 2 Aug 2022 02:26:58 +0200 (CEST)
brutser--- via Grub-devel <grub-devel@gnu.org> wrote:

>=20
>=20
> Glenn,
>=20
>=20
>=20
> But my testing is very limited, i only create grub payload for coreboot =
and then i create the encrypted sda2 from the debian expert installer etc.

I'm not sure I understand why you're saying this. Did I ask you to do
something that you think you can't do because your "testing is very
limited"? You've proven capable of modifying the source code to add
debug log messages and successfully reproducing the issue in QEMU. That
makes your testing ability not very limited in my opinion. What am I
missing that you're wanting to convey here?

Since you've reproduced the issue in QEMU and I'm assuming that you're
not running coreboot in QEMU, then I conclude that coreboot is not a
relevant factor here. What exactly was the QEMU commandline you used in
getting the output you previously created? Did you ever try to get the
serial output with the QEMU options I suggested previously?

>=20
> If you got suggestions with this setup, how i can do another way of test=
ing, let me know and I will do it.

Why do you need another way of testing? As I mentioned above you can
modify the source code of GRUB and run that modified GRUB in QEMU. I
don't think we need another way. Were you having problems adding the
debug message to cryptodisk_read_hook I suggested in my last response?
I'm starting to think there is an issue in the hook mechanism, but I'd
like your help in confirming that.

>=20
> Van: brutser--- via Grub-devel <grub-devel@gnu.org>
> Aan: grub-devel@gnu.org
> Onderwerp: Re: [PATCH v3 0/3] Cryptomount detached headers
> Datum: 02/08/2022 01:47:57 Europe/Paris
> Cc: brutser@perso.be;
> =C2=A0=C2=A0=C2=A0dkiper@net-space.pl;
> =C2=A0=C2=A0=C2=A0ps@pks.im
>=20
>=20
>=20
> Debian 11.4 for all the testing.

Thanks for this info, but that wasn't what I was asking for. I asked
for the architecture and endianness. For example, are you running on
x86_64 or i386 (64-bit vs 32-bit) x86 architecture? These are always
little endian. But you could be running on a MIPS architecture that can
be either big or little endian. I want this confirmed so I can get the
full picture. I'm doubting now that this is important, but you never
know.

From your response below, I believe that the host and the target are
the same machine, but are you building GRUB on that machine as well?
Are you running QEMU for testing on that machine as well?

I haven't tried to reproduce this issue locally yet due to time
constraints and it may be a while before I can get to it. But we're
getting close to the point where it may require me doing that.

Glenn

>=20
> as i said, i execute shell during installation, then simply enter the co=
mmands I wrote earlier:
>=20
>=20
>=20
> cryptsetup luksFormat --type luks2 -q -h sha512 -s 512 --pbkdf pbkdf2 --=
header /root/header.bin --luks2-metadata-size=3D16k --luks2-keyslots-size=
=3D512k /dev/sda2
>=20
> cryptsetup luksOpen --header /root/header.bin /dev/sda2 sda2crypt
>=20
> pvcreate /dev/mapper/sda2crypt
>=20
> vgcreate testvg /dev/mapper/sda2crypt
>=20
> lvcreate -L 2G -n root testvg
>=20
>=20
>=20
> - continue install debian 11.4
>=20
> - chroot into system
>=20
> - copy header
>=20
> - populate crypttab etc.
>=20
>=20
>=20
> this whole process works 100% fine with grub 2.04 and luks1 as i said be=
fore...
>=20
>=20
>=20
>=20
>=20
> Van: Glenn Washburn <development@efficientek.com>
> Aan: brutser--- via Grub-devel <grub-devel@gnu.org>
> Onderwerp: Re: [PATCH v3 0/3] Cryptomount detached headers
> Datum: 02/08/2022 01:24:47 Europe/Paris
> Cc: brutser@perso.be;
> =C2=A0=C2=A0=C2=A0dkiper@net-space.pl;
> =C2=A0=C2=A0=C2=A0ps@pks.im
>=20
> On Tue, 2 Aug 2022 00:21:09 +0200 (CEST)
> brutser--- via Grub-devel <grub-devel@gnu.org> wrote:
>=20
> > Glenn,
> >=20
> >=20
> >=20
> > Still resorted to screenshots for the debug (with the added dprintf):
> >=20
> >=20
> >=20
> > https://imgur.com/a/YkVMdBe
>=20
> Ok, that confirms that the luks2 module is loaded and that the scan is
> happening. Based on the output I think luks2_read_header must be
> failing. That means that either disk reads are failing, which doesn't
> seem like the case, the disk read hook is failing or the LUKS2 magic
> bytes are not what they should be.
>=20
> Have you verified that after creating the volume and header file that
> cryptsetup/dm can open the volume successfully?
>=20
> What architecture and endianness is the machine you're running
> cryptsetup on and what is it for the one GRUB is running on?
>=20
> To test the read hook, add 'grub_dprintf("luks2", "read hook
> successed");' just before the last return statement in the function
> cryptodisk_read_hook in grub-core/disk/cryptodisk.c.
>=20
> Glenn
>=20
> >=20
> >=20
> >=20
> > Van: Glenn Washburn <development@efficientek.com>
> > Aan: brutser--- via Grub-devel <grub-devel@gnu.org>
> > Onderwerp: Re: [PATCH v3 0/3] Cryptomount detached headers
> > Datum: 01/08/2022 22:50:27 Europe/Paris
> > Cc: brutser@perso.be;
> > =C2=A0=C2=A0=C2=A0dkiper@net-space.pl;
> > =C2=A0=C2=A0=C2=A0ps@pks.im
> >=20
> > On Sat, 30 Jul 2022 11:54:32 +0200 (CEST)
> > brutser--- via Grub-devel <grub-devel@gnu.org> wrote:
> >=20
> > > Glenn,
> > >=20
> > >=20
> > >=20
> > > As I had no idea how to get the debug logs from qemu, I made screens=
hots, find them attached. As this is probably something I am doing wrong, I=
 hope it shows from the logs.
> > >=20
> > > https://imgur.com/a/rAlfZ77
> >=20
> > Getting the output to go to serial depends on the target. For i386
> > using seabios, use "-fw_cfg name=3Detc/sercon-port,string=3D0 -serial
> > stdio".
> >=20
> > Unfortunately, I'm now seeing that there are no debug log messages
> > in the luks2 module that would be shown in this case. How about puttin=
g
> > the line 'grub_dprintf("entering luks_scan");' at the start of the
> > function luks2_scan in grub-core/disk/luks2.c and then recompiling and
> > getting the output?
> >=20
> > Glenn
> >=20
> >=20
> > >=20
> > > Van: Glenn Washburn <development@efficientek.com>
> > > Aan: brutser@perso.be
> > > Onderwerp: Re: [PATCH v3 0/3] Cryptomount detached headers
> > > Datum: 29/07/2022 21:27:48 Europe/Paris
> > > Cc: grub-devel@gnu.org;
> > > =C2=A0=C2=A0=C2=A0dkiper@net-space.pl;
> > > =C2=A0=C2=A0=C2=A0ps@pks.im
> > >=20
> > > On Fri, 29 Jul 2022 20:56:18 +0200 (CEST)
> > > brutser@perso.be wrote:
> > >=20
> > > >=20
> > > > testing detached header failed:
> > > >=20
> > > >=20
> > > >=20
> > > > 1. built grub payload with following modules: ahci usb_keyboard pa=
rt_msdos part_gpt at_keyboard cbfs cryptodisk luks2 lvm gcry_rijndael gcry_=
sha1 gcry_sha256 gcry_sha512
> > > >=20
> > > > 2. encrypt a partition: cryptsetup luksFormat --type luks2 -q -h s=
ha512 -s 512 --pbkdf pbkdf2 --header /path/to/header --luks2-metadata-size=
=3D16k --luks2-keyslots-size=3D512k /dev/sda1
> > > >=20
> > > > (where --luks2-metadata-size=3D16k --luks2-keyslots-size=3D512k is=
 optional, this is just to minimize header size, but I also tested without)=
.
> > > >=20
> > > > 3. from the grub cmd, i try to decrypt this partition using: crypt=
omount -H /path/to/header (ahci0,msdos1)
> > > >=20
> > > >=20
> > > >=20
> > > > 4. I also tried luks1 encryption with detached header.
> > > >=20
> > > >=20
> > > >=20
> > > > whatever I try, I always get the same error:
> > > >=20
> > > > "no cryptodisk module can handle this device"
> > > >=20
> > > >=20
> > > >=20
> > > > Is this feature not 100% implemented yet, I saw people already ver=
ifying the patches and would expect this to be working, so if yes, this see=
ms like a bug.
> > >=20
> > > This feature should be working in all cases, and if not there may be=
 a
> > > bug. I responded to your off-list email before seeing this one. I'll
> > > repeat what I said there and let's continue this discussion on the l=
ist.
> > >=20
> > > I see nothing obviously wrong with what you're doing, given the
> > > information above. To further debug this, would you be able to send =
a
> > > log of the serial output when the GRUB envvar debug is set to "all"
> > > while running the cryptomount command? If so, please send compressed=
 in
> > > a reply to this email on the list.
> > >=20
> > > If you can't because of hardware issues, would you be able to replic=
ate
> > > this in QEMU and grab the serial output from there? If you can boot =
the
> > > system via other means, you should be able to use the raw disks (the
> > > one with the LUKS volume and the other with the filesystem containin=
g
> > > the header file).
> > >=20
> > > Glenn
> > >=20
> > >=20
> > > _______________________________________________
> > > Grub-devel mailing list
> > > Grub-devel@gnu.org
> > > https://lists.gnu.org/mailman/listinfo/grub-devel
> > >=20
> >=20
> > _______________________________________________
> > Grub-devel mailing list
> > Grub-devel@gnu.org
> > https://lists.gnu.org/mailman/listinfo/grub-devel
> >=20
>=20
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>=20

_______________________________________________
Grub-devel mailing list
Grub-devel@gnu.org
https://lists.gnu.org/mailman/listinfo/grub-devel


------=_NextPart_001_62e98dd7_132f_4fc56562
Content-Type: text/html;
 charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<br><blockquote type=3D"cite" style=3D"margin:0 0 0 0.5em;border-left:1px #=
00f solid;padding-left:1em;">Van: Glenn Washburn &lt;development@efficiente=
k.com&gt;<br>
Aan: brutser--- via Grub-devel &lt;grub-devel@gnu.org&gt;<br>
Onderwerp: Re: [PATCH v3 0/3] Cryptomount detached headers<br>
Datum: 02/08/2022 20:58:17 Europe/Paris<br>
Cc: brutser@perso.be;<br>
=C2=A0=C2=A0=C2=A0dkiper@net-space.pl;<br>
=C2=A0=C2=A0=C2=A0ps@pks.im<br>
<br>
Hi Bruster,<br>
<br>
Are you able to add your responses inline like I have been doing in my<br>=

replies? And not top-post, which is posting at the top.<br><br>I will repl=
y here, though my mail client is not really doing a great job to get this i=
nline response done, sorry for that.<br><br>Let me be clear on my testing e=
nvironment, I was purely testing latest grub as payload for coreboot, so ev=
en on qemu, I am using coreboot for BIOS with my compiled grub as one of th=
e payloads.<br>I am testing on a basic Thinkpad laptop with x86_64 architec=
ture.<br><br>&quot;I'm not sure I understand why you're saying this.&quot;,=
 I was basically just expressing that I was testing the functionality purel=
y for my own setup, so if you wanted me to test more general (for example w=
ithout coreboot), then you could say me.<br>Not that it shouldn't work with=
 coreboot obviously, but if other testing could give more accurate results =
and debug logs for example, I am willing to do that, that was all.<br>
<br>
On Tue,  2 Aug 2022 02:26:58 +0200 (CEST)<br>
brutser--- via Grub-devel &lt;grub-devel@gnu.org&gt; wrote:<br>
<br>
&gt; <br>
&gt; <br>
&gt; Glenn,<br>
&gt; <br>
&gt; <br>
&gt; <br>
&gt; But my testing is very limited, i only create grub payload for corebo=
ot and then i create the encrypted sda2 from the debian expert installer et=
c.<br>
<br>
I'm not sure I understand why you're saying this. Did I ask you to do<br>
something that you think you can't do because your &quot;testing is very<b=
r>
limited&quot;? You've proven capable of modifying the source code to add<b=
r>
debug log messages and successfully reproducing the issue in QEMU. That<br=
>
makes your testing ability not very limited in my opinion. What am I<br>
missing that you're wanting to convey here?<br>
<br>
Since you've reproduced the issue in QEMU and I'm assuming that you're<br>=

not running coreboot in QEMU, then I conclude that coreboot is not a<br>
relevant factor here. What exactly was the QEMU commandline you used in<br=
>
getting the output you previously created? Did you ever try to get the<br>=

serial output with the QEMU options I suggested previously?<br>
<br>
&gt; <br>
&gt; If you got suggestions with this setup, how i can do another way of t=
esting, let me know and I will do it.<br>
<br>
Why do you need another way of testing? As I mentioned above you can<br>
modify the source code of GRUB and run that modified GRUB in QEMU. I<br>
don't think we need another way. Were you having problems adding the<br>
debug message to cryptodisk_read_hook I suggested in my last response?<br>=

I'm starting to think there is an issue in the hook mechanism, but I'd<br>=

like your help in confirming that.<br>
<br>
&gt; <br>
&gt; Van: brutser--- via Grub-devel &lt;grub-devel@gnu.org&gt;<br>
&gt; Aan: grub-devel@gnu.org<br>
&gt; Onderwerp: Re: [PATCH v3 0/3] Cryptomount detached headers<br>
&gt; Datum: 02/08/2022 01:47:57 Europe/Paris<br>
&gt; Cc: brutser@perso.be;<br>
&gt; =C2=A0=C2=A0=C2=A0dkiper@net-space.pl;<br>
&gt; =C2=A0=C2=A0=C2=A0ps@pks.im<br>
&gt; <br>
&gt; <br>
&gt; <br>
&gt; Debian 11.4 for all the testing.<br>
<br>
Thanks for this info, but that wasn't what I was asking for. I asked<br>
for the architecture and endianness. For example, are you running on<br>
x86_64 or i386 (64-bit vs 32-bit) x86 architecture? These are always<br>
little endian. But you could be running on a MIPS architecture that can<br=
>
be either big or little endian. I want this confirmed so I can get the<br>=

full picture. I'm doubting now that this is important, but you never<br>
know.<br>
<br>
From your response below, I believe that the host and the target are<br>
the same machine, but are you building GRUB on that machine as well?<br>
Are you running QEMU for testing on that machine as well?<br>
<br>
I haven't tried to reproduce this issue locally yet due to time<br>
constraints and it may be a while before I can get to it. But we're<br>
getting close to the point where it may require me doing that.<br>
<br>
Glenn<br>
<br>
&gt; <br>
&gt; as i said, i execute shell during installation, then simply enter the=
 commands I wrote earlier:<br>
&gt; <br>
&gt; <br>
&gt; <br>
&gt; cryptsetup luksFormat --type luks2 -q -h sha512 -s 512 --pbkdf pbkdf2=
 --header /root/header.bin --luks2-metadata-size=3D16k --luks2-keyslots-siz=
e=3D512k /dev/sda2<br>
&gt; <br>
&gt; cryptsetup luksOpen --header /root/header.bin /dev/sda2 sda2crypt<br>=

&gt; <br>
&gt; pvcreate /dev/mapper/sda2crypt<br>
&gt; <br>
&gt; vgcreate testvg /dev/mapper/sda2crypt<br>
&gt; <br>
&gt; lvcreate -L 2G -n root testvg<br>
&gt; <br>
&gt; <br>
&gt; <br>
&gt; - continue install debian 11.4<br>
&gt; <br>
&gt; - chroot into system<br>
&gt; <br>
&gt; - copy header<br>
&gt; <br>
&gt; - populate crypttab etc.<br>
&gt; <br>
&gt; <br>
&gt; <br>
&gt; this whole process works 100% fine with grub 2.04 and luks1 as i said=
 before...<br>
&gt; <br>
&gt; <br>
&gt; <br>
&gt; <br>
&gt; <br>
&gt; Van: Glenn Washburn &lt;development@efficientek.com&gt;<br>
&gt; Aan: brutser--- via Grub-devel &lt;grub-devel@gnu.org&gt;<br>
&gt; Onderwerp: Re: [PATCH v3 0/3] Cryptomount detached headers<br>
&gt; Datum: 02/08/2022 01:24:47 Europe/Paris<br>
&gt; Cc: brutser@perso.be;<br>
&gt; =C2=A0=C2=A0=C2=A0dkiper@net-space.pl;<br>
&gt; =C2=A0=C2=A0=C2=A0ps@pks.im<br>
&gt; <br>
&gt; On Tue, 2 Aug 2022 00:21:09 +0200 (CEST)<br>
&gt; brutser--- via Grub-devel &lt;grub-devel@gnu.org&gt; wrote:<br>
&gt; <br>
&gt; &gt; Glenn,<br>
&gt; &gt; <br>
&gt; &gt; <br>
&gt; &gt; <br>
&gt; &gt; Still resorted to screenshots for the debug (with the added dpri=
ntf):<br>
&gt; &gt; <br>
&gt; &gt; <br>
&gt; &gt; <br>
&gt; &gt; <a href=3D"https://imgur.com/a/YkVMdBe" rel=3D"noreferrer noopen=
er">https://imgur.com/a/YkVMdBe</a><br>
&gt; <br>
&gt; Ok, that confirms that the luks2 module is loaded and that the scan i=
s<br>
&gt; happening. Based on the output I think luks2_read_header must be<br>
&gt; failing. That means that either disk reads are failing, which doesn't=
<br>
&gt; seem like the case, the disk read hook is failing or the LUKS2 magic<=
br>
&gt; bytes are not what they should be.<br>
&gt; <br>
&gt; Have you verified that after creating the volume and header file that=
<br>
&gt; cryptsetup/dm can open the volume successfully?<br>
&gt; <br>
&gt; What architecture and endianness is the machine you're running<br>
&gt; cryptsetup on and what is it for the one GRUB is running on?<br>
&gt; <br>
&gt; To test the read hook, add 'grub_dprintf(&quot;luks2&quot;, &quot;rea=
d hook<br>
&gt; successed&quot;);' just before the last return statement in the funct=
ion<br>
&gt; cryptodisk_read_hook in grub-core/disk/cryptodisk.c.<br>
&gt; <br>
&gt; Glenn<br>
&gt; <br>
&gt; &gt; <br>
&gt; &gt; <br>
&gt; &gt; <br>
&gt; &gt; Van: Glenn Washburn &lt;development@efficientek.com&gt;<br>
&gt; &gt; Aan: brutser--- via Grub-devel &lt;grub-devel@gnu.org&gt;<br>
&gt; &gt; Onderwerp: Re: [PATCH v3 0/3] Cryptomount detached headers<br>
&gt; &gt; Datum: 01/08/2022 22:50:27 Europe/Paris<br>
&gt; &gt; Cc: brutser@perso.be;<br>
&gt; &gt; =C2=A0=C2=A0=C2=A0dkiper@net-space.pl;<br>
&gt; &gt; =C2=A0=C2=A0=C2=A0ps@pks.im<br>
&gt; &gt; <br>
&gt; &gt; On Sat, 30 Jul 2022 11:54:32 +0200 (CEST)<br>
&gt; &gt; brutser--- via Grub-devel &lt;grub-devel@gnu.org&gt; wrote:<br>
&gt; &gt; <br>
&gt; &gt; &gt; Glenn,<br>
&gt; &gt; &gt; <br>
&gt; &gt; &gt; <br>
&gt; &gt; &gt; <br>
&gt; &gt; &gt; As I had no idea how to get the debug logs from qemu, I mad=
e screenshots, find them attached. As this is probably something I am doing=
 wrong, I hope it shows from the logs.<br>
&gt; &gt; &gt; <br>
&gt; &gt; &gt; <a href=3D"https://imgur.com/a/rAlfZ77" rel=3D"noreferrer n=
oopener">https://imgur.com/a/rAlfZ77</a><br>
&gt; &gt; <br>
&gt; &gt; Getting the output to go to serial depends on the target. For i3=
86<br>
&gt; &gt; using seabios, use &quot;-fw_cfg name=3Detc/sercon-port,string=
=3D0 -serial<br>
&gt; &gt; stdio&quot;.<br>
&gt; &gt; <br>
&gt; &gt; Unfortunately, I'm now seeing that there are no debug log messag=
es<br>
&gt; &gt; in the luks2 module that would be shown in this case. How about =
putting<br>
&gt; &gt; the line 'grub_dprintf(&quot;entering luks_scan&quot;);' at the =
start of the<br>
&gt; &gt; function luks2_scan in grub-core/disk/luks2.c and then recompili=
ng and<br>
&gt; &gt; getting the output?<br>
&gt; &gt; <br>
&gt; &gt; Glenn<br>
&gt; &gt; <br>
&gt; &gt; <br>
&gt; &gt; &gt; <br>
&gt; &gt; &gt; Van: Glenn Washburn &lt;development@efficientek.com&gt;<br>=

&gt; &gt; &gt; Aan: brutser@perso.be<br>
&gt; &gt; &gt; Onderwerp: Re: [PATCH v3 0/3] Cryptomount detached headers<=
br>
&gt; &gt; &gt; Datum: 29/07/2022 21:27:48 Europe/Paris<br>
&gt; &gt; &gt; Cc: grub-devel@gnu.org;<br>
&gt; &gt; &gt; =C2=A0=C2=A0=C2=A0dkiper@net-space.pl;<br>
&gt; &gt; &gt; =C2=A0=C2=A0=C2=A0ps@pks.im<br>
&gt; &gt; &gt; <br>
&gt; &gt; &gt; On Fri, 29 Jul 2022 20:56:18 +0200 (CEST)<br>
&gt; &gt; &gt; brutser@perso.be wrote:<br>
&gt; &gt; &gt; <br>
&gt; &gt; &gt; &gt; <br>
&gt; &gt; &gt; &gt; testing detached header failed:<br>
&gt; &gt; &gt; &gt; <br>
&gt; &gt; &gt; &gt; <br>
&gt; &gt; &gt; &gt; <br>
&gt; &gt; &gt; &gt; 1. built grub payload with following modules: ahci usb=
_keyboard part_msdos part_gpt at_keyboard cbfs cryptodisk luks2 lvm gcry_ri=
jndael gcry_sha1 gcry_sha256 gcry_sha512<br>
&gt; &gt; &gt; &gt; <br>
&gt; &gt; &gt; &gt; 2. encrypt a partition: cryptsetup luksFormat --type l=
uks2 -q -h sha512 -s 512 --pbkdf pbkdf2 --header /path/to/header --luks2-me=
tadata-size=3D16k --luks2-keyslots-size=3D512k /dev/sda1<br>
&gt; &gt; &gt; &gt; <br>
&gt; &gt; &gt; &gt; (where --luks2-metadata-size=3D16k --luks2-keyslots-si=
ze=3D512k is optional, this is just to minimize header size, but I also tes=
ted without).<br>
&gt; &gt; &gt; &gt; <br>
&gt; &gt; &gt; &gt; 3. from the grub cmd, i try to decrypt this partition =
using: cryptomount -H /path/to/header (ahci0,msdos1)<br>
&gt; &gt; &gt; &gt; <br>
&gt; &gt; &gt; &gt; <br>
&gt; &gt; &gt; &gt; <br>
&gt; &gt; &gt; &gt; 4. I also tried luks1 encryption with detached header.=
<br>
&gt; &gt; &gt; &gt; <br>
&gt; &gt; &gt; &gt; <br>
&gt; &gt; &gt; &gt; <br>
&gt; &gt; &gt; &gt; whatever I try, I always get the same error:<br>
&gt; &gt; &gt; &gt; <br>
&gt; &gt; &gt; &gt; &quot;no cryptodisk module can handle this device&quot=
;<br>
&gt; &gt; &gt; &gt; <br>
&gt; &gt; &gt; &gt; <br>
&gt; &gt; &gt; &gt; <br>
&gt; &gt; &gt; &gt; Is this feature not 100% implemented yet, I saw people=
 already verifying the patches and would expect this to be working, so if y=
es, this seems like a bug.<br>
&gt; &gt; &gt; <br>
&gt; &gt; &gt; This feature should be working in all cases, and if not the=
re may be a<br>
&gt; &gt; &gt; bug. I responded to your off-list email before seeing this =
one. I'll<br>
&gt; &gt; &gt; repeat what I said there and let's continue this discussion=
 on the list.<br>
&gt; &gt; &gt; <br>
&gt; &gt; &gt; I see nothing obviously wrong with what you're doing, given=
 the<br>
&gt; &gt; &gt; information above. To further debug this, would you be able=
 to send a<br>
&gt; &gt; &gt; log of the serial output when the GRUB envvar debug is set =
to &quot;all&quot;<br>
&gt; &gt; &gt; while running the cryptomount command? If so, please send c=
ompressed in<br>
&gt; &gt; &gt; a reply to this email on the list.<br>
&gt; &gt; &gt; <br>
&gt; &gt; &gt; If you can't because of hardware issues, would you be able =
to replicate<br>
&gt; &gt; &gt; this in QEMU and grab the serial output from there? If you =
can boot the<br>
&gt; &gt; &gt; system via other means, you should be able to use the raw d=
isks (the<br>
&gt; &gt; &gt; one with the LUKS volume and the other with the filesystem =
containing<br>
&gt; &gt; &gt; the header file).<br>
&gt; &gt; &gt; <br>
&gt; &gt; &gt; Glenn<br>
&gt; &gt; &gt; <br>
&gt; &gt; &gt; <br>
&gt; &gt; &gt; _______________________________________________<br>
&gt; &gt; &gt; Grub-devel mailing list<br>
&gt; &gt; &gt; Grub-devel@gnu.org<br>
&gt; &gt; &gt; <a href=3D"https://lists.gnu.org/mailman/listinfo/grub-deve=
l" rel=3D"noreferrer noopener">https://lists.gnu.org/mailman/listinfo/grub-=
devel</a><br>
&gt; &gt; &gt; <br>
&gt; &gt; <br>
&gt; &gt; _______________________________________________<br>
&gt; &gt; Grub-devel mailing list<br>
&gt; &gt; Grub-devel@gnu.org<br>
&gt; &gt; <a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" re=
l=3D"noreferrer noopener">https://lists.gnu.org/mailman/listinfo/grub-devel=
</a><br>
&gt; &gt; <br>
&gt; <br>
&gt; _______________________________________________<br>
&gt; Grub-devel mailing list<br>
&gt; Grub-devel@gnu.org<br>
&gt; <a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"=
noreferrer noopener">https://lists.gnu.org/mailman/listinfo/grub-devel</a><=
br>
&gt; _______________________________________________<br>
&gt; Grub-devel mailing list<br>
&gt; Grub-devel@gnu.org<br>
&gt; <a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"=
noreferrer noopener">https://lists.gnu.org/mailman/listinfo/grub-devel</a><=
br>
&gt; <br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
Grub-devel@gnu.org<br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"noref=
errer noopener">https://lists.gnu.org/mailman/listinfo/grub-devel</a><br></=
blockquote>

------=_NextPart_001_62e98dd7_132f_4fc56562--



