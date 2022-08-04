Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1oJe9Y-0002LA-Ev
	for mharc-grub-devel@gnu.org; Thu, 04 Aug 2022 12:56:56 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:44342)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <brutser@perso.be>) id 1oJe9S-00027I-1c
 for grub-devel@gnu.org; Thu, 04 Aug 2022 12:56:50 -0400
Received: from msg-1.mailo.com ([213.182.54.11]:52234)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <brutser@perso.be>) id 1oJe9N-00053j-OP
 for grub-devel@gnu.org; Thu, 04 Aug 2022 12:56:49 -0400
Received: by www.mailo.com with http webmail; Thu,  4 Aug 2022
 18:56:40 +0200 (CEST)
X-EA-Auth: Yi8+ASlKO+25DHCiPTUHiuhWEbYxfa5E6QJDxqKSNdatXL9/bJJFwu8lxLU1yqkQ1SV8Mc/fHia4l+IOB2z6GVnXOoIxEXRD
From: brutser@perso.be
To: grub-devel@gnu.org
Cc: dkiper@net-space.pl,
 ps@pks.im
Date: Thu,  4 Aug 2022 18:56:40 +0200 (CEST)
Subject: Re: [PATCH v3 0/3] Cryptomount detached headers
X-Priority: 3
MIME-Version: 1.0
X-Mailer: COMS/EA22.05/r20220615
Message-ID: <ea-mime-62ebfa48-a55-7241e433@www.mailo.com>
Content-Type: multipart/alternative;
 boundary="----=_NextPart_001_62ebfa48_a55_2c0db4b5"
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
X-List-Received-Date: Thu, 04 Aug 2022 16:56:50 -0000

------=_NextPart_001_62ebfa48_a55_2c0db4b5
Content-Type: text/plain;
 charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

More testing done:

the problem most likely is triggered when encrypting partitions (see all m=
y other comments to get a better picture).

I tested encrypting a complete device /dev/sdb with detached header and th=
is worked fine, no issues, with logical volumes created.



So the problem now is consistent, coreboot, or no coreboot, when encryptin=
g a partition, in my tests /dev/sda2, with a detached header, you cannot de=
crypt successfully using cryptomount.



cryptomount -H (hd0,msdos1)/header.bin (hd0,msdos2)

will ALWAYS result in the error:=20



"no cryptodisk module can handle this device"



Strange is that it seems to be possible to ignore the partition and simply=
 try to 'decrypt the device', which should not be possible of course, but i=
t validates the passphrase (as seen below in comments), but

although it opens a crypto0 slot, this is not usable decrypted data.







Debug logs: https://imgur.com/a/onRBSMd



New comments below.

See comments below.


Van: Glenn Washburn <development@efficientek.com>
Aan: brutser--- via Grub-devel <grub-devel@gnu.org>
Onderwerp: Re: [PATCH v3 0/3] Cryptomount detached headers
Datum: 03/08/2022 21:54:14 Europe/Paris
Cc: brutser@perso.be;
=C2=A0=C2=A0=C2=A0dkiper@net-space.pl;
=C2=A0=C2=A0=C2=A0ps@pks.im

On Tue, 2 Aug 2022 22:49:27 +0200 (CEST)
brutser--- via Grub-devel <grub-devel@gnu.org> wrote:

>=20
> Van: Glenn Washburn <development@efficientek.com>
> Aan: brutser--- via Grub-devel <grub-devel@gnu.org>
> Onderwerp: Re: [PATCH v3 0/3] Cryptomount detached headers
> Datum: 02/08/2022 20:58:17 Europe/Paris
> Cc: brutser@perso.be;
> =C2=A0=C2=A0=C2=A0dkiper@net-space.pl;
> =C2=A0=C2=A0=C2=A0ps@pks.im
>=20
> Hi Bruster,
>=20
> Are you able to add your responses inline like I have been doing in my
> replies? And not top-post, which is posting at the top.
>=20
> I will reply here, though my mail client is not really doing a great job=
 to get this inline response done, sorry for that.

Ok, I figured that. However, you've not responded to much of my
comments that I wrote inline. Perhaps you only read the first part of
my response and do not realize that I wrote more response further down.
Please look at the full email until you see my name, which indicates
that I am finished responding. Please respond to all of my questions,
otherwise it makes it difficult to help you and if you don't take the
time to respond to me fully I am less inclined to help. I would like to
get this issue sorted out, but I need you to help me debug it right now.

Also, I have never built GRUB with coreboot, so I don't have a way to
precisely reproduce your setup anyway. And it currently does work for
me.

Glenn

>>> Comments:
I think I read all your comments and tried to reply as best as possible.

I tried the following test to eliminate the coreboot issue >>

Qemu installation:

1. Minimal Debian 11.4 installation on /dev/sda1
2. git clone latest grub, make & make install, grub-install
3. Reboot Debian iso >
=C2=A0=C2=A0=C2=A0 Expert install Debian 11.4
=C2=A0=C2=A0=C2=A0 Exit to Shell >
=C2=A0=C2=A0=C2=A0 cryptsetup luksFormat --type luks2 -q -h sha512 -s 512 =
--pbkdf pbkdf2 --header /root/header.bin --luks2-metadata-size=3D16k --luks=
2-keyslots-size=3D512k /dev/sda2
=C2=A0=C2=A0=C2=A0 cryptsetup luksOpen --header /root/header.bin /dev/sda2=
 sda2crypt
