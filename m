Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1oIfkh-0001By-FR
	for mharc-grub-devel@gnu.org; Mon, 01 Aug 2022 20:27:15 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:59732)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <brutser@perso.be>) id 1oIfka-0001BC-Ha
 for grub-devel@gnu.org; Mon, 01 Aug 2022 20:27:08 -0400
Received: from msg-1.mailo.com ([213.182.54.11]:48278)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <brutser@perso.be>) id 1oIfkV-0002ay-RI
 for grub-devel@gnu.org; Mon, 01 Aug 2022 20:27:08 -0400
Received: by www.mailo.com with http webmail; Tue,  2 Aug 2022
 02:26:58 +0200 (CEST)
X-EA-Auth: JMyXc9cCPpVqZbdJwJ/NZqTGypfuhwbwQlHcY97XAGW2ehih++9SQukH/coArlsFl0XIJ0UYRTBDdFag2Oyb/yNLAAidS6IR
From: brutser@perso.be
To: grub-devel@gnu.org
Cc: dkiper@net-space.pl,
 ps@pks.im
Date: Tue,  2 Aug 2022 02:26:58 +0200 (CEST)
Subject: Re: [PATCH v3 0/3] Cryptomount detached headers
X-Priority: 3
MIME-Version: 1.0
X-Mailer: COMS/EA22.05/r20220615
Message-ID: <ea-mime-62e86f52-2aab-7025582c@www.mailo.com>
In-Reply-To: <ea-mime-62e8662d-2739-19d4e0ef@www.mailo.com>
Content-Type: multipart/alternative;
 boundary="----=_NextPart_001_62e86f52_2aab_361e0fb4"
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
X-List-Received-Date: Tue, 02 Aug 2022 00:27:08 -0000

------=_NextPart_001_62e86f52_2aab_361e0fb4
Content-Type: text/plain;
 charset="UTF-8"
Content-Transfer-Encoding: quoted-printable



Glenn,



But my testing is very limited, i only create grub payload for coreboot an=
d then i create the encrypted sda2 from the debian expert installer etc.

If you got suggestions with this setup, how i can do another way of testin=
g, let me know and I will do it.





Van: brutser--- via Grub-devel <grub-devel@gnu.org>
Aan: grub-devel@gnu.org
Onderwerp: Re: [PATCH v3 0/3] Cryptomount detached headers
Datum: 02/08/2022 01:47:57 Europe/Paris
Cc: brutser@perso.be;
=C2=A0=C2=A0=C2=A0dkiper@net-space.pl;
=C2=A0=C2=A0=C2=A0ps@pks.im



Debian 11.4 for all the testing.

as i said, i execute shell during installation, then simply enter the comm=
ands I wrote earlier:



cryptsetup luksFormat --type luks2 -q -h sha512 -s 512 --pbkdf pbkdf2 --he=
ader /root/header.bin --luks2-metadata-size=3D16k --luks2-keyslots-size=3D5=
12k /dev/sda2

cryptsetup luksOpen --header /root/header.bin /dev/sda2 sda2crypt

pvcreate /dev/mapper/sda2crypt

vgcreate testvg /dev/mapper/sda2crypt

lvcreate -L 2G -n root testvg



- continue install debian 11.4

- chroot into system

- copy header

- populate crypttab etc.



this whole process works 100% fine with grub 2.04 and luks1 as i said befo=
re...





Van: Glenn Washburn <development@efficientek.com>
Aan: brutser--- via Grub-devel <grub-devel@gnu.org>
Onderwerp: Re: [PATCH v3 0/3] Cryptomount detached headers
Datum: 02/08/2022 01:24:47 Europe/Paris
Cc: brutser@perso.be;
=C2=A0=C2=A0=C2=A0dkiper@net-space.pl;
=C2=A0=C2=A0=C2=A0ps@pks.im

On Tue, 2 Aug 2022 00:21:09 +0200 (CEST)
brutser--- via Grub-devel <grub-devel@gnu.org> wrote:

> Glenn,
>=20
>=20
>=20
> Still resorted to screenshots for the debug (with the added dprintf):
>=20
>=20
>=20
> https://imgur.com/a/YkVMdBe

