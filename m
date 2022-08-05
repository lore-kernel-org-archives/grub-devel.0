Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1oK0qB-0007i6-2Z
	for mharc-grub-devel@gnu.org; Fri, 05 Aug 2022 13:10:27 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:51368)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1oK0q8-0007gR-MW
 for grub-devel@gnu.org; Fri, 05 Aug 2022 13:10:24 -0400
Received: from mail-qt1-x829.google.com ([2607:f8b0:4864:20::829]:44999)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1oK0q5-000171-6P
 for grub-devel@gnu.org; Fri, 05 Aug 2022 13:10:24 -0400
Received: by mail-qt1-x829.google.com with SMTP id ey23so2464884qtb.11
 for <grub-devel@gnu.org>; Fri, 05 Aug 2022 10:10:20 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc;
 bh=ifbztqxiMUexhtYDjZF7MWrQ3lArGkFLMKVyQtUcnNY=;
 b=n97wEcRNzIvVY5cFrZSne/bO88xyA12MxQVrtnNnMCJOM/3VV2mA/gE4zQsDa7LiFu
 TEV4JIZAhgqL3QXX/v4FcnIhP+/4W2edV5ZJ3hhsJanTuc6zIjanxlP4a9v1ocgE/l6X
 xaJs65XPn5fJZFIF8+zyoPl8gwPH/6C/22Jhpp+W7iuCcNrZQ0N2ZmTTse476pi1MA1P
 1a6JV0Pwm4upKH7c95dNSNaQnBs89TnTI/+oBU+G1F2wNfEMVGokfca7z0xOQzX/Jp5j
 DFnUtNHNYNHVIocpX+f9GjIRBL2iwWBs/UlPR/1MxVJOom9D+ZMfAEGv6noWbRU8K2oT
 vTbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-message-state
 :from:to:cc;
 bh=ifbztqxiMUexhtYDjZF7MWrQ3lArGkFLMKVyQtUcnNY=;
 b=PS3ZWQ0VUL7tzjLlaSSgAsvMa4fAC0ipyGhmiZPymix59RUu8JCkLwdOUasUI/ZoCW
 w/ph8p/Oyf10VEibDZqmlFDjO/El+C8gWKFa3Japg/4o7FL321sHWicldVvXilXMHrQ8
 iuzVndCIwKuT7SjbhzNHMNWcXwbJVaUJKYlch25v2JN8ZHyayZMXJDimygyot0oUis4K
 jX22a/rmKIpTDDzL4ctU8wvwLkNnY9Il9kt9XeFV2xUwED4Khe+26/4Gz5AJgtvQtg49
 3gTGbMJxMzHQNFNWIZuoKG1URXLDCuvXR/06qgi0Fc5uq5Qg/vHo0jp8fEo21BbgEyr2
 HXFA==
X-Gm-Message-State: ACgBeo2UxEgx8dS0a1KjWfR5a61QS46IDZ6WrB69iYcOUBqBgk32+0oz
 fjo9QhNJmIfJ3mACUWD5azlesWsNx+dUtQ==
X-Google-Smtp-Source: AA6agR6exnoV5wcJpmUElzv8Pos3DgsDjkbwPiV6UsgZTbQlz2yNd2hGOQDATL77aY6ifnubhyN1Gw==
X-Received: by 2002:a05:622a:1652:b0:341:dbe1:b06b with SMTP id
 y18-20020a05622a165200b00341dbe1b06bmr6411239qtj.631.1659719419583; 
 Fri, 05 Aug 2022 10:10:19 -0700 (PDT)