=C2=A0=C2=A0=C2=A0 pvcreate /dev/mapper/sda2crypt
=C2=A0=C2=A0=C2=A0 vgcreate testvg /dev/mapper/sda2crypt
=C2=A0=C2=A0=C2=A0 lvcreate -l 100%FREE -n root testvg
4. Complete minimal debian 11.4 installation on encrypted lvm
5. Save header to /dev/sda1
6. Copy header file to target initramfs, populate crypttab, some scripts t=
o finish the encryption

7. Finish installation and reboot.
8. Exit to Grub cmd >
=C2=A0=C2=A0=C2=A0 insmod luks2
=C2=A0=C2=A0=C2=A0 insmod lvm
=C2=A0=C2=A0=C2=A0 insmod cryptodisk
=C2=A0=C2=A0=C2=A0 cryptomount -H (hd0,msdos1)/header.bin (hd0,msdos2)

result: error: no cryptodisk module can handle this device.

>>> New comments:

Getting closer to a solution here, I was just playing around with it and s=
uddenly I was asked passphrase when entering this line:
cryptomount -H (hd0,msdos1)/header.bin (hd0)

or when I tried this in the coreboot setup, I changed to: cryptomount -H (=
ahci0,msdos1)/header.bin (ahci0)

wrong passphrase and I get the correct error and correct passphrase and I =
get Slot "0" opened and "ls /" is showing me: (crypto0)

though it can't handle the logical volume and a simple "ls (crypto0)/" wil=
l give error: unknown filesystem.

But why does it accept (hd0), while we clearly encrypted the 2nd partition=
 /dev/sda2 (hd0,msdos2) ?

Anyway, hope this helps.



>=20
> Let me be clear on my testing environment, I was purely testing latest g=
rub as payload for coreboot, so even on qemu, I am using coreboot for BIOS =
with my compiled grub as one of the payloads.
> I am testing on a basic Thinkpad laptop with x86_64 architecture.
>=20
> "I'm not sure I understand why you're saying this.", I was basically jus=
t expressing that I was testing the functionality purely for my own setup, =
so if you wanted me to test more general (for example without coreboot), th=
en you could say me.
> Not that it shouldn't work with coreboot obviously, but if other testing=
 could give more accurate results and debug logs for example, I am willing =
to do that, that was all.
>=20
> On Tue, 2 Aug 2022 02:26:58 +0200 (CEST)
> brutser--- via Grub-devel <grub-devel@gnu.org> wrote:
>=20
> >=20
> >=20
> > Glenn,
> >=20
> >=20
> >=20
> > But my testing is very limited, i only create grub payload for coreboo=
t and then i create the encrypted sda2 from the debian expert installer etc=
.
>=20
> I'm not sure I understand why you're saying this. Did I ask you to do
> something that you think you can't do because your "testing is very
> limited"? You've proven capable of modifying the source code to add
> debug log messages and successfully reproducing the issue in QEMU. That
> makes your testing ability not very limited in my opinion. What am I
> missing that you're wanting to convey here?
>=20
> Since you've reproduced the issue in QEMU and I'm assuming that you're
> not running coreboot in QEMU, then I conclude that coreboot is not a
> relevant factor here. What exactly was the QEMU commandline you used in
> getting the output you previously created? Did you ever try to get the
> serial output with the QEMU options I suggested previously?
>=20
> >=20
> > If you got suggestions with this setup, how i can do another way of te=
sting, let me know and I will do it.
>=20
> Why do you need another way of testing? As I mentioned above you can
> modify the source code of GRUB and run that modified GRUB in QEMU. I
> don't think we need another way. Were you having problems adding the
> debug message to cryptodisk_read_hook I suggested in my last response?
> I'm starting to think there is an issue in the hook mechanism, but I'd
> like your help in confirming that.
>=20
> >=20
> > Van: brutser--- via Grub-devel <grub-devel@gnu.org>
> > Aan: grub-devel@gnu.org
> > Onderwerp: Re: [PATCH v3 0/3] Cryptomount detached headers
> > Datum: 02/08/2022 01:47:57 Europe/Paris
> > Cc: brutser@perso.be;
> > =C2=A0=C2=A0=C2=A0dkiper@net-space.pl;
> > =C2=A0=C2=A0=C2=A0ps@pks.im
> >=20
> >=20
> >=20
> > Debian 11.4 for all the testing.
>=20
> Thanks for this info, but that wasn't what I was asking for. I asked
> for the architecture and endianness. For example, are you running on
> x86_64 or i386 (64-bit vs 32-bit) x86 architecture? These are always
> little endian. But you could be running on a MIPS architecture that can
> be either big or little endian. I want this confirmed so I can get the
> full picture. I'm doubting now that this is important, but you never
> know.
>=20
> From your response below, I believe that the host and the target are
> the same machine, but are you building GRUB on that machine as well?
> Are you running QEMU for testing on that machine as well?
>=20
> I haven't tried to reproduce this issue locally yet due to time
> constraints and it may be a while before I can get to it. But we're
> getting close to the point where it may require me doing that.
>=20
> Glenn
>=20
> >=20
> > as i said, i execute shell during installation, then simply enter the =
commands I wrote earlier:
> >=20
> >=20
> >=20
> > cryptsetup luksFormat --type luks2 -q -h sha512 -s 512 --pbkdf pbkdf2 =
--header /root/header.bin --luks2-metadata-size=3D16k --luks2-keyslots-size=
=3D512k /dev/sda2
> >=20
> > cryptsetup luksOpen --header /root/header.bin /dev/sda2 sda2crypt
> >=20
> > pvcreate /dev/mapper/sda2crypt
> >=20
> > vgcreate testvg /dev/mapper/sda2crypt
> >=20
> > lvcreate -L 2G -n root testvg
> >=20
> >=20
> >=20
> > - continue install debian 11.4
> >=20
> > - chroot into system
> >=20
> > - copy header
> >=20
> > - populate crypttab etc.
> >=20
> >=20
> >=20
> > this whole process works 100% fine with grub 2.04 and luks1 as i said =
before...
> >=20
> >=20
> >=20
> >=20
> >=20
> > Van: Glenn Washburn <development@efficientek.com>
> > Aan: brutser--- via Grub-devel <grub-devel@gnu.org>
> > Onderwerp: Re: [PATCH v3 0/3] Cryptomount detached headers
> > Datum: 02/08/2022 01:24:47 Europe/Paris
> > Cc: brutser@perso.be;
> > =C2=A0=C2=A0=C2=A0dkiper@net-space.pl;
> > =C2=A0=C2=A0=C2=A0ps@pks.im
> >=20
> > On Tue, 2 Aug 2022 00:21:09 +0200 (CEST)
> > brutser--- via Grub-devel <grub-devel@gnu.org> wrote:
> >=20
> > > Glenn,
> > >=20
> > >=20
> > >=20
> > > Still resorted to screenshots for the debug (with the added dprintf)=
:
> > >=20
> > >=20
> > >=20
> > > https://imgur.com/a/YkVMdBe
> >=20
> > Ok, that confirms that the luks2 module is loaded and that the scan is
> > happening. Based on the output I think luks2_read_header must be
> > failing. That means that either disk reads are failing, which doesn't
> > seem like the case, the disk read hook is failing or the LUKS2 magic
> > bytes are not what they should be.
> >=20
> > Have you verified that after creating the volume and header file that
> > cryptsetup/dm can open the volume successfully?
> >=20
> > What architecture and endianness is the machine you're running
> > cryptsetup on and what is it for the one GRUB is running on?
> >=20
> > To test the read hook, add 'grub_dprintf("luks2", "read hook
> > successed");' just before the last return statement in the function
> > cryptodisk_read_hook in grub-core/disk/cryptodisk.c.
> >=20
> > Glenn
> >=20
> > >=20
> > >=20
> > >=20
> > > Van: Glenn Washburn <development@efficientek.com>
> > > Aan: brutser--- via Grub-devel <grub-devel@gnu.org>
> > > Onderwerp: Re: [PATCH v3 0/3] Cryptomount detached headers
> > > Datum: 01/08/2022 22:50:27 Europe/Paris
> > > Cc: brutser@perso.be;
> > > =C2=A0=C2=A0=C2=A0dkiper@net-space.pl;
> > > =C2=A0=C2=A0=C2=A0ps@pks.im
> > >=20
> > > On Sat, 30 Jul 2022 11:54:32 +0200 (CEST)
> > > brutser--- via Grub-devel <grub-devel@gnu.org> wrote:
> > >=20
> > > > Glenn,
> > > >=20
> > > >=20
> > > >=20
> > > > As I had no idea how to get the debug logs from qemu, I made scree=
nshots, find them attached. As this is probably something I am doing wrong,=
 I hope it shows from the logs.