Ok, that confirms that the luks2 module is loaded and that the scan is
happening. Based on the output I think luks2_read_header must be
failing. That means that either disk reads are failing, which doesn't
seem like the case, the disk read hook is failing or the LUKS2 magic
bytes are not what they should be.

Have you verified that after creating the volume and header file that
cryptsetup/dm can open the volume successfully?

What architecture and endianness is the machine you're running
cryptsetup on and what is it for the one GRUB is running on?

To test the read hook, add 'grub_dprintf("luks2", "read hook
successed");' just before the last return statement in the function
cryptodisk_read_hook in grub-core/disk/cryptodisk.c.

Glenn

>=20
>=20
>=20
> Van: Glenn Washburn <development@efficientek.com>
> Aan: brutser--- via Grub-devel <grub-devel@gnu.org>
> Onderwerp: Re: [PATCH v3 0/3] Cryptomount detached headers
> Datum: 01/08/2022 22:50:27 Europe/Paris
> Cc: brutser@perso.be;
> =C2=A0=C2=A0=C2=A0dkiper@net-space.pl;
> =C2=A0=C2=A0=C2=A0ps@pks.im
>=20
> On Sat, 30 Jul 2022 11:54:32 +0200 (CEST)
> brutser--- via Grub-devel <grub-devel@gnu.org> wrote:
>=20
> > Glenn,
> >=20
> >=20
> >=20
> > As I had no idea how to get the debug logs from qemu, I made screensho=
ts, find them attached. As this is probably something I am doing wrong, I h=
ope it shows from the logs.
> >=20
> > https://imgur.com/a/rAlfZ77
>=20
> Getting the output to go to serial depends on the target. For i386
> using seabios, use "-fw_cfg name=3Detc/sercon-port,string=3D0 -serial
> stdio".
>=20
> Unfortunately, I'm now seeing that there are no debug log messages
> in the luks2 module that would be shown in this case. How about putting
> the line 'grub_dprintf("entering luks_scan");' at the start of the
> function luks2_scan in grub-core/disk/luks2.c and then recompiling and
> getting the output?
>=20
> Glenn
>=20
>=20
> >=20
> > Van: Glenn Washburn <development@efficientek.com>
> > Aan: brutser@perso.be
> > Onderwerp: Re: [PATCH v3 0/3] Cryptomount detached headers
> > Datum: 29/07/2022 21:27:48 Europe/Paris
> > Cc: grub-devel@gnu.org;
> > =C2=A0=C2=A0=C2=A0dkiper@net-space.pl;
> > =C2=A0=C2=A0=C2=A0ps@pks.im
> >=20
> > On Fri, 29 Jul 2022 20:56:18 +0200 (CEST)
> > brutser@perso.be wrote:
> >=20
> > >=20
> > > testing detached header failed:
> > >=20
> > >=20
> > >=20
> > > 1. built grub payload with following modules: ahci usb_keyboard part=
_msdos part_gpt at_keyboard cbfs cryptodisk luks2 lvm gcry_rijndael gcry_sh=
a1 gcry_sha256 gcry_sha512
> > >=20
> > > 2. encrypt a partition: cryptsetup luksFormat --type luks2 -q -h sha=
512 -s 512 --pbkdf pbkdf2 --header /path/to/header --luks2-metadata-size=3D=
16k --luks2-keyslots-size=3D512k /dev/sda1
> > >=20
> > > (where --luks2-metadata-size=3D16k --luks2-keyslots-size=3D512k is o=
ptional, this is just to minimize header size, but I also tested without).
> > >=20
> > > 3. from the grub cmd, i try to decrypt this partition using: cryptom=
ount -H /path/to/header (ahci0,msdos1)
> > >=20
> > >=20
> > >=20
> > > 4. I also tried luks1 encryption with detached header.
> > >=20
> > >=20
> > >=20
> > > whatever I try, I always get the same error:
> > >=20
> > > "no cryptodisk module can handle this device"
> > >=20
> > >=20
> > >=20
> > > Is this feature not 100% implemented yet, I saw people already verif=
ying the patches and would expect this to be working, so if yes, this seems=
 like a bug.