Received: from crass-HP-ZBook-15-G2 ([185.220.103.12])
 by smtp.gmail.com with ESMTPSA id
 q8-20020a05620a0d8800b006b8cf08d37bsm3297052qkl.130.2022.08.05.10.10.17
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 05 Aug 2022 10:10:19 -0700 (PDT)
Date: Fri, 5 Aug 2022 12:10:09 -0500
From: Glenn Washburn <development@efficientek.com>
To: brutser--- via Grub-devel <grub-devel@gnu.org>
Cc: brutser@perso.be, dkiper@net-space.pl, ps@pks.im
Subject: Re: [PATCH v3 0/3] Cryptomount detached headers
Message-ID: <20220805121009.064f0e80@crass-HP-ZBook-15-G2>
In-Reply-To: <ea-mime-62ece657-2c9b-e98ef99@www.mailo.com>
References: <20220805000051.501b7e35@crass-HP-ZBook-15-G2>
 <ea-mime-62ece657-2c9b-e98ef99@www.mailo.com>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 4.1.0 (GTK 3.24.34; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::829;
 envelope-from=development@efficientek.com; helo=mail-qt1-x829.google.com
X-Spam_score_int: 14
X-Spam_score: 1.4
X-Spam_bar: +
X-Spam_report: (1.4 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1, DKIM_VALID=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_SBL_CSS=3.335, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001, T_SCC_BODY_TEXT_LINE=-0.01 autolearn=no autolearn_force=no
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
X-List-Received-Date: Fri, 05 Aug 2022 17:10:25 -0000

On Fri,  5 Aug 2022 11:43:51 +0200 (CEST)
brutser--- via Grub-devel <grub-devel@gnu.org> wrote:

> See below.
>=20
>=20
> Van: Glenn Washburn <development@efficientek.com>
> Aan: brutser--- via Grub-devel <grub-devel@gnu.org>
> Onderwerp: Re: [PATCH v3 0/3] Cryptomount detached headers
> Datum: 05/08/2022 07:00:51 Europe/Paris
> Cc: brutser@perso.be;
> =C2=A0=C2=A0=C2=A0dkiper@net-space.pl;
> =C2=A0=C2=A0=C2=A0ps@pks.im
>=20
> On Thu, 4 Aug 2022 18:56:40 +0200 (CEST)
> brutser--- via Grub-devel <grub-devel@gnu.org> wrote:
>=20
> > More testing done:
> >=20
> > the problem most likely is triggered when encrypting partitions (see al=
l my other comments to get a better picture).
> >=20
> > I tested encrypting a complete device /dev/sdb with detached header and=
 this worked fine, no issues, with logical volumes created.
>=20
> Ok, this is progress. It looks like there may be an issue with using
> partitions. I haven't tested that.

I now see where the issue is. Because the encrypted volume is on a
partition, the reads to the disk device which contains the partition
are offset into the disk by the partition start position. This
adjustment to account for the partition is done in the grub_disk_read()
before the read hook gets called. So the read hook gets called with the
offsets already adjusted. Then the read hook will read into the header
file at the offset adjusted for the partition, but the header file is
at the beginning of the file, not at the offset of the partition.

So what needs to be done in the read hook is to, only if the disk is on
a partition, unadjust the offset so that we are reading into the header
file as if it were at the beginning of the disk. This will need to
account for the encrypted volume being nested in many partitions.

>=20
> >=20
> >=20
> >=20
> > So the problem now is consistent, coreboot, or no coreboot, when encryp=
ting a partition, in my tests /dev/sda2, with a detached header, you cannot=
 decrypt successfully using cryptomount.
> >=20
> >=20
> >=20
> > cryptomount -H (hd0,msdos1)/header.bin (hd0,msdos2)
>=20
> What if you do this instead:
>=20
> insmod loopback
> loopback loop (hd0,msdos2)+
> cryptomount -H (hd0,msdos1)/header.bin (loop)
>=20
> Does this give the same error?
>=20
> No, this will work normal, ask the passphrase and decrypt the partition!
>=20
> But when setting linux kernel, this error appears:
> attempt to read or write outside of disk 'crypto0'

Interesting, this might be a different bug.

>=20
> >=20
> > will ALWAYS result in the error:=20
> >=20
> >=20
> >=20
> > "no cryptodisk module can handle this device"
> >=20
> >=20
> >=20
> > Strange is that it seems to be possible to ignore the partition and sim=
ply try to 'decrypt the device', which should not be possible of course, bu=
t it validates the passphrase (as seen below in comments), but
> >=20
> > although it opens a crypto0 slot, this is not usable decrypted data.
>=20
> This is expected behavior. As long as you enter a correct password or
> use a keyfile that is valid for one of the key slots in the detached
> header, then it doesn't matter what disk device you give to
> cryptomount, it will always be decrypted "successfully". But it will
> not be usable unless it is the right block device.
>=20
> >>> Ok makes sense.
>=20
> You still never answered my question about what exact QEMU commandline
> options you were using
>=20
> >>> sudo qemu-system-x86_64 -serial stdio -drive file=3D~/disk2.img,forma=
t=3Draw,index=3D0,media=3Ddisk -m 3840 -boot d -M q35 --accel kvm

Actually, for future reference, you should be able to run the grub-shell
script in the build directory like so:

cat >>EOF | ./grub-shell --disk disk2.img
insmod luks2
insmod lvm
insmod cryptodisk
cryptomount -H (hd0,msdos1)/header.bin (hd0,msdos2)
EOF

If this works, you can then run with shell tracing on to see the exact
QEMU commandline its using.

>=20
> , nor if you'd tried to use the options I
> suggested for getting the serial output as text.=20
>=20
> >>> yes I tried, but I still had no idea how to get the output and since =
there was a little progress, I didn't want to spend too much time on it:
> qemu-system-x86_64: -fw_cfg name=3Detc/sercon-port,string=3D0: warning: e=
xternally provided fw_cfg item names should be prefixed with "opt/"

This is an expected warning and can be ignored.

> but i guess it makes it much easier if I can copy the debug logs, so mayb=
e we should make this work, can you explain how i can get the logs more det=
ailed?

Are you getting any output to the console or just that warning?

Glenn

>=20
> Also, you never put in
> the debug log message for the read hook in cryptodisk like I asked.
>=20
> >>> yes, I somehow did not read that part, so I will do that right now.
>=20
> Glenn
>=20
> >=20
> >=20
> >=20
> >=20
> >=20
> >=20
> >=20
> > Debug logs: https://imgur.com/a/onRBSMd
> >=20
> >=20
> >=20
> > New comments below.
> >=20
> > See comments below.
> >=20
> >=20
> > Van: Glenn Washburn <development@efficientek.com>
> > Aan: brutser--- via Grub-devel <grub-devel@gnu.org>
> > Onderwerp: Re: [PATCH v3 0/3] Cryptomount detached headers
> > Datum: 03/08/2022 21:54:14 Europe/Paris
> > Cc: brutser@perso.be;
> > =C2=A0=C2=A0=C2=A0dkiper@net-space.pl;
> > =C2=A0=C2=A0=C2=A0ps@pks.im
> >=20
> > On Tue, 2 Aug 2022 22:49:27 +0200 (CEST)
> > brutser--- via Grub-devel <grub-devel@gnu.org> wrote:
> >=20
> > >=20
> > > Van: Glenn Washburn <development@efficientek.com>
> > > Aan: brutser--- via Grub-devel <grub-devel@gnu.org>
> > > Onderwerp: Re: [PATCH v3 0/3] Cryptomount detached headers
> > > Datum: 02/08/2022 20:58:17 Europe/Paris
> > > Cc: brutser@perso.be;
> > > =C2=A0=C2=A0=C2=A0dkiper@net-space.pl;
> > > =C2=A0=C2=A0=C2=A0ps@pks.im
> > >=20
> > > Hi Bruster,
> > >=20
> > > Are you able to add your responses inline like I have been doing in my
> > > replies? And not top-post, which is posting at the top.
> > >=20
> > > I will reply here, though my mail client is not really doing a great =
job to get this inline response done, sorry for that.
> >=20
> > Ok, I figured that. However, you've not responded to much of my
> > comments that I wrote inline. Perhaps you only read the first part of
> > my response and do not realize that I wrote more response further down.
> > Please look at the full email until you see my name, which indicates
> > that I am finished responding. Please respond to all of my questions,
> > otherwise it makes it difficult to help you and if you don't take the
> > time to respond to me fully I am less inclined to help. I would like to
> > get this issue sorted out, but I need you to help me debug it right now.
> >=20
> > Also, I have never built GRUB with coreboot, so I don't have a way to
> > precisely reproduce your setup anyway. And it currently does work for
> > me.
> >=20
> > Glenn
> >=20
> > >>> Comments:
> > I think I read all your comments and tried to reply as best as possible.
> >=20
> > I tried the following test to eliminate the coreboot issue >>
> >=20
> > Qemu installation:
> >=20
> > 1. Minimal Debian 11.4 installation on /dev/sda1
> > 2. git clone latest grub, make & make install, grub-install
> > 3. Reboot Debian iso >
> > =C2=A0=C2=A0=C2=A0 Expert install Debian 11.4
> > =C2=A0=C2=A0=C2=A0 Exit to Shell >
> > =C2=A0=C2=A0=C2=A0 cryptsetup luksFormat --type luks2 -q -h sha512 -s 5=
12 --pbkdf pbkdf2 --header /root/header.bin --luks2-metadata-size=3D16k --l=
uks2-keyslots-size=3D512k /dev/sda2
> > =C2=A0=C2=A0=C2=A0 cryptsetup luksOpen --header /root/header.bin /dev/s=
da2 sda2crypt
> > =C2=A0=C2=A0=C2=A0 pvcreate /dev/mapper/sda2crypt
> > =C2=A0=C2=A0=C2=A0 vgcreate testvg /dev/mapper/sda2crypt
> > =C2=A0=C2=A0=C2=A0 lvcreate -l 100%FREE -n root testvg
> > 4. Complete minimal debian 11.4 installation on encrypted lvm
> > 5. Save header to /dev/sda1
> > 6. Copy header file to target initramfs, populate crypttab, some script=
s to finish the encryption
> >=20
> > 7. Finish installation and reboot.
> > 8. Exit to Grub cmd >
> > =C2=A0=C2=A0=C2=A0 insmod luks2
> > =C2=A0=C2=A0=C2=A0 insmod lvm
> > =C2=A0=C2=A0=C2=A0 insmod cryptodisk
> > =C2=A0=C2=A0=C2=A0 cryptomount -H (hd0,msdos1)/header.bin (hd0,msdos2)
> >=20
> > result: error: no cryptodisk module can handle this device.
> >=20
> > >>> New comments:
> >=20
> > Getting closer to a solution here, I was just playing around with it an=
d suddenly I was asked passphrase when entering this line:
> > cryptomount -H (hd0,msdos1)/header.bin (hd0)
> >=20
> > or when I tried this in the coreboot setup, I changed to: cryptomount -=
H (ahci0,msdos1)/header.bin (ahci0)
> >=20
> > wrong passphrase and I get the correct error and correct passphrase and=
 I get Slot "0" opened and "ls /" is showing me: (crypto0)
> >=20
> > though it can't handle the logical volume and a simple "ls (crypto0)/" =
will give error: unknown filesystem.
> >=20
> > But why does it accept (hd0), while we clearly encrypted the 2nd partit=
ion /dev/sda2 (hd0,msdos2) ?
> >=20
> > Anyway, hope this helps.
> >=20
> >=20
> >=20
> > >=20
> > > Let me be clear on my testing environment, I was purely testing lates=
t grub as payload for coreboot, so even on qemu, I am using coreboot for BI=
OS with my compiled grub as one of the payloads.
> > > I am testing on a basic Thinkpad laptop with x86_64 architecture.
> > >=20
> > > "I'm not sure I understand why you're saying this.", I was basically =
just expressing that I was testing the functionality purely for my own setu=
p, so if you wanted me to test more general (for example without coreboot),=
 then you could say me.
> > > Not that it shouldn't work with coreboot obviously, but if other test=
ing could give more accurate results and debug logs for example, I am willi=
ng to do that, that was all.
> > >=20
> > > On Tue, 2 Aug 2022 02:26:58 +0200 (CEST)
> > > brutser--- via Grub-devel <grub-devel@gnu.org> wrote:
> > >=20
> > > >=20
> > > >=20
> > > > Glenn,
> > > >=20
> > > >=20
> > > >=20
> > > > But my testing is very limited, i only create grub payload for core=
boot and then i create the encrypted sda2 from the debian expert installer =
etc.
> > >=20
> > > I'm not sure I understand why you're saying this. Did I ask you to do
> > > something that you think you can't do because your "testing is very
> > > limited"? You've proven capable of modifying the source code to add
> > > debug log messages and successfully reproducing the issue in QEMU. Th=
at
> > > makes your testing ability not very limited in my opinion. What am I
> > > missing that you're wanting to convey here?
> > >=20
> > > Since you've reproduced the issue in QEMU and I'm assuming that you're
> > > not running coreboot in QEMU, then I conclude that coreboot is not a
> > > relevant factor here. What exactly was the QEMU commandline you used =
in
> > > getting the output you previously created? Did you ever try to get the
> > > serial output with the QEMU options I suggested previously?
> > >=20
> > > >=20
> > > > If you got suggestions with this setup, how i can do another way of=
 testing, let me know and I will do it.
> > >=20
> > > Why do you need another way of testing? As I mentioned above you can
> > > modify the source code of GRUB and run that modified GRUB in QEMU. I
> > > don't think we need another way. Were you having problems adding the
> > > debug message to cryptodisk_read_hook I suggested in my last response?
> > > I'm starting to think there is an issue in the hook mechanism, but I'd
> > > like your help in confirming that.
> > >=20
> > > >=20
> > > > Van: brutser--- via Grub-devel <grub-devel@gnu.org>
> > > > Aan: grub-devel@gnu.org
> > > > Onderwerp: Re: [PATCH v3 0/3] Cryptomount detached headers
> > > > Datum: 02/08/2022 01:47:57 Europe/Paris
> > > > Cc: brutser@perso.be;
> > > > =C2=A0=C2=A0=C2=A0dkiper@net-space.pl;
> > > > =C2=A0=C2=A0=C2=A0ps@pks.im
> > > >=20
> > > >=20
> > > >=20
> > > > Debian 11.4 for all the testing.
> > >=20
> > > Thanks for this info, but that wasn't what I was asking for. I asked
> > > for the architecture and endianness. For example, are you running on
> > > x86_64 or i386 (64-bit vs 32-bit) x86 architecture? These are always
> > > little endian. But you could be running on a MIPS architecture that c=
an
> > > be either big or little endian. I want this confirmed so I can get the
> > > full picture. I'm doubting now that this is important, but you never
> > > know.
> > >=20
> > > From your response below, I believe that the host and the target are
> > > the same machine, but are you building GRUB on that machine as well?
> > > Are you running QEMU for testing on that machine as well?
> > >=20
> > > I haven't tried to reproduce this issue locally yet due to time
> > > constraints and it may be a while before I can get to it. But we're
> > > getting close to the point where it may require me doing that.
> > >=20
> > > Glenn
> > >=20
> > > >=20
> > > > as i said, i execute shell during installation, then simply enter t=
he commands I wrote earlier:
> > > >=20
> > > >=20
> > > >=20
> > > > cryptsetup luksFormat --type luks2 -q -h sha512 -s 512 --pbkdf pbkd=
f2 --header /root/header.bin --luks2-metadata-size=3D16k --luks2-keyslots-s=
ize=3D512k /dev/sda2
> > > >=20
> > > > cryptsetup luksOpen --header /root/header.bin /dev/sda2 sda2crypt
> > > >=20
> > > > pvcreate /dev/mapper/sda2crypt
> > > >=20
> > > > vgcreate testvg /dev/mapper/sda2crypt
> > > >=20
> > > > lvcreate -L 2G -n root testvg
> > > >=20
> > > >=20
> > > >=20
> > > > - continue install debian 11.4
> > > >=20
> > > > - chroot into system
> > > >=20
> > > > - copy header
> > > >=20
> > > > - populate crypttab etc.
> > > >=20
> > > >=20
> > > >=20
> > > > this whole process works 100% fine with grub 2.04 and luks1 as i sa=
id before...
> > > >=20
> > > >=20
> > > >=20
> > > >=20
> > > >=20
> > > > Van: Glenn Washburn <development@efficientek.com>
> > > > Aan: brutser--- via Grub-devel <grub-devel@gnu.org>
> > > > Onderwerp: Re: [PATCH v3 0/3] Cryptomount detached headers
> > > > Datum: 02/08/2022 01:24:47 Europe/Paris
> > > > Cc: brutser@perso.be;
> > > > =C2=A0=C2=A0=C2=A0dkiper@net-space.pl;
> > > > =C2=A0=C2=A0=C2=A0ps@pks.im
> > > >=20
> > > > On Tue, 2 Aug 2022 00:21:09 +0200 (CEST)
> > > > brutser--- via Grub-devel <grub-devel@gnu.org> wrote:
> > > >=20
> > > > > Glenn,
> > > > >=20
> > > > >=20
> > > > >=20
> > > > > Still resorted to screenshots for the debug (with the added dprin=
tf):
> > > > >=20
> > > > >=20
> > > > >=20
> > > > > https://imgur.com/a/YkVMdBe
> > > >=20
> > > > Ok, that confirms that the luks2 module is loaded and that the scan=
 is
> > > > happening. Based on the output I think luks2_read_header must be
> > > > failing. That means that either disk reads are failing, which doesn=
't
> > > > seem like the case, the disk read hook is failing or the LUKS2 magic
> > > > bytes are not what they should be.
> > > >=20
> > > > Have you verified that after creating the volume and header file th=
at
> > > > cryptsetup/dm can open the volume successfully?
> > > >=20
> > > > What architecture and endianness is the machine you're running
> > > > cryptsetup on and what is it for the one GRUB is running on?
> > > >=20
> > > > To test the read hook, add 'grub_dprintf("luks2", "read hook
> > > > successed");' just before the last return statement in the function
> > > > cryptodisk_read_hook in grub-core/disk/cryptodisk.c.
> > > >=20
> > > > Glenn
> > > >=20
> > > > >=20
> > > > >=20
> > > > >=20
> > > > > Van: Glenn Washburn <development@efficientek.com>
> > > > > Aan: brutser--- via Grub-devel <grub-devel@gnu.org>
> > > > > Onderwerp: Re: [PATCH v3 0/3] Cryptomount detached headers
> > > > > Datum: 01/08/2022 22:50:27 Europe/Paris
> > > > > Cc: brutser@perso.be;
> > > > > =C2=A0=C2=A0=C2=A0dkiper@net-space.pl;
> > > > > =C2=A0=C2=A0=C2=A0ps@pks.im
> > > > >=20
> > > > > On Sat, 30 Jul 2022 11:54:32 +0200 (CEST)
> > > > > brutser--- via Grub-devel <grub-devel@gnu.org> wrote:
> > > > >=20
> > > > > > Glenn,
> > > > > >=20
> > > > > >=20
> > > > > >=20
> > > > > > As I had no idea how to get the debug logs from qemu, I made sc=
reenshots, find them attached. As this is probably something I am doing wro=
ng, I hope it shows from the logs.
> > > > > >=20
> > > > > > https://imgur.com/a/rAlfZ77
> > > > >=20
> > > > > Getting the output to go to serial depends on the target. For i386
> > > > > using seabios, use "-fw_cfg name=3Detc/sercon-port,string=3D0 -se=
rial
> > > > > stdio".
> > > > >=20
> > > > > Unfortunately, I'm now seeing that there are no debug log messages
> > > > > in the luks2 module that would be shown in this case. How about p=
utting
> > > > > the line 'grub_dprintf("entering luks_scan");' at the start of the
> > > > > function luks2_scan in grub-core/disk/luks2.c and then recompilin=
g and
> > > > > getting the output?
> > > > >=20
> > > > > Glenn
> > > > >=20
> > > > >=20
> > > > > >=20
> > > > > > Van: Glenn Washburn <development@efficientek.com>
> > > > > > Aan: brutser@perso.be
> > > > > > Onderwerp: Re: [PATCH v3 0/3] Cryptomount detached headers
> > > > > > Datum: 29/07/2022 21:27:48 Europe/Paris
> > > > > > Cc: grub-devel@gnu.org;
> > > > > > =C2=A0=C2=A0=C2=A0dkiper@net-space.pl;
> > > > > > =C2=A0=C2=A0=C2=A0ps@pks.im
> > > > > >=20
> > > > > > On Fri, 29 Jul 2022 20:56:18 +0200 (CEST)
> > > > > > brutser@perso.be wrote:
> > > > > >=20
> > > > > > >=20
> > > > > > > testing detached header failed:
> > > > > > >=20
> > > > > > >=20
> > > > > > >=20
> > > > > > > 1. built grub payload with following modules: ahci usb_keyboa=
rd part_msdos part_gpt at_keyboard cbfs cryptodisk luks2 lvm gcry_rijndael =
gcry_sha1 gcry_sha256 gcry_sha512
> > > > > > >=20
> > > > > > > 2. encrypt a partition: cryptsetup luksFormat --type luks2 -q=
 -h sha512 -s 512 --pbkdf pbkdf2 --header /path/to/header --luks2-metadata-=
size=3D16k --luks2-keyslots-size=3D512k /dev/sda1
> > > > > > >=20
> > > > > > > (where --luks2-metadata-size=3D16k --luks2-keyslots-size=3D51=
2k is optional, this is just to minimize header size, but I also tested wit=
hout).
> > > > > > >=20
> > > > > > > 3. from the grub cmd, i try to decrypt this partition using: =
cryptomount -H /path/to/header (ahci0,msdos1)
> > > > > > >=20
> > > > > > >=20
> > > > > > >=20
> > > > > > > 4. I also tried luks1 encryption with detached header.
> > > > > > >=20
> > > > > > >=20
> > > > > > >=20
> > > > > > > whatever I try, I always get the same error:
> > > > > > >=20
> > > > > > > "no cryptodisk module can handle this device"
> > > > > > >=20
> > > > > > >=20
> > > > > > >=20
> > > > > > > Is this feature not 100% implemented yet, I saw people alread=
y verifying the patches and would expect this to be working, so if yes, thi=
s seems like a bug.
> > > > > >=20
> > > > > > This feature should be working in all cases, and if not there m=
ay be a
> > > > > > bug. I responded to your off-list email before seeing this one.=
 I'll
> > > > > > repeat what I said there and let's continue this discussion on =
the list.
> > > > > >=20
> > > > > > I see nothing obviously wrong with what you're doing, given the
> > > > > > information above. To further debug this, would you be able to =
send a
> > > > > > log of the serial output when the GRUB envvar debug is set to "=
all"
> > > > > > while running the cryptomount command? If so, please send compr=
essed in
> > > > > > a reply to this email on the list.
> > > > > >=20
> > > > > > If you can't because of hardware issues, would you be able to r=
eplicate
> > > > > > this in QEMU and grab the serial output from there? If you can =
boot the
> > > > > > system via other means, you should be able to use the raw disks=
 (the
> > > > > > one with the LUKS volume and the other with the filesystem cont=
aining
> > > > > > the header file).
> > > > > >=20
> > > > > > Glenn
> > > > > >=20
> > > > > >=20
> > > > > > _______________________________________________
> > > > > > Grub-devel mailing list
> > > > > > Grub-devel@gnu.org
> > > > > > https://lists.gnu.org/mailman/listinfo/grub-devel
> > > > > >=20
> > > > >=20
> > > > > _______________________________________________
> > > > > Grub-devel mailing list
> > > > > Grub-devel@gnu.org
> > > > > https://lists.gnu.org/mailman/listinfo/grub-devel
> > > > >=20
> > > >=20
> > > > _______________________________________________
> > > > Grub-devel mailing list
> > > > Grub-devel@gnu.org
> > > > https://lists.gnu.org/mailman/listinfo/grub-devel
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
> >=20
>=20
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>=20