> > > >=20
> > > > https://imgur.com/a/rAlfZ77
> > >=20
> > > Getting the output to go to serial depends on the target. For i386
> > > using seabios, use "-fw_cfg name=3Detc/sercon-port,string=3D0 -seria=
l
> > > stdio".
> > >=20
> > > Unfortunately, I'm now seeing that there are no debug log messages
> > > in the luks2 module that would be shown in this case. How about putt=
ing
> > > the line 'grub_dprintf("entering luks_scan");' at the start of the
> > > function luks2_scan in grub-core/disk/luks2.c and then recompiling a=
nd
> > > getting the output?
> > >=20
> > > Glenn
> > >=20
> > >=20
> > > >=20
> > > > Van: Glenn Washburn <development@efficientek.com>
> > > > Aan: brutser@perso.be
> > > > Onderwerp: Re: [PATCH v3 0/3] Cryptomount detached headers
> > > > Datum: 29/07/2022 21:27:48 Europe/Paris
> > > > Cc: grub-devel@gnu.org;
> > > > =C2=A0=C2=A0=C2=A0dkiper@net-space.pl;
> > > > =C2=A0=C2=A0=C2=A0ps@pks.im
> > > >=20
> > > > On Fri, 29 Jul 2022 20:56:18 +0200 (CEST)
> > > > brutser@perso.be wrote:
> > > >=20
> > > > >=20
> > > > > testing detached header failed:
> > > > >=20
> > > > >=20
> > > > >=20
> > > > > 1. built grub payload with following modules: ahci usb_keyboard =
part_msdos part_gpt at_keyboard cbfs cryptodisk luks2 lvm gcry_rijndael gcr=
y_sha1 gcry_sha256 gcry_sha512
> > > > >=20
> > > > > 2. encrypt a partition: cryptsetup luksFormat --type luks2 -q -h=
 sha512 -s 512 --pbkdf pbkdf2 --header /path/to/header --luks2-metadata-siz=