> >=20
> > This feature should be working in all cases, and if not there may be a
> > bug. I responded to your off-list email before seeing this one. I'll
> > repeat what I said there and let's continue this discussion on the lis=
t.
> >=20
> > I see nothing obviously wrong with what you're doing, given the
> > information above. To further debug this, would you be able to send a
> > log of the serial output when the GRUB envvar debug is set to "all"
> > while running the cryptomount command? If so, please send compressed i=
n
> > a reply to this email on the list.
> >=20
> > If you can't because of hardware issues, would you be able to replicat=
e
> > this in QEMU and grab the serial output from there? If you can boot th=
e
> > system via other means, you should be able to use the raw disks (the
> > one with the LUKS volume and the other with the filesystem containing
> > the header file).
> >=20
> > Glenn
> >=20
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
>=20

_______________________________________________
Grub-devel mailing list
Grub-devel@gnu.org
https://lists.gnu.org/mailman/listinfo/grub-devel
_______________________________________________
Grub-devel mailing list
Grub-devel@gnu.org
https://lists.gnu.org/mailman/listinfo/grub-devel


------=_NextPart_001_62e86f52_2aab_361e0fb4
Content-Type: text/html;
 charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div><br></div><div>Glenn,</div><div><br></div><div>But my testing is very =
limited, i only create grub payload for coreboot and then i create the encr=
ypted sda2 from the debian expert installer etc.</div><div>If you got sugge=
stions with this setup, how i can do another way of testing, let me know an=
d I will do it.<br></div><div><br></div><br><br><blockquote type=3D"cite" s=
tyle=3D"margin:0 0 0 0.5em;border-left:1px #00f solid;padding-left:1em;">Va=
n: brutser--- via Grub-devel &lt;grub-devel@gnu.org&gt;<br>
Aan: grub-devel@gnu.org<br>
Onderwerp: Re: [PATCH v3 0/3] Cryptomount detached headers<br>
Datum: 02/08/2022 01:47:57 Europe/Paris<br>
Cc: brutser@perso.be;<br>
=C2=A0=C2=A0=C2=A0dkiper@net-space.pl;<br>
=C2=A0=C2=A0=C2=A0ps@pks.im<br>
<br>
<div><br></div><div>Debian 11.4 for all the testing.</div><div>as i said, =
i execute shell during installation, then simply enter the commands I wrote=
 earlier:</div><div><br></div><div>cryptsetup luksFormat --type luks2 -q -h=
 sha512 -s 512 --pbkdf pbkdf2 --header /root/header.bin --luks2-metadata-si=
ze=3D16k --luks2-keyslots-size=3D512k /dev/sda2</div><div>cryptsetup luksOp=
en --header /root/header.bin /dev/sda2 sda2crypt</div><div>pvcreate /dev/ma=
pper/sda2crypt</div><div>vgcreate testvg /dev/mapper/sda2crypt</div><div>lv=
create -L 2G -n root testvg</div><div><br></div><div>- continue install deb=
ian 11.4</div><div>- chroot into system</div><div>- copy header</div><div>-=
 populate crypttab etc.</div><div><br></div><div>this whole process works 1=
00% fine with grub 2.04 and luks1 as i said before...</div><div><br></div><=
br><br><blockquote type=3D"cite" style=3D"margin:0 0 0 0.5em;border-left:1p=
x #00f solid;padding-left:1em;">Van: Glenn Washburn &lt;development@efficie=
ntek.com&gt;<br>
Aan: brutser--- via Grub-devel &lt;grub-devel@gnu.org&gt;<br>
Onderwerp: Re: [PATCH v3 0/3] Cryptomount detached headers<br>
Datum: 02/08/2022 01:24:47 Europe/Paris<br>
Cc: brutser@perso.be;<br>
=C2=A0=C2=A0=C2=A0dkiper@net-space.pl;<br>
=C2=A0=C2=A0=C2=A0ps@pks.im<br>
<br>
On Tue,  2 Aug 2022 00:21:09 +0200 (CEST)<br>
brutser--- via Grub-devel &lt;grub-devel@gnu.org&gt; wrote:<br>
<br>
&gt; Glenn,<br>
&gt; <br>
&gt; <br>
&gt; <br>
&gt; Still resorted to screenshots for the debug (with the added dprintf):=
<br>
&gt; <br>
&gt; <br>
&gt; <br>
&gt; <a href=3D"https://imgur.com/a/YkVMdBe" rel=3D"noreferrer noopener">h=
ttps://imgur.com/a/YkVMdBe</a><br>
<br>
Ok, that confirms that the luks2 module is loaded and that the scan is<br>=