e=3D16k --luks2-keyslots-size=3D512k /dev/sda1
> > > > >=20
> > > > > (where --luks2-metadata-size=3D16k --luks2-keyslots-size=3D512k =
is optional, this is just to minimize header size, but I also tested withou=
t).
> > > > >=20
> > > > > 3. from the grub cmd, i try to decrypt this partition using: cry=
ptomount -H /path/to/header (ahci0,msdos1)
> > > > >=20
> > > > >=20
> > > > >=20
> > > > > 4. I also tried luks1 encryption with detached header.
> > > > >=20
> > > > >=20
> > > > >=20
> > > > > whatever I try, I always get the same error:
> > > > >=20
> > > > > "no cryptodisk module can handle this device"
> > > > >=20
> > > > >=20
> > > > >=20
> > > > > Is this feature not 100% implemented yet, I saw people already v=
erifying the patches and would expect this to be working, so if yes, this s=
eems like a bug.
> > > >=20
> > > > This feature should be working in all cases, and if not there may =
be a
> > > > bug. I responded to your off-list email before seeing this one. I'=
ll
> > > > repeat what I said there and let's continue this discussion on the=
 list.
> > > >=20
> > > > I see nothing obviously wrong with what you're doing, given the
> > > > information above. To further debug this, would you be able to sen=
d a
> > > > log of the serial output when the GRUB envvar debug is set to "all=
"
> > > > while running the cryptomount command? If so, please send compress=
ed in
> > > > a reply to this email on the list.
> > > >=20
> > > > If you can't because of hardware issues, would you be able to repl=
icate
> > > > this in QEMU and grab the serial output from there? If you can boo=
t the
> > > > system via other means, you should be able to use the raw disks (t=
he
> > > > one with the LUKS volume and the other with the filesystem contain=
ing
> > > > the header file).
> > > >=20
> > > > Glenn
> > > >=20
> > > >=20
> > > > _______________________________________________
> > > > Grub-devel mailing list
> > > > Grub-devel@gnu.org
> > > > https://lists.gnu.org/mailman/listinfo/grub-devel
> > > >=20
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
>=20

_______________________________________________
Grub-devel mailing list
Grub-devel@gnu.org
https://lists.gnu.org/mailman/listinfo/grub-devel


------=_NextPart_001_62ebfa48_a55_2c0db4b5
Content-Type: text/html;
 charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div>More testing done:</div><div>the problem most likely is triggered when=
 encrypting partitions (see all my other comments to get a better picture).=
</div><div>I tested encrypting a complete device /dev/sdb with detached hea=
der and this worked fine, no issues, with logical volumes created.</div><di=
v><br></div><div>So the problem now is consistent, coreboot, or no coreboot=
, when encrypting a partition, in my tests /dev/sda2, with a detached heade=
r, you cannot decrypt successfully using cryptomount.</div><div><br></div><=
div>cryptomount -H (hd0,msdos1)/header.bin (hd0,msdos2)</div><div>will ALWA=
YS result in the error: <br></div><div><br></div><div>&quot;no cryptodisk m=
odule can handle this device&quot;</div><div><br></div><div>Strange is that=
 it seems to be possible to ignore the partition and simply try to 'decrypt=
 the device', which should not be possible of course, but it validates the =
passphrase (as seen below in comments), but</div><div>although it opens a c=
rypto0 slot, this is not usable decrypted data.</div><div><br></div><div><b=
r></div><div><br></div><div>Debug logs: <a href=3D"https://imgur.com/a/onRB=
SMd" rel=3D"noreferrer noopener">https://imgur.com/a/onRBSMd</a><br></div><=
div><br></div><div>New comments below.<br></div><div>See comments below.</d=
iv><br><br><blockquote type=3D"cite" style=3D"margin:0 0 0 0.5em;border-lef=
t:1px #00f solid;padding-left:1em;">Van: Glenn Washburn &lt;development@eff=
icientek.com&gt;<br>
Aan: brutser--- via Grub-devel &lt;grub-devel@gnu.org&gt;<br>
Onderwerp: Re: [PATCH v3 0/3] Cryptomount detached headers<br>
Datum: 03/08/2022 21:54:14 Europe/Paris<br>
Cc: brutser@perso.be;<br>
=C2=A0=C2=A0=C2=A0dkiper@net-space.pl;<br>
=C2=A0=C2=A0=C2=A0ps@pks.im<br>
<br>
On Tue,  2 Aug 2022 22:49:27 +0200 (CEST)<br>
brutser--- via Grub-devel &lt;grub-devel@gnu.org&gt; wrote:<br>
<br>
&gt; <br>
&gt; Van: Glenn Washburn &lt;development@efficientek.com&gt;<br>
&gt; Aan: brutser--- via Grub-devel &lt;grub-devel@gnu.org&gt;<br>
&gt; Onderwerp: Re: [PATCH v3 0/3] Cryptomount detached headers<br>
&gt; Datum: 02/08/2022 20:58:17 Europe/Paris<br>
&gt; Cc: brutser@perso.be;<br>
&gt; =C2=A0=C2=A0=C2=A0dkiper@net-space.pl;<br>
&gt; =C2=A0=C2=A0=C2=A0ps@pks.im<br>
&gt; <br>
&gt; Hi Bruster,<br>
&gt; <br>
&gt; Are you able to add your responses inline like I have been doing in m=
y<br>
&gt; replies? And not top-post, which is posting at the top.<br>
&gt; <br>
&gt; I will reply here, though my mail client is not really doing a great =
job to get this inline response done, sorry for that.<br>
<br>
Ok, I figured that. However, you've not responded to much of my<br>
comments that I wrote inline. Perhaps you only read the first part of<br>
my response and do not realize that I wrote more response further down.<br=
>
Please look at the full email until you see my name, which indicates<br>
that I am finished responding. Please respond to all of my questions,<br>
otherwise it makes it difficult to help you and if you don't take the<br>
time to respond to me fully I am less inclined to help. I would like to<br=
>
get this issue sorted out, but I need you to help me debug it right now.<b=
r>
<br>
Also, I have never built GRUB with coreboot, so I don't have a way to<br>
precisely reproduce your setup anyway. And it currently does work for<br>
me.<br>
<br>
Glenn<br><br>&gt;&gt;&gt; Comments:<br>I think I read all your comments an=
d tried to reply as best as possible.<br><br>I tried the following test to =
eliminate the coreboot issue &gt;&gt;<br><br>Qemu installation:<br><br>1. M=
inimal Debian 11.4 installation on /dev/sda1<br>2. git clone latest grub, m=
ake &amp; make install, grub-install<br>3. Reboot Debian iso &gt;<br>=C2=A0=
=C2=A0=C2=A0 Expert install Debian 11.4<br>=C2=A0=C2=A0=C2=A0 Exit to Shell=
 &gt;<br>=C2=A0=C2=A0=C2=A0 cryptsetup luksFormat --type luks2 -q -h sha512=
 -s 512 --pbkdf pbkdf2 --header /root/header.bin --luks2-metadata-size=3D16=
k --luks2-keyslots-size=3D512k /dev/sda2<br>=C2=A0=C2=A0=C2=A0 cryptsetup l=
uksOpen --header /root/header.bin /dev/sda2 sda2crypt<br>=C2=A0=C2=A0=C2=A0=
 pvcreate /dev/mapper/sda2crypt<br>=C2=A0=C2=A0=C2=A0 vgcreate testvg /dev/=
mapper/sda2crypt<br>=C2=A0=C2=A0=C2=A0 lvcreate -l 100%FREE -n root testvg<=
br>4. Complete minimal debian 11.4 installation on encrypted lvm<br>5. Save=
 header to /dev/sda1<br>6. Copy header file to target initramfs, populate c=
rypttab, some scripts to finish the encryption<br><br>7. Finish installatio=
n and reboot.<br>8. Exit to Grub cmd &gt;<br>=C2=A0=C2=A0=C2=A0 insmod luks=
2<br>=C2=A0=C2=A0=C2=A0 insmod lvm<br>=C2=A0=C2=A0=C2=A0 insmod cryptodisk<=
br>=C2=A0=C2=A0=C2=A0 cryptomount -H (hd0,msdos1)/header.bin (hd0,msdos2)<b=
r><br>result: error: no cryptodisk module can handle this device.<br><br>&g=
t;&gt;&gt; New comments:<br><br>Getting closer to a solution here, I was ju=
st playing around with it and suddenly I was asked passphrase when entering=
 this line:<br>cryptomount -H (hd0,msdos1)/header.bin (hd0)<br><br>or when =
I tried this in the coreboot setup, I changed to: cryptomount -H (ahci0,msd=
os1)/header.bin (ahci0)<br><br>wrong passphrase and I get the correct error=
 and correct passphrase and I get Slot &quot;0&quot; opened and &quot;ls /&=
quot; is showing me: (crypto0)<br><br>though it can't handle the logical vo=
lume and a simple &quot;ls (crypto0)/&quot; will give error: unknown filesy=
stem.<br><br>But why does it accept (hd0), while we clearly encrypted the 2=
nd partition /dev/sda2 (hd0,msdos2) ?<br><br>Anyway, hope this helps.<br><b=
r><br>
<br>
&gt; <br>
&gt; Let me be clear on my testing environment, I was purely testing lates=
t grub as payload for coreboot, so even on qemu, I am using coreboot for BI=
OS with my compiled grub as one of the payloads.<br>
&gt; I am testing on a basic Thinkpad laptop with x86_64 architecture.<br>=

&gt; <br>
&gt; &quot;I'm not sure I understand why you're saying this.&quot;, I was =
basically just expressing that I was testing the functionality purely for m=
y own setup, so if you wanted me to test more general (for example without =
coreboot), then you could say me.<br>
&gt; Not that it shouldn't work with coreboot obviously, but if other test=
ing could give more accurate results and debug logs for example, I am willi=
ng to do that, that was all.<br>
&gt; <br>
&gt; On Tue, 2 Aug 2022 02:26:58 +0200 (CEST)<br>
&gt; brutser--- via Grub-devel &lt;grub-devel@gnu.org&gt; wrote:<br>
&gt; <br>
&gt; &gt; <br>
&gt; &gt; <br>
&gt; &gt; Glenn,<br>
&gt; &gt; <br>
&gt; &gt; <br>
&gt; &gt; <br>
&gt; &gt; But my testing is very limited, i only create grub payload for c=
oreboot and then i create the encrypted sda2 from the debian expert install=
er etc.<br>
&gt; <br>
&gt; I'm not sure I understand why you're saying this. Did I ask you to do=
<br>
&gt; something that you think you can't do because your &quot;testing is v=
ery<br>
&gt; limited&quot;? You've proven capable of modifying the source code to =
add<br>
&gt; debug log messages and successfully reproducing the issue in QEMU. Th=
at<br>
&gt; makes your testing ability not very limited in my opinion. What am I<=
br>
&gt; missing that you're wanting to convey here?<br>
&gt; <br>
&gt; Since you've reproduced the issue in QEMU and I'm assuming that you'r=
e<br>
&gt; not running coreboot in QEMU, then I conclude that coreboot is not a<=
br>
&gt; relevant factor here. What exactly was the QEMU commandline you used =
in<br>
&gt; getting the output you previously created? Did you ever try to get th=
e<br>
&gt; serial output with the QEMU options I suggested previously?<br>
&gt; <br>
&gt; &gt; <br>
&gt; &gt; If you got suggestions with this setup, how i can do another way=
 of testing, let me know and I will do it.<br>