happening. Based on the output I think luks2_read_header must be<br>
failing. That means that either disk reads are failing, which doesn't<br>
seem like the case, the disk read hook is failing or the LUKS2 magic<br>
bytes are not what they should be.<br>
<br>
Have you verified that after creating the volume and header file that<br>
cryptsetup/dm can open the volume successfully?<br>
<br>
What architecture and endianness is the machine you're running<br>
cryptsetup on and what is it for the one GRUB is running on?<br>
<br>
To test the read hook, add 'grub_dprintf(&quot;luks2&quot;, &quot;read hoo=
k<br>
successed&quot;);' just before the last return statement in the function<b=
r>
cryptodisk_read_hook in grub-core/disk/cryptodisk.c.<br>
<br>
Glenn<br>
<br>
&gt; <br>
&gt; <br>
&gt; <br>
&gt; Van: Glenn Washburn &lt;development@efficientek.com&gt;<br>
&gt; Aan: brutser--- via Grub-devel &lt;grub-devel@gnu.org&gt;<br>
&gt; Onderwerp: Re: [PATCH v3 0/3] Cryptomount detached headers<br>
&gt; Datum: 01/08/2022 22:50:27 Europe/Paris<br>
&gt; Cc: brutser@perso.be;<br>
&gt; =C2=A0=C2=A0=C2=A0dkiper@net-space.pl;<br>
&gt; =C2=A0=C2=A0=C2=A0ps@pks.im<br>
&gt; <br>
&gt; On Sat, 30 Jul 2022 11:54:32 +0200 (CEST)<br>
&gt; brutser--- via Grub-devel &lt;grub-devel@gnu.org&gt; wrote:<br>
&gt; <br>
&gt; &gt; Glenn,<br>
&gt; &gt; <br>
&gt; &gt; <br>
&gt; &gt; <br>
&gt; &gt; As I had no idea how to get the debug logs from qemu, I made scr=
eenshots, find them attached. As this is probably something I am doing wron=
g, I hope it shows from the logs.<br>
&gt; &gt; <br>
&gt; &gt; <a href=3D"https://imgur.com/a/rAlfZ77" rel=3D"noreferrer noopen=
er">https://imgur.com/a/rAlfZ77</a><br>
&gt; <br>
&gt; Getting the output to go to serial depends on the target. For i386<br=
>
&gt; using seabios, use &quot;-fw_cfg name=3Detc/sercon-port,string=3D0 -s=
erial<br>
&gt; stdio&quot;.<br>
&gt; <br>
&gt; Unfortunately, I'm now seeing that there are no debug log messages<br=
>
&gt; in the luks2 module that would be shown in this case. How about putti=
ng<br>
&gt; the line 'grub_dprintf(&quot;entering luks_scan&quot;);' at the start=
 of the<br>