&gt; <br>
&gt; Why do you need another way of testing? As I mentioned above you can<=
br>
&gt; modify the source code of GRUB and run that modified GRUB in QEMU. I<=
br>
&gt; don't think we need another way. Were you having problems adding the<=
br>
&gt; debug message to cryptodisk_read_hook I suggested in my last response=
?<br>
&gt; I'm starting to think there is an issue in the hook mechanism, but I'=
d<br>
&gt; like your help in confirming that.<br>
&gt; <br>
&gt; &gt; <br>
&gt; &gt; Van: brutser--- via Grub-devel &lt;grub-devel@gnu.org&gt;<br>
&gt; &gt; Aan: grub-devel@gnu.org<br>
&gt; &gt; Onderwerp: Re: [PATCH v3 0/3] Cryptomount detached headers<br>
&gt; &gt; Datum: 02/08/2022 01:47:57 Europe/Paris<br>
&gt; &gt; Cc: brutser@perso.be;<br>
&gt; &gt; =C2=A0=C2=A0=C2=A0dkiper@net-space.pl;<br>
&gt; &gt; =C2=A0=C2=A0=C2=A0ps@pks.im<br>
&gt; &gt; <br>
&gt; &gt; <br>
&gt; &gt; <br>
&gt; &gt; Debian 11.4 for all the testing.<br>
&gt; <br>
&gt; Thanks for this info, but that wasn't what I was asking for. I asked<=
br>
&gt; for the architecture and endianness. For example, are you running on<=
br>
&gt; x86_64 or i386 (64-bit vs 32-bit) x86 architecture? These are always<=
br>
&gt; little endian. But you could be running on a MIPS architecture that c=
an<br>
&gt; be either big or little endian. I want this confirmed so I can get th=
e<br>
&gt; full picture. I'm doubting now that this is important, but you never<=
br>
&gt; know.<br>
&gt; <br>
&gt; From your response below, I believe that the host and the target are<=
br>
&gt; the same machine, but are you building GRUB on that machine as well?<=
br>
&gt; Are you running QEMU for testing on that machine as well?<br>
&gt; <br>
&gt; I haven't tried to reproduce this issue locally yet due to time<br>
&gt; constraints and it may be a while before I can get to it. But we're<b=
r>
&gt; getting close to the point where it may require me doing that.<br>
&gt; <br>
&gt; Glenn<br>
&gt; <br>
&gt; &gt; <br>
&gt; &gt; as i said, i execute shell during installation, then simply ente=
r the commands I wrote earlier:<br>
&gt; &gt; <br>
&gt; &gt; <br>
&gt; &gt; <br>
&gt; &gt; cryptsetup luksFormat --type luks2 -q -h sha512 -s 512 --pbkdf p=
bkdf2 --header /root/header.bin --luks2-metadata-size=3D16k --luks2-keyslot=
s-size=3D512k /dev/sda2<br>
&gt; &gt; <br>
&gt; &gt; cryptsetup luksOpen --header /root/header.bin /dev/sda2 sda2cryp=
t<br>
&gt; &gt; <br>
&gt; &gt; pvcreate /dev/mapper/sda2crypt<br>
&gt; &gt; <br>
&gt; &gt; vgcreate testvg /dev/mapper/sda2crypt<br>
&gt; &gt; <br>
&gt; &gt; lvcreate -L 2G -n root testvg<br>
&gt; &gt; <br>
&gt; &gt; <br>
&gt; &gt; <br>
&gt; &gt; - continue install debian 11.4<br>
&gt; &gt; <br>
&gt; &gt; - chroot into system<br>
&gt; &gt; <br>
&gt; &gt; - copy header<br>
&gt; &gt; <br>
&gt; &gt; - populate crypttab etc.<br>
&gt; &gt; <br>
&gt; &gt; <br>
&gt; &gt; <br>
&gt; &gt; this whole process works 100% fine with grub 2.04 and luks1 as i=
 said before...<br>
&gt; &gt; <br>
&gt; &gt; <br>
&gt; &gt; <br>
&gt; &gt; <br>
&gt; &gt; <br>
&gt; &gt; Van: Glenn Washburn &lt;development@efficientek.com&gt;<br>
&gt; &gt; Aan: brutser--- via Grub-devel &lt;grub-devel@gnu.org&gt;<br>
&gt; &gt; Onderwerp: Re: [PATCH v3 0/3] Cryptomount detached headers<br>
&gt; &gt; Datum: 02/08/2022 01:24:47 Europe/Paris<br>
&gt; &gt; Cc: brutser@perso.be;<br>
&gt; &gt; =C2=A0=C2=A0=C2=A0dkiper@net-space.pl;<br>
&gt; &gt; =C2=A0=C2=A0=C2=A0ps@pks.im<br>
&gt; &gt; <br>
&gt; &gt; On Tue, 2 Aug 2022 00:21:09 +0200 (CEST)<br>
&gt; &gt; brutser--- via Grub-devel &lt;grub-devel@gnu.org&gt; wrote:<br>
&gt; &gt; <br>
&gt; &gt; &gt; Glenn,<br>
&gt; &gt; &gt; <br>
&gt; &gt; &gt; <br>
&gt; &gt; &gt; <br>
&gt; &gt; &gt; Still resorted to screenshots for the debug (with the added=
 dprintf):<br>
&gt; &gt; &gt; <br>
&gt; &gt; &gt; <br>
&gt; &gt; &gt; <br>
&gt; &gt; &gt; <a href=3D"https://imgur.com/a/YkVMdBe" rel=3D"noreferrer n=
oopener">https://imgur.com/a/YkVMdBe</a><br>
&gt; &gt; <br>
&gt; &gt; Ok, that confirms that the luks2 module is loaded and that the s=
can is<br>
&gt; &gt; happening. Based on the output I think luks2_read_header must be=
<br>
&gt; &gt; failing. That means that either disk reads are failing, which do=
esn't<br>
&gt; &gt; seem like the case, the disk read hook is failing or the LUKS2 m=
agic<br>
&gt; &gt; bytes are not what they should be.<br>
&gt; &gt; <br>
&gt; &gt; Have you verified that after creating the volume and header file=
 that<br>
&gt; &gt; cryptsetup/dm can open the volume successfully?<br>
&gt; &gt; <br>
&gt; &gt; What architecture and endianness is the machine you're running<b=
r>
&gt; &gt; cryptsetup on and what is it for the one GRUB is running on?<br>=

&gt; &gt; <br>
&gt; &gt; To test the read hook, add 'grub_dprintf(&quot;luks2&quot;, &quo=
t;read hook<br>
&gt; &gt; successed&quot;);' just before the last return statement in the =
function<br>
&gt; &gt; cryptodisk_read_hook in grub-core/disk/cryptodisk.c.<br>
&gt; &gt; <br>
&gt; &gt; Glenn<br>
&gt; &gt; <br>
&gt; &gt; &gt; <br>
&gt; &gt; &gt; <br>
&gt; &gt; &gt; <br>
&gt; &gt; &gt; Van: Glenn Washburn &lt;development@efficientek.com&gt;<br>=

&gt; &gt; &gt; Aan: brutser--- via Grub-devel &lt;grub-devel@gnu.org&gt;<b=
r>
&gt; &gt; &gt; Onderwerp: Re: [PATCH v3 0/3] Cryptomount detached headers<=
br>
&gt; &gt; &gt; Datum: 01/08/2022 22:50:27 Europe/Paris<br>
&gt; &gt; &gt; Cc: brutser@perso.be;<br>
&gt; &gt; &gt; =C2=A0=C2=A0=C2=A0dkiper@net-space.pl;<br>
&gt; &gt; &gt; =C2=A0=C2=A0=C2=A0ps@pks.im<br>
&gt; &gt; &gt; <br>
&gt; &gt; &gt; On Sat, 30 Jul 2022 11:54:32 +0200 (CEST)<br>
&gt; &gt; &gt; brutser--- via Grub-devel &lt;grub-devel@gnu.org&gt; wrote:=
<br>
&gt; &gt; &gt; <br>
&gt; &gt; &gt; &gt; Glenn,<br>
&gt; &gt; &gt; &gt; <br>
&gt; &gt; &gt; &gt; <br>
&gt; &gt; &gt; &gt; <br>
&gt; &gt; &gt; &gt; As I had no idea how to get the debug logs from qemu, =
I made screenshots, find them attached. As this is probably something I am =
doing wrong, I hope it shows from the logs.<br>
&gt; &gt; &gt; &gt; <br>
&gt; &gt; &gt; &gt; <a href=3D"https://imgur.com/a/rAlfZ77" rel=3D"norefer=
rer noopener">https://imgur.com/a/rAlfZ77</a><br>
&gt; &gt; &gt; <br>
&gt; &gt; &gt; Getting the output to go to serial depends on the target. F=
or i386<br>
&gt; &gt; &gt; using seabios, use &quot;-fw_cfg name=3Detc/sercon-port,str=
ing=3D0 -serial<br>
&gt; &gt; &gt; stdio&quot;.<br>
&gt; &gt; &gt; <br>
&gt; &gt; &gt; Unfortunately, I'm now seeing that there are no debug log m=
essages<br>
&gt; &gt; &gt; in the luks2 module that would be shown in this case. How a=
bout putting<br>
&gt; &gt; &gt; the line 'grub_dprintf(&quot;entering luks_scan&quot;);' at=
 the start of the<br>