&gt; function luks2_scan in grub-core/disk/luks2.c and then recompiling an=
d<br>
&gt; getting the output?<br>
&gt; <br>
&gt; Glenn<br>
&gt; <br>
&gt; <br>
&gt; &gt; <br>
&gt; &gt; Van: Glenn Washburn &lt;development@efficientek.com&gt;<br>
&gt; &gt; Aan: brutser@perso.be<br>
&gt; &gt; Onderwerp: Re: [PATCH v3 0/3] Cryptomount detached headers<br>
&gt; &gt; Datum: 29/07/2022 21:27:48 Europe/Paris<br>
&gt; &gt; Cc: grub-devel@gnu.org;<br>
&gt; &gt; =C2=A0=C2=A0=C2=A0dkiper@net-space.pl;<br>
&gt; &gt; =C2=A0=C2=A0=C2=A0ps@pks.im<br>
&gt; &gt; <br>
&gt; &gt; On Fri, 29 Jul 2022 20:56:18 +0200 (CEST)<br>
&gt; &gt; brutser@perso.be wrote:<br>
&gt; &gt; <br>
&gt; &gt; &gt; <br>
&gt; &gt; &gt; testing detached header failed:<br>
&gt; &gt; &gt; <br>
&gt; &gt; &gt; <br>
&gt; &gt; &gt; <br>
&gt; &gt; &gt; 1. built grub payload with following modules: ahci usb_keyb=
oard part_msdos part_gpt at_keyboard cbfs cryptodisk luks2 lvm gcry_rijndae=
l gcry_sha1 gcry_sha256 gcry_sha512<br>
&gt; &gt; &gt; <br>
&gt; &gt; &gt; 2. encrypt a partition: cryptsetup luksFormat --type luks2 =
-q -h sha512 -s 512 --pbkdf pbkdf2 --header /path/to/header --luks2-metadat=
a-size=3D16k --luks2-keyslots-size=3D512k /dev/sda1<br>
&gt; &gt; &gt; <br>
&gt; &gt; &gt; (where --luks2-metadata-size=3D16k --luks2-keyslots-size=3D=
512k is optional, this is just to minimize header size, but I also tested w=
ithout).<br>
&gt; &gt; &gt; <br>
&gt; &gt; &gt; 3. from the grub cmd, i try to decrypt this partition using=
: cryptomount -H /path/to/header (ahci0,msdos1)<br>
&gt; &gt; &gt; <br>
&gt; &gt; &gt; <br>
&gt; &gt; &gt; <br>
&gt; &gt; &gt; 4. I also tried luks1 encryption with detached header.<br>
&gt; &gt; &gt; <br>
&gt; &gt; &gt; <br>
&gt; &gt; &gt; <br>
&gt; &gt; &gt; whatever I try, I always get the same error:<br>
&gt; &gt; &gt; <br>
&gt; &gt; &gt; &quot;no cryptodisk module can handle this device&quot;<br>=

&gt; &gt; &gt; <br>
&gt; &gt; &gt; <br>
&gt; &gt; &gt; <br>
&gt; &gt; &gt; Is this feature not 100% implemented yet, I saw people alre=
ady verifying the patches and would expect this to be working, so if yes, t=
his seems like a bug.<br>
&gt; &gt; <br>
&gt; &gt; This feature should be working in all cases, and if not there ma=
y be a<br>
&gt; &gt; bug. I responded to your off-list email before seeing this one. =
I'll<br>
&gt; &gt; repeat what I said there and let's continue this discussion on t=
he list.<br>
&gt; &gt; <br>
&gt; &gt; I see nothing obviously wrong with what you're doing, given the<=
br>
&gt; &gt; information above. To further debug this, would you be able to s=
end a<br>
&gt; &gt; log of the serial output when the GRUB envvar debug is set to &q=
uot;all&quot;<br>
&gt; &gt; while running the cryptomount command? If so, please send compre=
ssed in<br>
&gt; &gt; a reply to this email on the list.<br>
&gt; &gt; <br>
&gt; &gt; If you can't because of hardware issues, would you be able to re=
plicate<br>
&gt; &gt; this in QEMU and grab the serial output from there? If you can b=
oot the<br>
&gt; &gt; system via other means, you should be able to use the raw disks =
(the<br>
&gt; &gt; one with the LUKS volume and the other with the filesystem conta=
ining<br>
&gt; &gt; the header file).<br>
&gt; &gt; <br>
&gt; &gt; Glenn<br>
&gt; &gt; <br>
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
&gt; <br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
Grub-devel@gnu.org<br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"noref=
errer noopener">https://lists.gnu.org/mailman/listinfo/grub-devel</a><br></=
blockquote>

_______________________________________________<br>
Grub-devel mailing list<br>
Grub-devel@gnu.org<br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"noref=
errer noopener">https://lists.gnu.org/mailman/listinfo/grub-devel</a><br></=
blockquote>

------=_NextPart_001_62e86f52_2aab_361e0fb4--