&gt; &gt; &gt; function luks2_scan in grub-core/disk/luks2.c and then reco=
mpiling and<br>
&gt; &gt; &gt; getting the output?<br>
&gt; &gt; &gt; <br>
&gt; &gt; &gt; Glenn<br>
&gt; &gt; &gt; <br>
&gt; &gt; &gt; <br>
&gt; &gt; &gt; &gt; <br>
&gt; &gt; &gt; &gt; Van: Glenn Washburn &lt;development@efficientek.com&gt=
;<br>
&gt; &gt; &gt; &gt; Aan: brutser@perso.be<br>
&gt; &gt; &gt; &gt; Onderwerp: Re: [PATCH v3 0/3] Cryptomount detached hea=
ders<br>
&gt; &gt; &gt; &gt; Datum: 29/07/2022 21:27:48 Europe/Paris<br>
&gt; &gt; &gt; &gt; Cc: grub-devel@gnu.org;<br>
&gt; &gt; &gt; &gt; =C2=A0=C2=A0=C2=A0dkiper@net-space.pl;<br>
&gt; &gt; &gt; &gt; =C2=A0=C2=A0=C2=A0ps@pks.im<br>
&gt; &gt; &gt; &gt; <br>
&gt; &gt; &gt; &gt; On Fri, 29 Jul 2022 20:56:18 +0200 (CEST)<br>
&gt; &gt; &gt; &gt; brutser@perso.be wrote:<br>
&gt; &gt; &gt; &gt; <br>
&gt; &gt; &gt; &gt; &gt; <br>
&gt; &gt; &gt; &gt; &gt; testing detached header failed:<br>
&gt; &gt; &gt; &gt; &gt; <br>
&gt; &gt; &gt; &gt; &gt; <br>
&gt; &gt; &gt; &gt; &gt; <br>
&gt; &gt; &gt; &gt; &gt; 1. built grub payload with following modules: ahc=
i usb_keyboard part_msdos part_gpt at_keyboard cbfs cryptodisk luks2 lvm gc=
ry_rijndael gcry_sha1 gcry_sha256 gcry_sha512<br>
&gt; &gt; &gt; &gt; &gt; <br>
&gt; &gt; &gt; &gt; &gt; 2. encrypt a partition: cryptsetup luksFormat --t=
ype luks2 -q -h sha512 -s 512 --pbkdf pbkdf2 --header /path/to/header --luk=
s2-metadata-size=3D16k --luks2-keyslots-size=3D512k /dev/sda1<br>
&gt; &gt; &gt; &gt; &gt; <br>
&gt; &gt; &gt; &gt; &gt; (where --luks2-metadata-size=3D16k --luks2-keyslo=
ts-size=3D512k is optional, this is just to minimize header size, but I als=
o tested without).<br>
&gt; &gt; &gt; &gt; &gt; <br>
&gt; &gt; &gt; &gt; &gt; 3. from the grub cmd, i try to decrypt this parti=
tion using: cryptomount -H /path/to/header (ahci0,msdos1)<br>
&gt; &gt; &gt; &gt; &gt; <br>
&gt; &gt; &gt; &gt; &gt; <br>
&gt; &gt; &gt; &gt; &gt; <br>
&gt; &gt; &gt; &gt; &gt; 4. I also tried luks1 encryption with detached he=
ader.<br>
&gt; &gt; &gt; &gt; &gt; <br>
&gt; &gt; &gt; &gt; &gt; <br>
&gt; &gt; &gt; &gt; &gt; <br>
&gt; &gt; &gt; &gt; &gt; whatever I try, I always get the same error:<br>
&gt; &gt; &gt; &gt; &gt; <br>
&gt; &gt; &gt; &gt; &gt; &quot;no cryptodisk module can handle this device=
&quot;<br>
&gt; &gt; &gt; &gt; &gt; <br>
&gt; &gt; &gt; &gt; &gt; <br>
&gt; &gt; &gt; &gt; &gt; <br>
&gt; &gt; &gt; &gt; &gt; Is this feature not 100% implemented yet, I saw p=
eople already verifying the patches and would expect this to be working, so=
 if yes, this seems like a bug.<br>
&gt; &gt; &gt; &gt; <br>
&gt; &gt; &gt; &gt; This feature should be working in all cases, and if no=
t there may be a<br>
&gt; &gt; &gt; &gt; bug. I responded to your off-list email before seeing =
this one. I'll<br>
&gt; &gt; &gt; &gt; repeat what I said there and let's continue this discu=
ssion on the list.<br>
&gt; &gt; &gt; &gt; <br>
&gt; &gt; &gt; &gt; I see nothing obviously wrong with what you're doing, =
given the<br>
&gt; &gt; &gt; &gt; information above. To further debug this, would you be=
 able to send a<br>
&gt; &gt; &gt; &gt; log of the serial output when the GRUB envvar debug is=
 set to &quot;all&quot;<br>
&gt; &gt; &gt; &gt; while running the cryptomount command? If so, please s=
end compressed in<br>
&gt; &gt; &gt; &gt; a reply to this email on the list.<br>
&gt; &gt; &gt; &gt; <br>
&gt; &gt; &gt; &gt; If you can't because of hardware issues, would you be =
able to replicate<br>
&gt; &gt; &gt; &gt; this in QEMU and grab the serial output from there? If=
 you can boot the<br>
&gt; &gt; &gt; &gt; system via other means, you should be able to use the =
raw disks (the<br>
&gt; &gt; &gt; &gt; one with the LUKS volume and the other with the filesy=
stem containing<br>
&gt; &gt; &gt; &gt; the header file).<br>
&gt; &gt; &gt; &gt; <br>
&gt; &gt; &gt; &gt; Glenn<br>
&gt; &gt; &gt; &gt; <br>
&gt; &gt; &gt; &gt; <br>
&gt; &gt; &gt; &gt; _______________________________________________<br>
&gt; &gt; &gt; &gt; Grub-devel mailing list<br>
&gt; &gt; &gt; &gt; Grub-devel@gnu.org<br>
&gt; &gt; &gt; &gt; <a href=3D"https://lists.gnu.org/mailman/listinfo/grub=
-devel" rel=3D"noreferrer noopener">https://lists.gnu.org/mailman/listinfo/=
grub-devel</a><br>
&gt; &gt; &gt; &gt; <br>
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
&gt; <br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
Grub-devel@gnu.org<br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"noref=
errer noopener">https://lists.gnu.org/mailman/listinfo/grub-devel</a><br></=
blockquote>

------=_NextPart_001_62ebfa48_a55_2c0db4b5--



