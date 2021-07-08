Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1m1T5T-0004Hu-1b
	for mharc-grub-devel@gnu.org; Thu, 08 Jul 2021 08:25:03 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:60078)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dimitri.ledkov@canonical.com>)
 id 1m1T5Q-0004FL-W3
 for grub-devel@gnu.org; Thu, 08 Jul 2021 08:25:01 -0400
Received: from youngberry.canonical.com ([91.189.89.112]:52780)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_CBC_SHA1:128)
 (Exim 4.90_1) (envelope-from <dimitri.ledkov@canonical.com>)
 id 1m1T5J-0007qd-MR
 for grub-devel@gnu.org; Thu, 08 Jul 2021 08:25:00 -0400
Received: from mail-io1-f71.google.com ([209.85.166.71])
 by youngberry.canonical.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256 (Exim 4.93)
 (envelope-from <dimitri.ledkov@canonical.com>) id 1m1T5E-00087B-UI
 for grub-devel@gnu.org; Thu, 08 Jul 2021 12:24:49 +0000
Received: by mail-io1-f71.google.com with SMTP id
 f2-20020a6b62020000b02905094eaa65fdso3956157iog.15
 for <grub-devel@gnu.org>; Thu, 08 Jul 2021 05:24:48 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:mime-version:references:in-reply-to:from:date
 :message-id:subject:to:cc;
 bh=s1uChOiTiJxfW50h3lOvs9e8auy8qTkjwL42Q2NYlyQ=;
 b=F3ORp7s9n3Pn4N1JickoKi9zZjBc2UrcSVzrD1Jj5QhJw99+JP6XfGMujJXAlfgTzr
 QNVql6IzL33ZF9kUrv531XUPFclRMJG93q6N8P2x7CTbgwJBv+1HWPqLSLrKXhB1b9pJ
 h6yBe2AwqggH6eDGLfcgiDf5CIDOPr0wOCL2XX/WshLHukZkiAIK3OJ5IAgDibILWlCW
 qfZmjM4r2svjHRCMdDvf386BUf5+X4/PHQebTJ99m/Gx/6/fOUOoyKRCYeed22aADXFe
 TbQuxogIaJemGJvH3P4FGbls3APtP/+kL/726nvblsvDE7tOWZkXhNfCTfe4CBqzEIKi
 e+cQ==
X-Gm-Message-State: AOAM530YuT1UxsD3sK5yR+uhhdYkkUi8DjWgOgLuxt6a4RNPCU8VxGMX
 0qjfxHwoM9anDgVcj0zIonDxrteg9+gNHALAsiB3oRQTki0etNK8seVesy4oWosed25yBFafOOV
 2bZmYzqxKdF0sPUQZcIHHXkp9mwlSnduwsyt2ROaxtRwO
X-Received: by 2002:a05:6e02:1069:: with SMTP id
 q9mr693363ilj.237.1625746726077; 
 Thu, 08 Jul 2021 05:18:46 -0700 (PDT)
X-Google-Smtp-Source: ABdhPJyk07j6eTVVL6bTp88wqDTLNH+oGklmsuP6Ph//ZX4tl/BVy6RT3igGfTQ6K1IVM9pU4Ufi0cmMBbnMYZhjMTM=
X-Received: by 2002:a05:6e02:1069:: with SMTP id
 q9mr693340ilj.237.1625746725676; 
 Thu, 08 Jul 2021 05:18:45 -0700 (PDT)
MIME-Version: 1.0
References: <VI1PR08MB4477494D36C2590032C9BA6798009@VI1PR08MB4477.eurprd08.prod.outlook.com>
 <20210707131447.os4pkb6jgyevhfd6@tomti.i.net-space.pl>
 <VI1PR08MB4477E7B4FCEB1C7B1A7DF63198199@VI1PR08MB4477.eurprd08.prod.outlook.com>
 <CANBHLUiSpy0AAobdv7RvH4iRE6HkLm2fooz+GDQiFjrO39_Z3A@mail.gmail.com>
 <20210708120131.GA15135@mercury>
In-Reply-To: <20210708120131.GA15135@mercury>
From: Dimitri John Ledkov <dimitri.ledkov@canonical.com>
Date: Thu, 8 Jul 2021 13:18:34 +0100
Message-ID: <CADWks+Yc5LdBP1PVqchB5Wohn8v+BZ2hZQMb6dZrNHget_pUOQ@mail.gmail.com>
Subject: Re: UEFI Secureboot not succeeding with Grub 2.06 and later version
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Michael Chang <mchang@suse.com>,
 Sayanta Pattanayak <Sayanta.Pattanayak@arm.com>, nd <nd@arm.com>
Content-Type: multipart/alternative; boundary="00000000000014430005c69ba846"
Received-SPF: none client-ip=91.189.89.112;
 envelope-from=dimitri.ledkov@canonical.com; helo=youngberry.canonical.com
X-Spam_score_int: -68
X-Spam_score: -6.9
X-Spam_bar: ------
X-Spam_report: (-6.9 / 5.0 requ) BAYES_00=-1.9, HTML_MESSAGE=0.001,
 RCVD_IN_DNSWL_HI=-5, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
 SPF_HELO_NONE=0.001, SPF_NONE=0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.23
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 08 Jul 2021 12:25:02 -0000

--00000000000014430005c69ba846
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, 8 Jul 2021, 13:05 Michael Chang via Grub-devel, <grub-devel@gnu.org=
>
wrote:

> Hi Dimitri,
>
> On Thu, Jul 08, 2021 at 11:51:25AM +0100, Dimitri John Ledkov wrote:
> > Hi,
> >
> > The below mentioned commands are useful. Hence we need to debug this
> > further and establish further details about your setup.
>
> I think the problem here is that arm64 already uses LoadImage to verify
> the kernel image so the shim lock is not really required. IMHO the
> lockdown verifier should be relaxed for the arm platform as always will
> be a verifier (LoadImage) used to booting the kernel.
>

But UX is not nice. Many production arm64 servers and cloud instances ship
with UEFI 2011 db keys, and some shims ship revocations. If grub calls into
shim to verify a kernel and gets a reject, grub can stay up and still let
someone choose another boot option. Can grub still do that when calling
LoadImage?

Also, many shims at the moment still ship with EBS Protection turned on on
ARM64 which prevents booting with just LoadImage without first using shim
protocol to verify. Ubuntu's shim has that disabled, but not others and
upstream still do.

Indeed it would be ideal if all grub EFI platforms used LoadImage2 API
without explicit calls to shim protocol, and it would be upto shim to
install LoadImage2 API. Such that from grub's point of view it wouldn't
care if Shim or Firmware verified things. I guess it is 2.08 material.



Thanks,
> Michael
>
> >
> > 1) which keys are in DB? ( mokutil --db --list-enrolled )
> >
> > 2) which keys are used to sign grub image? ( sbverify --list grub*.efi =
)
> >
> > 3) which keys are used to sign grub image? ( sbverify --list Image )
> >
> > 4) since shim verifier was not disabled during grub mkimage build, whic=
h
> > Shim did you compile, with what toolchain, and which keys was it signed
> > with?
> >
> > 5) if you don't want to use Shim (and loose ability for users to enroll
> > their own machine owner key, and revoke grub via sbat revocation - if
> > underlying firmware can do those things i.e. secure edk2 builds), you
> must
> > create grub image with disable shim lock verifier option.
> >
> > 6) if you do not want to sbsign kernel image using secureboot keys, you
> can
> > alternative provide detached gpg signature and create grub image with a
> gpg
> > public key built-in.
> >
> > 8) maybe there is some other way to verify kernel, i.e. you could
> implement
> > a new verifier module that that use calls to a prior stage bootloader o=
r
> > firmware to verify kernel authenticity.
> >
> > 9) if you do not want to sign kernel at all in any way, you must disabl=
e
> > secureboot at either firmware level (SecureBoot variable) or
> > shim/grub/linux-only level (MokSBState see mokutil --disable-validation=
).
> > Because if firmware SecureBoot is on, and mokutil validation is on,
> loading
> > unverifiable kernels is not supported in grub 2.06 thanks to implementi=
ng
> > lockdown.
> >
> > If the kernel is expected to be verifiable and yet fails to verify plea=
se
> > provide further details. We have experienced buggy compilers, binutils,
> > sbsign tooling which would produce invalid / unverifiable signatures in
> the
> > past. Also we have seen buggy firmware that fail to verify correctly
> signed
> > binaries.
> >
> > On Thu, 8 Jul 2021, 08:05 Sayanta Pattanayak, <
> Sayanta.Pattanayak@arm.com>
> > wrote:
> >
> > > Hi Daniel,
> > >
> > > Thanks for your reply and hope you had a great vacation.
> > > We use Upstream 2.06 tagged version. Mentioning below the Build
> Commands
> > > and Console Output.
> > >
> > > >-----Original Message-----
> > > >From: Daniel Kiper <dkiper@net-space.pl>
> > > >Sent: Wednesday, July 7, 2021 6:45 PM
> > > >To: Sayanta Pattanayak <Sayanta.Pattanayak@arm.com>
> > > >Cc: grub-devel@gnu.org; nd <nd@arm.com>; javierm@redhat.com;
> > > >xnox@ubuntu.com; pjones@redhat.com; leif@nuviainc.com
> > > >Subject: Re: UEFI Secureboot not succeeding with Grub 2.06 and later
> > > version
> > > >
> > > >Hi Sayanta,
> > > >
> > > >Sorry for late reply but I am just recovering after vacation...
> > > >
> > > >CC-ing Javier, Dimitri, Peter and Leif.
> > > >
> > > >On Thu, Jul 01, 2021 at 03:23:03PM +0000, Sayanta Pattanayak wrote:
> > > >> Hi All,
> > > >> I am new to grub and UEFI secure boot and so a beginners question.
> > > >> UEFI secureboot on a Arm64 platform works fine with Grub 2.04
> version.
> > > >> The linux kernel image is authenticated and loaded. But the same
> with
> > > >> Grub 2.06 version does not progress - following error messages are
> > > >> displayed.
> > > >>
> > > >> error: shim_lock protocol not found.
> > > >> error: you need to load the kernel first.
> > > >>
> > > >> With reference of
> > > >> "https://www.mail-archive.com/help-grub@gnu.org/msg05375.html",
> > > >> created Grub image with "--disable-shim-lock" option. This change
> > > >> solved the "shim_lock" error but then the following error message
> > > >> started appearing-
> > > >>
> > > >> error: verification requested but nobody cares: /Image.
> > > >> error: you need to load the kernel first.
> > > >> Press any key to continue...
> > > >>
> > > >> A large set of patches addressing bootHole vulnerability
> > > >> (
> https://lists.gnu.org/archive/html/grub-devel/2021-03/msg00007.html)
> > > >> have been merged in the Grub 2.06 version. Does this change the wa=
y
> > > >> images are signed or is there any other change introduced that
> > > >> required UEFI secure boot to be handled differently on the platfor=
m.
> > > >>
> > > >> Request any suggestion that would help validate UEFI secure boot
> with
> > > >> Grub 2.06 and later version.
> > > >
> > > >Do you use GRUB 2.06 upstream or a Linux distribution variant? If
> upstream
> > > >could you provide us commands used to build the GRUB and console
> output
> > > >when debug is enabled, i.e. "set debug=3Dall"?
> > > >
> > >
> > >
> > > Commands used -
> > >
> > > ./autogen.sh
> > > ./configure
> > >
> STRIP=3Dgcc-arm-10.2-2020.11-x86_64-aarch64-none-linux-gnu/bin/aarch64-no=
ne-linux-gnu-strip
> > > --target=3Daarch64-none-linux-gnu --with-platform=3Defi
> --prefix=3Dgrub/output/
> > > --disable-werror
> > > Make
> > > make -j $PARALLELISM install
> > > output/bin/grub-mkimage -v -c ${GRUB_PLAT_CONFIG_FILE} -o
> > > output/grubaa64.efi -O arm64-efi -p "" part_gpt part_msdos ntfs
> ntfscomp
> > > hfsplus fat ext2 normal chain boot configfile linux help part_msdos
> > > terminal terminfo configfile lsefi search normal gettext loadenv read
> > > search_fs_file search_fs_uuid search_label
> > >
> > >
> > >
> > > Following is the console output when "--disable-shim-lock" Not used -
> > >
> > > [2J[04D[=3D3h[2J[09DPress ESCAPE for boot options ...........[Bds]Boo=
ting
> > > UEFI Non-Block Boot Device [Bds]Booting UEFI Misc Device [Bds]Booting
> UEFI
> > > Misc Device 2 Installed Fat filesystem on FE6E9318 Loading driver at
> > > 0x000F9264000 EntryPoint=3D0x000F9265000 Loading driver at 0x000F9264=
000
> > > EntryPoint=3D0x000F9265000 [0m[30m[47mWelcome to GRUB!
> > >
> > > [0m[37m[40mscript/script.c:65: free 0x81fff49d60
> > > script/script.c:65: free 0x81fff49da0
> > > script/script.c:65: free 0x81fff49de0
> > > script/script.c:65: free 0x81fff497c0
> > > script/script.c:65: free 0x81fff49820
> > > script/script.c:65: free 0x81fff49860
> > > script/script.c:65: free 0x81fff498c0
> > > script/script.c:65: free 0x81fff49920
> > > script/script.c:65: free 0x81fff49b40
> > > script/script.c:65: free 0x81fff49960
> > > script/script.c:65: free 0x81fff499a0
> > > script/script.c:65: free 0x81fff49a00
> > > script/script.c:65: free 0x81fff49a40
> > > script/script.c:65: free 0x81fff49c20
> > > script/script.c:65: free 0x81fff49c80
> > > script/script.c:65: free 0x81fff49cc0
> > > script/lexer.c:336: token 288 text [set]
> > > script/script.c:50: malloc 0x81fff49cc0
> > > script/script.c:50: malloc 0x81fff49c80
> > > script/script.c:163: arglist
> > > script/script.c:50: malloc 0x81fff49c20
> > > script/lexer.c:336: token 289 text [term=3D]
> > > script/script.c:50: malloc 0x81fff49a40
> > > script/script.c:50: malloc 0x81fff49a00
> > > script/lexer.c:336: token 289 text [vt100]
> > > script/script.c:50: malloc 0x81fff499a0
> > > script/script.c:50: malloc 0x81fff49960
> > > script/lexer.c:336: token 289 text []
> > > script/script.c:50: malloc 0x81fff49900
> > > script/script.c:50: malloc 0x81fff498c0
> > > script/script.c:163: arglist
> > > script/script.c:50: malloc 0x81fff49860
> > > script/lexer.c:336: token 259 text []
> > > script/script.c:50: malloc 0x81fff49800
> > > script/script.c:50: malloc 0x81fff497c0
> > > script/script.c:198: cmdline
> > > script/script.c:50: malloc 0x81fff49760
> > > script/lexer.c:336: token 0 text []
> > > script/script.c:50: malloc 0x81fff49de0
> > > script/script.c:50: malloc 0x81fff49da0
> > > script/script.c:294: append command
> > > script/script.c:50: malloc 0x81fff49d60
> > > kern/verifiers.c:212: string: set term=3Dvt100, type: 2
> > > script/script.c:65: free 0x81fff49d60
> > > script/script.c:65: free 0x81fff49da0
> > > ...
> > >
> > > script/script.c:294: append command
> > > script/script.c:50: malloc 0x81fff49d60
> > > kern/verifiers.c:212: string: set timeout=3D1, type: 2
> > > script/script.c:65: free 0x81fff49d60
> > > ...
> > >
> > > script/script.c:65: free 0x81fff49cc0
> > > script/lexer.c:336: token 288 text [search]
> > > script/script.c:50: malloc 0x81fff49de0
> > > script/script.c:50: malloc 0x81fff49c60
> > > script/script.c:163: arglist
> > > script/script.c:50: malloc 0x81fff49c00
> > > script/lexer.c:336: token 289 text [--set=3Droot]
> > > script/script.c:50: malloc 0x81fff49a20
> > > script/script.c:50: malloc 0x81fff499e0
> > > script/script.c:163: arglist
> > > script/script.c:50: malloc 0x81fff49980
> > > script/lexer.c:336: token 289 text [--fs-uuid]
> > > script/script.c:50: malloc 0x81fff49920
> > > script/script.c:50: malloc 0x81fff498e0
> > > script/script.c:163: arglist
> > > script/script.c:50: malloc 0x81fff49880
> > > script/lexer.c:336: token 289 text
> [535add81-5875-4b4a-b44a-464aee5f5cbd]
> > > script/script.c:50: malloc 0x81fff496e0
> > > script/script.c:50: malloc 0x81fff49680
> > > script/script.c:163: arglist
> > > script/script.c:50: malloc 0x81fff49620
> > > script/lexer.c:336: token 259 text []
> > > script/script.c:50: malloc 0x81fff495c0
> > > script/script.c:50: malloc 0x81fff49580
> > > script/script.c:198: cmdline
> > > script/script.c:50: malloc 0x81fff49520
> > > script/lexer.c:336: token 0 text []
> > > script/script.c:50: malloc 0x81fff49d80
> > > script/script.c:50: malloc 0x81fff49d40
> > > script/script.c:294: append command
> > > script/script.c:50: malloc 0x81fff49d00
> > > kern/verifiers.c:212: string: search --set=3Droot --fs-uuid
> > > 535add81-5875-4b4a-b44a-464aee5f5cbd, type: 2
> > > disk/efi/efidisk.c:413: iterating hd0
> > > kern/disk.c:196: Opening `hd0'...
> > > disk/efi/efidisk.c:482: opening hd0
> > > disk/efi/efidisk.c:511: m =3D 0xfe6e8dc0, last block =3D 6efff, block=
 size
> =3D
> > > 200, io align =3D 0
> > > disk/efi/efidisk.c:531: opening hd0 succeeded
> > > kern/fs.c:56: Detecting ext2...
> > > kern/fs.c:78: ext2 detection failed.
> > > kern/fs.c:56: Detecting fat...
> > > kern/fs.c:78: fat detection failed.
> > > kern/fs.c:56: Detecting hfsplus...
> > > kern/fs.c:78: hfsplus detection failed.
> > > kern/fs.c:56: Detecting ntfs...
> > > kern/fs.c:78: ntfs detection failed.
> > > kern/disk.c:295: Closing `hd0'.
> > > disk/efi/efidisk.c:540: closing hd0
> > > kern/disk.c:196: Opening `hd0'...
> > > disk/efi/efidisk.c:482: opening hd0
> > > disk/efi/efidisk.c:511: m =3D 0xfe6e8dc0, last block =3D 6efff, block=
 size
> =3D
> > > 200, io align =3D 0
> > > disk/efi/efidisk.c:531: opening hd0 succeeded
> > > partmap/gpt.c:93: Read a valid GPT header
> > > partmap/gpt.c:115: GPT entry 0: start=3D2048, length=3D40959
> > > partmap/msdos.c:184: partition 0: flag 0x0, type 0x0, start 0x0, len
> 0x0
> > > partmap/msdos.c:184: partition 1: flag 0x0, type 0x0, start 0x0, len
> 0x0
> > > partmap/msdos.c:184: partition 2: flag 0x0, type 0x0, start 0x0, len
> 0x0
> > > partmap/msdos.c:184: partition 3: flag 0x0, type 0x0, start 0x0, len
> 0x0
> > > partmap/gpt.c:115: GPT entry 1: start=3D43008, length=3D409599
> > > disk/efi/efidisk.c:593: reading 0x40 sectors at the sector 0xa800 fro=
m
> hd0
> > > kern/disk.c:295: Closing `hd0'.
> > > disk/efi/efidisk.c:540: closing hd0
> > > kern/disk.c:196: Opening `hd0,gpt2'...
> > > disk/efi/efidisk.c:482: opening hd0
> > > disk/efi/efidisk.c:511: m =3D 0xfe6e8dc0, last block =3D 6efff, block=
 size
> =3D
> > > 200, io align =3D 0
> > > disk/efi/efidisk.c:531: opening hd0 succeeded
> > > partmap/gpt.c:93: Read a valid GPT header
> > > partmap/gpt.c:115: GPT entry 0: start=3D2048, length=3D40959
> > > partmap/gpt.c:115: GPT entry 1: start=3D43008, length=3D409599
> > > kern/fs.c:56: Detecting ext2...
> > > disk/efi/efidisk.c:593: reading 0x40 sectors at the sector 0xaa00 fro=
m
> hd0
> > > disk/efi/efidisk.c:593: reading 0x40 sectors at the sector 0xac00 fro=
m
> hd0
> > > kern/disk.c:295: Closing `hd0'.
> > > disk/efi/efidisk.c:540: closing hd0
> > > script/script.c:65: free 0x81fff49d00
> > > script/script.c:65: free 0x81fff49d40
> > > ...
> > >
> > > script/script.c:65: free 0x81fff49de0
> > > script/lexer.c:336: token 259 text []
> > > script/script.c:50: malloc 0x81fff49cc0
> > > script/script.c:50: malloc 0x81fff49c80
> > > script/lexer.c:336: token 0 text []
> > > script/script.c:50: malloc 0x81fff49de0
> > > script/script.c:50: malloc 0x81fff49da0
> > > script/script.c:65: free 0x81fff49da0
> > > script/script.c:65: free 0x81fff49de0
> > > script/script.c:65: free 0x81fff49c80
> > > script/script.c:65: free 0x81fff49cc0
> > > script/lexer.c:336: token 288 text [menuentry]
> > > script/script.c:50: malloc 0x81fff49cc0
> > > script/script.c:50: malloc 0x81fff49c80
> > > script/script.c:163: arglist
> > > script/script.c:50: malloc 0x81fff49c20
> > > script/lexer.c:336: token 289 text []
> > > script/script.c:50: malloc 0x81fff49a40
> > > script/script.c:50: malloc 0x81fff49a00
> > > script/lexer.c:336: token 289 text [SGI-575 BusyBox]
> > > script/script.c:50: malloc 0x81fff499a0
> > > script/script.c:50: malloc 0x81fff49960
> > > script/lexer.c:336: token 289 text []
> > > script/script.c:50: malloc 0x81fff49900
> > > script/script.c:50: malloc 0x81fff498c0
> > > script/script.c:163: arglist
> > > script/script.c:50: malloc 0x81fff49860
> > > script/lexer.c:336: token 266 text [{]
> > > script/script.c:50: malloc 0x81fff49800
> > > script/script.c:50: malloc 0x81fff497c0
> > > script/lexer.c:336: token 259 text []
> > > script/script.c:50: malloc 0x81fff49640
> > > script/script.c:50: malloc 0x81fff49600
> > > script/lexer.c:336: token 288 text [linux]
> > > script/script.c:50: malloc 0x81fff494e0
> > > script/script.c:50: malloc 0x81fff494a0
> > > script/script.c:163: arglist
> > > script/script.c:50: malloc 0x81fff49440
> > > script/lexer.c:336: token 289 text [/Image]
> > > script/script.c:50: malloc 0x81fff49320
> > > script/script.c:50: malloc 0x81fff492e0
> > > script/script.c:163: arglist
> > > script/script.c:50: malloc 0x81fff49280
> > > script/lexer.c:336: token 289 text [acpi=3Dforce]
> > > script/script.c:50: malloc 0x81fff49220
> > > script/script.c:50: malloc 0x81fff491e0
> > > script/script.c:163: arglist
> > > script/script.c:50: malloc 0x81fff49180
> > > script/lexer.c:336: token 289 text [console=3DttyAMA0,115200]
> > > script/script.c:50: malloc 0x81fff49120
> > > script/script.c:50: malloc 0x81fff490c0
> > > script/script.c:163: arglist
> > > script/script.c:50: malloc 0x81fff49060
> > > script/lexer.c:336: token 289 text [ip=3Ddhcp]
> > > script/script.c:50: malloc 0x81fff49000
> > > script/script.c:50: malloc 0x81fff48fc0
> > > script/script.c:163: arglist
> > > script/script.c:50: malloc 0x81fff48f60
> > > script/lexer.c:336: token 289 text
> > > [root=3DPARTUUID=3D9c53a91b-e182-4ff1-aeac-6ee2c432ae94]
> > > script/script.c:50: malloc 0x81fff48da0
> > > script/script.c:50: malloc 0x81fff48d20
> > > script/script.c:163: arglist
> > > script/script.c:50: malloc 0x81fff48cc0
> > > script/lexer.c:336: token 288 text [rootwait]
> > > script/script.c:50: malloc 0x81fff48c60
> > > script/script.c:50: malloc 0x81fff48c20
> > > script/script.c:163: arglist
> > > script/script.c:50: malloc 0x81fff48bc0
> > > script/lexer.c:336: token 288 text [verbose]
> > > script/script.c:50: malloc 0x81fff48b60
> > > script/script.c:50: malloc 0x81fff48b20
> > > script/script.c:163: arglist
> > > script/script.c:50: malloc 0x81fff48ac0
> > > script/lexer.c:336: token 288 text [debug]
> > > script/script.c:50: malloc 0x81fff48a60
> > > script/script.c:50: malloc 0x81fff48a20
> > > script/script.c:163: arglist
> > > script/script.c:50: malloc 0x81fff489c0
> > > script/lexer.c:336: token 259 text []
> > > script/script.c:50: malloc 0x81fff48960
> > > script/script.c:50: malloc 0x81fff48920
> > > script/script.c:198: cmdline
> > > script/script.c:50: malloc 0x81fff488c0
> > > script/script.c:294: append command
> > > script/script.c:50: malloc 0x81fff48880
> > > script/lexer.c:336: token 288 text [initrd]
> > > script/script.c:50: malloc 0x81fff48720
> > > script/script.c:50: malloc 0x81fff486e0
> > > script/script.c:163: arglist
> > > script/script.c:50: malloc 0x81fff48680
> > > script/lexer.c:336: token 289 text [/ramdisk-busybox.img]
> > > script/script.c:50: malloc 0x81fff48620
> > > script/script.c:50: malloc 0x81fff485c0
> > > script/script.c:163: arglist
> > > script/script.c:50: malloc 0x81fff48560
> > > script/lexer.c:336: token 259 text []
> > > script/script.c:50: malloc 0x81fff48500
> > > script/script.c:50: malloc 0x81fff484c0
> > > script/script.c:198: cmdline
> > > script/script.c:50: malloc 0x81fff48460
> > > script/script.c:294: append command
> > > script/lexer.c:336: token 267 text [}]
> > > script/script.c:50: malloc 0x81fff48300
> > > script/script.c:50: malloc 0x81fff482c0
> > > script/script.c:50: malloc 0x81fff481e0
> > > script/script.c:50: malloc 0x81fff49760
> > > script/script.c:50: malloc 0x81fff48100
> > > script/script.c:163: arglist
> > > script/script.c:50: malloc 0x81fff48040
> > > script/script.c:198: cmdline
> > > script/script.c:50: malloc 0x81fff47fe0
> > > script/lexer.c:336: token 259 text []
> > > script/script.c:50: malloc 0x81fff47f80
> > > script/script.c:50: malloc 0x81fff47f40
> > > script/lexer.c:336: token 0 text []
> > > script/script.c:50: malloc 0x81fff48400
> > > script/script.c:50: malloc 0x81fff483c0
> > > script/script.c:294: append command
> > > script/script.c:50: malloc 0x81fff47f00
> > > kern/verifiers.c:212: string: menuentry SGI-575 BusyBox {
> > >         linux /Image acpi=3Dforce console=3DttyAMA0,115200 ip=3Ddhcp
> > > root=3DPARTUUID=3D9c53a91b-e182-4ff1-aeac-6ee2c432ae94 rootwait verbo=
se
> debug
> > >         initrd /ramdisk-busybox.img
> > > }, type: 2
> > > script/script.c:65: free 0x81fff47f00
> > > script/script.c:65: free 0x81fff483c0
> > > script/script.c:65: free 0x81fff48400
> > > script/script.c:65: free 0x81fff47f40
> > > ...
> > >
> > > script/script.c:65: free 0x81fff49440
> > > script/script.c:65: free 0x81fff494a0
> > > script/script.c:65: free 0x81fff494e0
> > > script/script.c:65: free 0x81fff49600
> > > script/script.c:65: free 0x81fff49640
> > > kern/disk.c:295: Closing `hd0'.
> > > disk/efi/efidisk.c:540: closing hd0
> > > [0m[30m[40m[2J[01;01H[0m[37m[40m[02;30HGNU GRUB  version 2.11
> > >
> > >
> [01C/--------------------------------------------------------------------=
--------\[05;02H|[76C|[06;02H|[76C|[07;02H|[76C|[08;02H|[76C|[09;02H|[76C|[=
10;02H|[76C|[11;02H|[76C|[12;02H|[76C|[13;02H|[76C|[14;02H|[76C|[15;02H|[76=
C|[16;02H|[76C|[17;02H|[76C|[18;02H\---------------------------------------=
-------------------------------------/[19;02H[20;02H
> > >    Use the ^ and v keys to select which entry is highlighted.
> > >       Press enter to boot the selected OS, `e' to edit the commands
> > >       before booting or `c' for a command-line.
> > >  [05;80H
> > > [0m[30m[47m[05;03H*SGI-575 BusyBox
> > >                     [0m[37m[40m[01D[06;03H
> > >                                           [01D[07;03H
> > >                                                       [01D[08;03H
> > >
> > > [01D[09;03H
> > >             [01D[10;03H
> > >                         [01D[11;03H
> > >                                     [01D[12;03H
> > >                                                 [01D[13;03H
> > >                                                             [01D[14;0=
3H
> > >
> > > [01D[15;03H
> > >             [01D[16;03H
> > >                         [01D[17;03H
> > >                                     [01D[02C
> > > [05;78H[23;01H   The highlighted entry will be executed automatically
> in
> > > 1s.                 [05;78H[23;01H   The highlighted entry will be
> executed
> > > automatically in 0s.
>  [05;78H[0m[30m[40m[2J[01;01H[0m[37m[40m
> > >   Booting `SGI-575 BusyBox'
> > >
> > > script/lexer.c:336: token 288 text [setparams]
> > > script/script.c:50: malloc 0x81fff4a6a0
> > > script/script.c:50: malloc 0x81fff4a660
> > > script/script.c:163: arglist
> > > script/script.c:50: malloc 0x81fff4a600
> > > script/lexer.c:336: token 289 text []
> > > script/script.c:50: malloc 0x81fff4a420
> > > script/script.c:50: malloc 0x81fff4a3e0
> > > script/lexer.c:336: token 289 text [SGI-575 BusyBox]
> > > script/script.c:50: malloc 0x81fff4a380
> > > script/script.c:50: malloc 0x81fff4a340
> > > script/lexer.c:336: token 289 text []
> > > script/script.c:50: malloc 0x81fff4a2e0
> > > script/script.c:50: malloc 0x81fff4a2a0
> > > script/script.c:163: arglist
> > > script/script.c:50: malloc 0x81fff4a240
> > > script/lexer.c:336: token 259 text []
> > > script/script.c:50: malloc 0x81fff4a1e0
> > > script/script.c:50: malloc 0x81fff4a1a0
> > > script/script.c:198: cmdline
> > > script/script.c:50: malloc 0x81fff4a140
> > > script/lexer.c:336: token 0 text []
> > > script/script.c:50: malloc 0x81fff4a7c0
> > > script/script.c:50: malloc 0x81fff4a780
> > > script/script.c:294: append command
> > > script/script.c:50: malloc 0x81fff4a740
> > > kern/verifiers.c:212: string: setparams SGI-575 BusyBox, type: 2
> > > script/script.c:65: free 0x81fff4a740
> > > script/script.c:65: free 0x81fff4a780
> > > ...
> > >
> > > script/script.c:65: free 0x81fff4a660
> > > script/script.c:65: free 0x81fff4a6a0
> > > script/lexer.c:336: token 288 text [linux]
> > > script/script.c:50: malloc 0x81fff4a7c0
> > > script/script.c:50: malloc 0x81fff4a5c0
> > > script/script.c:163: arglist
> > > script/script.c:50: malloc 0x81fff4a560
> > > script/lexer.c:336: token 289 text [/Image]
> > > script/script.c:50: malloc 0x81fff4a380
> > > script/script.c:50: malloc 0x81fff4a340
> > > script/script.c:163: arglist
> > > script/script.c:50: malloc 0x81fff4a2e0
> > > script/lexer.c:336: token 289 text [acpi=3Dforce]
> > > script/script.c:50: malloc 0x81fff4a280
> > > script/script.c:50: malloc 0x81fff4a240
> > > script/script.c:163: arglist
> > > script/script.c:50: malloc 0x81fff4a1e0
> > > script/lexer.c:336: token 289 text [console=3DttyAMA0,115200]
> > > script/script.c:50: malloc 0x81fff4a180
> > > script/script.c:50: malloc 0x81fff4a120
> > > script/script.c:163: arglist
> > > script/script.c:50: malloc 0x81fff4a0c0
> > > script/lexer.c:336: token 289 text [ip=3Ddhcp]
> > > script/script.c:50: malloc 0x81fff4a060
> > > script/script.c:50: malloc 0x81fff4a020
> > > script/script.c:163: arglist
> > > script/script.c:50: malloc 0x81fff49fc0
> > > script/lexer.c:336: token 289 text
> > > [root=3DPARTUUID=3D9c53a91b-e182-4ff1-aeac-6ee2c432ae94]
> > > script/script.c:50: malloc 0x81fff49d00
> > > script/script.c:50: malloc 0x81fff49c80
> > > script/script.c:163: arglist
> > > script/script.c:50: malloc 0x81fff49c20
> > > script/lexer.c:336: token 288 text [rootwait]
> > > script/script.c:50: malloc 0x81fff49bc0
> > > script/script.c:50: malloc 0x81fff49b80
> > > script/script.c:163: arglist
> > > script/script.c:50: malloc 0x81fff49b20
> > > script/lexer.c:336: token 288 text [verbose]
> > > script/script.c:50: malloc 0x81fff49ac0
> > > script/script.c:50: malloc 0x81fff49a80
> > > script/script.c:163: arglist
> > > script/script.c:50: malloc 0x81fff49a20
> > > script/lexer.c:336: token 288 text [debug]
> > > script/script.c:50: malloc 0x81fff499c0
> > > script/script.c:50: malloc 0x81fff49980
> > > script/script.c:163: arglist
> > > script/script.c:50: malloc 0x81fff49920
> > > script/lexer.c:336: token 259 text []
> > > script/script.c:50: malloc 0x81fff498c0
> > > script/script.c:50: malloc 0x81fff49880
> > > script/script.c:198: cmdline
> > > script/script.c:50: malloc 0x81fff49820
> > > script/lexer.c:336: token 0 text []
> > > script/script.c:50: malloc 0x81fff4a760
> > > script/script.c:50: malloc 0x81fff4a720
> > > script/script.c:294: append command
> > > script/script.c:50: malloc 0x81fff4a6e0
> > > kern/verifiers.c:212: string: linux /Image acpi=3Dforce
> > > console=3DttyAMA0,115200 ip=3Ddhcp
> > > root=3DPARTUUID=3D9c53a91b-e182-4ff1-aeac-6ee2c432ae94 rootwait verbo=
se
> debug,
> > > type: 2
> > > kern/disk.c:196: Opening `hd0,gpt2'...
> > > disk/efi/efidisk.c:482: opening hd0
> > > disk/efi/efidisk.c:511: m =3D 0xfe6e8dc0, last block =3D 6efff, block=
 size
> =3D
> > > 200, io align =3D 0
> > > disk/efi/efidisk.c:531: opening hd0 succeeded
> > > partmap/gpt.c:93: Read a valid GPT header
> > > partmap/gpt.c:115: GPT entry 0: start=3D2048, length=3D40959
> > > partmap/gpt.c:115: GPT entry 1: start=3D43008, length=3D409599
> > > kern/fs.c:56: Detecting ext2...
> > > kern/verifiers.c:88: file: /Image type: 3
> > > disk/efi/efidisk.c:593: reading 0x40 sectors at the sector 0xcc40 fro=
m
> hd0
> > > disk/efi/efidisk.c:593: reading 0x40 sectors at the sector 0xcc80 fro=
m
> hd0
> > > disk/efi/efidisk.c:593: reading 0x40 sectors at the sector 0xccc0 fro=
m
> hd0
> > > disk/efi/efidisk.c:593: reading 0x40 sectors at the sector 0xcd00 fro=
m
> hd0
> > > disk/efi/efidisk.c:593: reading 0x40 sectors at the sector 0xcd40 fro=
m
> hd0
> > > ...
> > >
> > > disk/efi/efidisk.c:593: reading 0x40 sectors at the sector 0x1db80
> from hd0
> > > disk/efi/efidisk.c:593: reading 0x40 sectors at the sector 0x1dbc0
> from hd0
> > > disk/efi/efidisk.c:593: reading 0x40 sectors at the sector 0x1dc00
> from hd0
> > > disk/efi/efidisk.c:593: reading 0x40 sectors at the sector 0x1dc40
> from hd0
> > > disk/efi/efidisk.c:593: reading 0x40 sectors at the sector 0x1dc80
> from hd0
> > > disk/efi/efidisk.c:593: reading 0x40 sectors at the sector 0x1dcc0
> from hd0
> > > disk/efi/efidisk.c:593: reading 0x40 sectors at the sector 0x1dd00
> from hd0
> > > kern/disk.c:295: Closing `hd0'.
> > > disk/efi/efidisk.c:540: closing hd0
> > > error: shim_lock protocol not found.
> > > script/script.c:65: free 0x81fff4a6e0
> > > script/script.c:65: free 0x81fff4a720
> > > script/script.c:65: free 0x81fff4a760
> > > script/script.c:65: free 0x81fff49820
> > > ...
> > >
> > > script/script.c:65: free 0x81fff4a560
> > > script/script.c:65: free 0x81fff4a5c0
> > > script/script.c:65: free 0x81fff4a7c0
> > > script/lexer.c:336: token 288 text [initrd]
> > > script/script.c:50: malloc 0x81fff4a660
> > > script/script.c:50: malloc 0x81fff4a620
> > > script/script.c:163: arglist
> > > script/script.c:50: malloc 0x81fff4a5c0
> > > script/lexer.c:336: token 289 text [/ramdisk-busybox.img]
> > > script/script.c:50: malloc 0x81fff4a3e0
> > > script/script.c:50: malloc 0x81fff4a380
> > > script/script.c:163: arglist
> > > script/script.c:50: malloc 0x81fff4a320
> > > script/lexer.c:336: token 259 text []
> > > script/script.c:50: malloc 0x81fff4a2c0
> > > script/script.c:50: malloc 0x81fff4a280
> > > script/script.c:198: cmdline
> > > script/script.c:50: malloc 0x81fff4a220
> > > script/lexer.c:336: token 0 text []
> > > script/script.c:50: malloc 0x81fff4a780
> > > script/script.c:50: malloc 0x81fff4a740
> > > script/script.c:294: append command
> > > script/script.c:50: malloc 0x81fff4a700
> > > kern/verifiers.c:212: string: initrd /ramdisk-busybox.img, type: 2
> > > error: you need to load the kernel first.
> > > script/script.c:65: free 0x81fff4a700
> > > script/script.c:65: free 0x81fff4a740
> > > script/script.c:65: free 0x81fff4a780
> > > ...
> > >
> > > script/script.c:65: free 0x81fff4a660
> > > script/lexer.c:336: token 259 text []
> > > script/script.c:50: malloc 0x81fff4a6a0
> > > script/script.c:50: malloc 0x81fff4a660
> > > script/lexer.c:336: token 0 text []
> > > script/script.c:50: malloc 0x81fff4a7c0
> > > script/script.c:50: malloc 0x81fff4a780
> > > script/script.c:65: free 0x81fff4a780
> > > script/script.c:65: free 0x81fff4a7c0
> > > script/script.c:65: free 0x81fff4a660
> > > script/script.c:65: free 0x81fff4a6a0
> > >
> > > Press any key to continue...
> > >
> > > >Daniel
> > >
> > > Thanks,
> > > Sayanta
> > >
>
> > _______________________________________________
> > Grub-devel mailing list
> > Grub-devel@gnu.org
> > https://lists.gnu.org/mailman/listinfo/grub-devel
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--00000000000014430005c69ba846
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto"><div><br><br><div class=3D"gmail_quote"><div dir=3D"ltr" =
class=3D"gmail_attr">On Thu, 8 Jul 2021, 13:05 Michael Chang via Grub-devel=
, &lt;<a href=3D"mailto:grub-devel@gnu.org" target=3D"_blank" rel=3D"norefe=
rrer">grub-devel@gnu.org</a>&gt; wrote:<br></div><blockquote class=3D"gmail=
_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:=
1ex">Hi Dimitri,<br>
<br>
On Thu, Jul 08, 2021 at 11:51:25AM +0100, Dimitri John Ledkov wrote:<br>
&gt; Hi,<br>
&gt; <br>
&gt; The below mentioned commands are useful. Hence we need to debug this<b=
r>
&gt; further and establish further details about your setup.<br>
<br>
I think the problem here is that arm64 already uses LoadImage to verify<br>
the kernel image so the shim lock is not really required. IMHO the<br>
lockdown verifier should be relaxed for the arm platform as always will<br>
be a verifier (LoadImage) used to booting the kernel.<br></blockquote></div=
></div><div dir=3D"auto"><br></div><div dir=3D"auto">But UX is not nice. Ma=
ny production arm64 servers and cloud instances ship with UEFI 2011 db keys=
, and some shims ship revocations. If grub calls into shim to verify a kern=
el and gets a reject, grub can stay up and still let someone choose another=
 boot option. Can grub still do that when calling LoadImage?</div><div dir=
=3D"auto"><br></div><div dir=3D"auto">Also, many shims at the moment still =
ship with EBS Protection turned on on ARM64 which prevents booting with jus=
t LoadImage without first using shim protocol to verify. Ubuntu&#39;s shim =
has that disabled, but not others and upstream still do.</div><div dir=3D"a=
uto"><br></div><div dir=3D"auto">Indeed it would be ideal if all grub EFI p=
latforms used LoadImage2 API without explicit calls to shim protocol, and i=
t would be upto shim to install LoadImage2 API. Such that from grub&#39;s p=
oint of view it wouldn&#39;t care if Shim or Firmware verified things. I gu=
ess it is 2.08 material.</div><div dir=3D"auto"><br></div><div dir=3D"auto"=
><br></div><div dir=3D"auto"><br></div><div dir=3D"auto"><div class=3D"gmai=
l_quote"><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;borde=
r-left:1px #ccc solid;padding-left:1ex">
Thanks,<br>
Michael<br>
<br>
&gt; <br>
&gt; 1) which keys are in DB? ( mokutil --db --list-enrolled )<br>
&gt; <br>
&gt; 2) which keys are used to sign grub image? ( sbverify --list grub*.efi=
 )<br>
&gt; <br>
&gt; 3) which keys are used to sign grub image? ( sbverify --list Image )<b=
r>
&gt; <br>
&gt; 4) since shim verifier was not disabled during grub mkimage build, whi=
ch<br>
&gt; Shim did you compile, with what toolchain, and which keys was it signe=
d<br>
&gt; with?<br>
&gt; <br>
&gt; 5) if you don&#39;t want to use Shim (and loose ability for users to e=
nroll<br>
&gt; their own machine owner key, and revoke grub via sbat revocation - if<=
br>
&gt; underlying firmware can do those things i.e. secure edk2 builds), you =
must<br>
&gt; create grub image with disable shim lock verifier option.<br>
&gt; <br>
&gt; 6) if you do not want to sbsign kernel image using secureboot keys, yo=
u can<br>
&gt; alternative provide detached gpg signature and create grub image with =
a gpg<br>
&gt; public key built-in.<br>
&gt; <br>
&gt; 8) maybe there is some other way to verify kernel, i.e. you could impl=
ement<br>
&gt; a new verifier module that that use calls to a prior stage bootloader =
or<br>
&gt; firmware to verify kernel authenticity.<br>
&gt; <br>
&gt; 9) if you do not want to sign kernel at all in any way, you must disab=
le<br>
&gt; secureboot at either firmware level (SecureBoot variable) or<br>
&gt; shim/grub/linux-only level (MokSBState see mokutil --disable-validatio=
n).<br>
&gt; Because if firmware SecureBoot is on, and mokutil validation is on, lo=
ading<br>
&gt; unverifiable kernels is not supported in grub 2.06 thanks to implement=
ing<br>
&gt; lockdown.<br>
&gt; <br>
&gt; If the kernel is expected to be verifiable and yet fails to verify ple=
ase<br>
&gt; provide further details. We have experienced buggy compilers, binutils=
,<br>
&gt; sbsign tooling which would produce invalid / unverifiable signatures i=
n the<br>
&gt; past. Also we have seen buggy firmware that fail to verify correctly s=
igned<br>
&gt; binaries.<br>
&gt; <br>
&gt; On Thu, 8 Jul 2021, 08:05 Sayanta Pattanayak, &lt;<a href=3D"mailto:Sa=
yanta.Pattanayak@arm.com" rel=3D"noreferrer noreferrer" target=3D"_blank">S=
ayanta.Pattanayak@arm.com</a>&gt;<br>
&gt; wrote:<br>
&gt; <br>
&gt; &gt; Hi Daniel,<br>
&gt; &gt;<br>
&gt; &gt; Thanks for your reply and hope you had a great vacation.<br>
&gt; &gt; We use Upstream 2.06 tagged version. Mentioning below the Build C=
ommands<br>
&gt; &gt; and Console Output.<br>
&gt; &gt;<br>
&gt; &gt; &gt;-----Original Message-----<br>
&gt; &gt; &gt;From: Daniel Kiper &lt;<a href=3D"mailto:dkiper@net-space.pl"=
 rel=3D"noreferrer noreferrer" target=3D"_blank">dkiper@net-space.pl</a>&gt=
;<br>
&gt; &gt; &gt;Sent: Wednesday, July 7, 2021 6:45 PM<br>
&gt; &gt; &gt;To: Sayanta Pattanayak &lt;<a href=3D"mailto:Sayanta.Pattanay=
ak@arm.com" rel=3D"noreferrer noreferrer" target=3D"_blank">Sayanta.Pattana=
yak@arm.com</a>&gt;<br>
&gt; &gt; &gt;Cc: <a href=3D"mailto:grub-devel@gnu.org" rel=3D"noreferrer n=
oreferrer" target=3D"_blank">grub-devel@gnu.org</a>; nd &lt;<a href=3D"mail=
to:nd@arm.com" rel=3D"noreferrer noreferrer" target=3D"_blank">nd@arm.com</=
a>&gt;; <a href=3D"mailto:javierm@redhat.com" rel=3D"noreferrer noreferrer"=
 target=3D"_blank">javierm@redhat.com</a>;<br>
&gt; &gt; &gt;<a href=3D"mailto:xnox@ubuntu.com" rel=3D"noreferrer noreferr=
er" target=3D"_blank">xnox@ubuntu.com</a>; <a href=3D"mailto:pjones@redhat.=
com" rel=3D"noreferrer noreferrer" target=3D"_blank">pjones@redhat.com</a>;=
 <a href=3D"mailto:leif@nuviainc.com" rel=3D"noreferrer noreferrer" target=
=3D"_blank">leif@nuviainc.com</a><br>
&gt; &gt; &gt;Subject: Re: UEFI Secureboot not succeeding with Grub 2.06 an=
d later<br>
&gt; &gt; version<br>
&gt; &gt; &gt;<br>
&gt; &gt; &gt;Hi Sayanta,<br>
&gt; &gt; &gt;<br>
&gt; &gt; &gt;Sorry for late reply but I am just recovering after vacation.=
..<br>
&gt; &gt; &gt;<br>
&gt; &gt; &gt;CC-ing Javier, Dimitri, Peter and Leif.<br>
&gt; &gt; &gt;<br>
&gt; &gt; &gt;On Thu, Jul 01, 2021 at 03:23:03PM +0000, Sayanta Pattanayak =
wrote:<br>
&gt; &gt; &gt;&gt; Hi All,<br>
&gt; &gt; &gt;&gt; I am new to grub and UEFI secure boot and so a beginners=
 question.<br>
&gt; &gt; &gt;&gt; UEFI secureboot on a Arm64 platform works fine with Grub=
 2.04 version.<br>
&gt; &gt; &gt;&gt; The linux kernel image is authenticated and loaded. But =
the same with<br>
&gt; &gt; &gt;&gt; Grub 2.06 version does not progress - following error me=
ssages are<br>
&gt; &gt; &gt;&gt; displayed.<br>
&gt; &gt; &gt;&gt;<br>
&gt; &gt; &gt;&gt; error: shim_lock protocol not found.<br>
&gt; &gt; &gt;&gt; error: you need to load the kernel first.<br>
&gt; &gt; &gt;&gt;<br>
&gt; &gt; &gt;&gt; With reference of<br>
&gt; &gt; &gt;&gt; &quot;<a href=3D"https://www.mail-archive.com/help-grub@=
gnu.org/msg05375.html" rel=3D"noreferrer noreferrer noreferrer" target=3D"_=
blank">https://www.mail-archive.com/help-grub@gnu.org/msg05375.html</a>&quo=
t;,<br>
&gt; &gt; &gt;&gt; created Grub image with &quot;--disable-shim-lock&quot; =
option. This change<br>
&gt; &gt; &gt;&gt; solved the &quot;shim_lock&quot; error but then the foll=
owing error message<br>
&gt; &gt; &gt;&gt; started appearing-<br>
&gt; &gt; &gt;&gt;<br>
&gt; &gt; &gt;&gt; error: verification requested but nobody cares: /Image.<=
br>
&gt; &gt; &gt;&gt; error: you need to load the kernel first.<br>
&gt; &gt; &gt;&gt; Press any key to continue...<br>
&gt; &gt; &gt;&gt;<br>
&gt; &gt; &gt;&gt; A large set of patches addressing bootHole vulnerability=
<br>
&gt; &gt; &gt;&gt; (<a href=3D"https://lists.gnu.org/archive/html/grub-deve=
l/2021-03/msg00007.html" rel=3D"noreferrer noreferrer noreferrer" target=3D=
"_blank">https://lists.gnu.org/archive/html/grub-devel/2021-03/msg00007.htm=
l</a>)<br>
&gt; &gt; &gt;&gt; have been merged in the Grub 2.06 version. Does this cha=
nge the way<br>
&gt; &gt; &gt;&gt; images are signed or is there any other change introduce=
d that<br>
&gt; &gt; &gt;&gt; required UEFI secure boot to be handled differently on t=
he platform.<br>
&gt; &gt; &gt;&gt;<br>
&gt; &gt; &gt;&gt; Request any suggestion that would help validate UEFI sec=
ure boot with<br>
&gt; &gt; &gt;&gt; Grub 2.06 and later version.<br>
&gt; &gt; &gt;<br>
&gt; &gt; &gt;Do you use GRUB 2.06 upstream or a Linux distribution variant=
? If upstream<br>
&gt; &gt; &gt;could you provide us commands used to build the GRUB and cons=
ole output<br>
&gt; &gt; &gt;when debug is enabled, i.e. &quot;set debug=3Dall&quot;?<br>
&gt; &gt; &gt;<br>
&gt; &gt;<br>
&gt; &gt;<br>
&gt; &gt; Commands used -<br>
&gt; &gt;<br>
&gt; &gt; ./autogen.sh<br>
&gt; &gt; ./configure<br>
&gt; &gt; STRIP=3Dgcc-arm-10.2-2020.11-x86_64-aarch64-none-linux-gnu/bin/aa=
rch64-none-linux-gnu-strip<br>
&gt; &gt; --target=3Daarch64-none-linux-gnu --with-platform=3Defi --prefix=
=3Dgrub/output/<br>
&gt; &gt; --disable-werror<br>
&gt; &gt; Make<br>
&gt; &gt; make -j $PARALLELISM install<br>
&gt; &gt; output/bin/grub-mkimage -v -c ${GRUB_PLAT_CONFIG_FILE} -o<br>
&gt; &gt; output/grubaa64.efi -O arm64-efi -p &quot;&quot; part_gpt part_ms=
dos ntfs ntfscomp<br>
&gt; &gt; hfsplus fat ext2 normal chain boot configfile linux help part_msd=
os<br>
&gt; &gt; terminal terminfo configfile lsefi search normal gettext loadenv =
read<br>
&gt; &gt; search_fs_file search_fs_uuid search_label<br>
&gt; &gt;<br>
&gt; &gt;<br>
&gt; &gt;<br>
&gt; &gt; Following is the console output when &quot;--disable-shim-lock&qu=
ot; Not used -<br>
&gt; &gt;<br>
&gt; &gt; [2J[04D[=3D3h[2J[09DPress ESCAPE for boot options ...........[Bds=
]Booting<br>
&gt; &gt; UEFI Non-Block Boot Device [Bds]Booting UEFI Misc Device [Bds]Boo=
ting UEFI<br>
&gt; &gt; Misc Device 2 Installed Fat filesystem on FE6E9318 Loading driver=
 at<br>
&gt; &gt; 0x000F9264000 EntryPoint=3D0x000F9265000 Loading driver at 0x000F=
9264000<br>
&gt; &gt; EntryPoint=3D0x000F9265000 [0m[30m[47mWelcome to GRUB!<br>
&gt; &gt;<br>
&gt; &gt; [0m[37m[40mscript/script.c:65: free 0x81fff49d60<br>
&gt; &gt; script/script.c:65: free 0x81fff49da0<br>
&gt; &gt; script/script.c:65: free 0x81fff49de0<br>
&gt; &gt; script/script.c:65: free 0x81fff497c0<br>
&gt; &gt; script/script.c:65: free 0x81fff49820<br>
&gt; &gt; script/script.c:65: free 0x81fff49860<br>
&gt; &gt; script/script.c:65: free 0x81fff498c0<br>
&gt; &gt; script/script.c:65: free 0x81fff49920<br>
&gt; &gt; script/script.c:65: free 0x81fff49b40<br>
&gt; &gt; script/script.c:65: free 0x81fff49960<br>
&gt; &gt; script/script.c:65: free 0x81fff499a0<br>
&gt; &gt; script/script.c:65: free 0x81fff49a00<br>
&gt; &gt; script/script.c:65: free 0x81fff49a40<br>
&gt; &gt; script/script.c:65: free 0x81fff49c20<br>
&gt; &gt; script/script.c:65: free 0x81fff49c80<br>
&gt; &gt; script/script.c:65: free 0x81fff49cc0<br>
&gt; &gt; script/lexer.c:336: token 288 text [set]<br>
&gt; &gt; script/script.c:50: malloc 0x81fff49cc0<br>
&gt; &gt; script/script.c:50: malloc 0x81fff49c80<br>
&gt; &gt; script/script.c:163: arglist<br>
&gt; &gt; script/script.c:50: malloc 0x81fff49c20<br>
&gt; &gt; script/lexer.c:336: token 289 text [term=3D]<br>
&gt; &gt; script/script.c:50: malloc 0x81fff49a40<br>
&gt; &gt; script/script.c:50: malloc 0x81fff49a00<br>
&gt; &gt; script/lexer.c:336: token 289 text [vt100]<br>
&gt; &gt; script/script.c:50: malloc 0x81fff499a0<br>
&gt; &gt; script/script.c:50: malloc 0x81fff49960<br>
&gt; &gt; script/lexer.c:336: token 289 text []<br>
&gt; &gt; script/script.c:50: malloc 0x81fff49900<br>
&gt; &gt; script/script.c:50: malloc 0x81fff498c0<br>
&gt; &gt; script/script.c:163: arglist<br>
&gt; &gt; script/script.c:50: malloc 0x81fff49860<br>
&gt; &gt; script/lexer.c:336: token 259 text []<br>
&gt; &gt; script/script.c:50: malloc 0x81fff49800<br>
&gt; &gt; script/script.c:50: malloc 0x81fff497c0<br>
&gt; &gt; script/script.c:198: cmdline<br>
&gt; &gt; script/script.c:50: malloc 0x81fff49760<br>
&gt; &gt; script/lexer.c:336: token 0 text []<br>
&gt; &gt; script/script.c:50: malloc 0x81fff49de0<br>
&gt; &gt; script/script.c:50: malloc 0x81fff49da0<br>
&gt; &gt; script/script.c:294: append command<br>
&gt; &gt; script/script.c:50: malloc 0x81fff49d60<br>
&gt; &gt; kern/verifiers.c:212: string: set term=3Dvt100, type: 2<br>
&gt; &gt; script/script.c:65: free 0x81fff49d60<br>
&gt; &gt; script/script.c:65: free 0x81fff49da0<br>
&gt; &gt; ...<br>
&gt; &gt;<br>
&gt; &gt; script/script.c:294: append command<br>
&gt; &gt; script/script.c:50: malloc 0x81fff49d60<br>
&gt; &gt; kern/verifiers.c:212: string: set timeout=3D1, type: 2<br>
&gt; &gt; script/script.c:65: free 0x81fff49d60<br>
&gt; &gt; ...<br>
&gt; &gt;<br>
&gt; &gt; script/script.c:65: free 0x81fff49cc0<br>
&gt; &gt; script/lexer.c:336: token 288 text [search]<br>
&gt; &gt; script/script.c:50: malloc 0x81fff49de0<br>
&gt; &gt; script/script.c:50: malloc 0x81fff49c60<br>
&gt; &gt; script/script.c:163: arglist<br>
&gt; &gt; script/script.c:50: malloc 0x81fff49c00<br>
&gt; &gt; script/lexer.c:336: token 289 text [--set=3Droot]<br>
&gt; &gt; script/script.c:50: malloc 0x81fff49a20<br>
&gt; &gt; script/script.c:50: malloc 0x81fff499e0<br>
&gt; &gt; script/script.c:163: arglist<br>
&gt; &gt; script/script.c:50: malloc 0x81fff49980<br>
&gt; &gt; script/lexer.c:336: token 289 text [--fs-uuid]<br>
&gt; &gt; script/script.c:50: malloc 0x81fff49920<br>
&gt; &gt; script/script.c:50: malloc 0x81fff498e0<br>
&gt; &gt; script/script.c:163: arglist<br>
&gt; &gt; script/script.c:50: malloc 0x81fff49880<br>
&gt; &gt; script/lexer.c:336: token 289 text [535add81-5875-4b4a-b44a-464ae=
e5f5cbd]<br>
&gt; &gt; script/script.c:50: malloc 0x81fff496e0<br>
&gt; &gt; script/script.c:50: malloc 0x81fff49680<br>
&gt; &gt; script/script.c:163: arglist<br>
&gt; &gt; script/script.c:50: malloc 0x81fff49620<br>
&gt; &gt; script/lexer.c:336: token 259 text []<br>
&gt; &gt; script/script.c:50: malloc 0x81fff495c0<br>
&gt; &gt; script/script.c:50: malloc 0x81fff49580<br>
&gt; &gt; script/script.c:198: cmdline<br>
&gt; &gt; script/script.c:50: malloc 0x81fff49520<br>
&gt; &gt; script/lexer.c:336: token 0 text []<br>
&gt; &gt; script/script.c:50: malloc 0x81fff49d80<br>
&gt; &gt; script/script.c:50: malloc 0x81fff49d40<br>
&gt; &gt; script/script.c:294: append command<br>
&gt; &gt; script/script.c:50: malloc 0x81fff49d00<br>
&gt; &gt; kern/verifiers.c:212: string: search --set=3Droot --fs-uuid<br>
&gt; &gt; 535add81-5875-4b4a-b44a-464aee5f5cbd, type: 2<br>
&gt; &gt; disk/efi/efidisk.c:413: iterating hd0<br>
&gt; &gt; kern/disk.c:196: Opening `hd0&#39;...<br>
&gt; &gt; disk/efi/efidisk.c:482: opening hd0<br>
&gt; &gt; disk/efi/efidisk.c:511: m =3D 0xfe6e8dc0, last block =3D 6efff, b=
lock size =3D<br>
&gt; &gt; 200, io align =3D 0<br>
&gt; &gt; disk/efi/efidisk.c:531: opening hd0 succeeded<br>
&gt; &gt; kern/fs.c:56: Detecting ext2...<br>
&gt; &gt; kern/fs.c:78: ext2 detection failed.<br>
&gt; &gt; kern/fs.c:56: Detecting fat...<br>
&gt; &gt; kern/fs.c:78: fat detection failed.<br>
&gt; &gt; kern/fs.c:56: Detecting hfsplus...<br>
&gt; &gt; kern/fs.c:78: hfsplus detection failed.<br>
&gt; &gt; kern/fs.c:56: Detecting ntfs...<br>
&gt; &gt; kern/fs.c:78: ntfs detection failed.<br>
&gt; &gt; kern/disk.c:295: Closing `hd0&#39;.<br>
&gt; &gt; disk/efi/efidisk.c:540: closing hd0<br>
&gt; &gt; kern/disk.c:196: Opening `hd0&#39;...<br>
&gt; &gt; disk/efi/efidisk.c:482: opening hd0<br>
&gt; &gt; disk/efi/efidisk.c:511: m =3D 0xfe6e8dc0, last block =3D 6efff, b=
lock size =3D<br>
&gt; &gt; 200, io align =3D 0<br>
&gt; &gt; disk/efi/efidisk.c:531: opening hd0 succeeded<br>
&gt; &gt; partmap/gpt.c:93: Read a valid GPT header<br>
&gt; &gt; partmap/gpt.c:115: GPT entry 0: start=3D2048, length=3D40959<br>
&gt; &gt; partmap/msdos.c:184: partition 0: flag 0x0, type 0x0, start 0x0, =
len 0x0<br>
&gt; &gt; partmap/msdos.c:184: partition 1: flag 0x0, type 0x0, start 0x0, =
len 0x0<br>
&gt; &gt; partmap/msdos.c:184: partition 2: flag 0x0, type 0x0, start 0x0, =
len 0x0<br>
&gt; &gt; partmap/msdos.c:184: partition 3: flag 0x0, type 0x0, start 0x0, =
len 0x0<br>
&gt; &gt; partmap/gpt.c:115: GPT entry 1: start=3D43008, length=3D409599<br=
>
&gt; &gt; disk/efi/efidisk.c:593: reading 0x40 sectors at the sector 0xa800=
 from hd0<br>
&gt; &gt; kern/disk.c:295: Closing `hd0&#39;.<br>
&gt; &gt; disk/efi/efidisk.c:540: closing hd0<br>
&gt; &gt; kern/disk.c:196: Opening `hd0,gpt2&#39;...<br>
&gt; &gt; disk/efi/efidisk.c:482: opening hd0<br>
&gt; &gt; disk/efi/efidisk.c:511: m =3D 0xfe6e8dc0, last block =3D 6efff, b=
lock size =3D<br>
&gt; &gt; 200, io align =3D 0<br>
&gt; &gt; disk/efi/efidisk.c:531: opening hd0 succeeded<br>
&gt; &gt; partmap/gpt.c:93: Read a valid GPT header<br>
&gt; &gt; partmap/gpt.c:115: GPT entry 0: start=3D2048, length=3D40959<br>
&gt; &gt; partmap/gpt.c:115: GPT entry 1: start=3D43008, length=3D409599<br=
>
&gt; &gt; kern/fs.c:56: Detecting ext2...<br>
&gt; &gt; disk/efi/efidisk.c:593: reading 0x40 sectors at the sector 0xaa00=
 from hd0<br>
&gt; &gt; disk/efi/efidisk.c:593: reading 0x40 sectors at the sector 0xac00=
 from hd0<br>
&gt; &gt; kern/disk.c:295: Closing `hd0&#39;.<br>
&gt; &gt; disk/efi/efidisk.c:540: closing hd0<br>
&gt; &gt; script/script.c:65: free 0x81fff49d00<br>
&gt; &gt; script/script.c:65: free 0x81fff49d40<br>
&gt; &gt; ...<br>
&gt; &gt;<br>
&gt; &gt; script/script.c:65: free 0x81fff49de0<br>
&gt; &gt; script/lexer.c:336: token 259 text []<br>
&gt; &gt; script/script.c:50: malloc 0x81fff49cc0<br>
&gt; &gt; script/script.c:50: malloc 0x81fff49c80<br>
&gt; &gt; script/lexer.c:336: token 0 text []<br>
&gt; &gt; script/script.c:50: malloc 0x81fff49de0<br>
&gt; &gt; script/script.c:50: malloc 0x81fff49da0<br>
&gt; &gt; script/script.c:65: free 0x81fff49da0<br>
&gt; &gt; script/script.c:65: free 0x81fff49de0<br>
&gt; &gt; script/script.c:65: free 0x81fff49c80<br>
&gt; &gt; script/script.c:65: free 0x81fff49cc0<br>
&gt; &gt; script/lexer.c:336: token 288 text [menuentry]<br>
&gt; &gt; script/script.c:50: malloc 0x81fff49cc0<br>
&gt; &gt; script/script.c:50: malloc 0x81fff49c80<br>
&gt; &gt; script/script.c:163: arglist<br>
&gt; &gt; script/script.c:50: malloc 0x81fff49c20<br>
&gt; &gt; script/lexer.c:336: token 289 text []<br>
&gt; &gt; script/script.c:50: malloc 0x81fff49a40<br>
&gt; &gt; script/script.c:50: malloc 0x81fff49a00<br>
&gt; &gt; script/lexer.c:336: token 289 text [SGI-575 BusyBox]<br>
&gt; &gt; script/script.c:50: malloc 0x81fff499a0<br>
&gt; &gt; script/script.c:50: malloc 0x81fff49960<br>
&gt; &gt; script/lexer.c:336: token 289 text []<br>
&gt; &gt; script/script.c:50: malloc 0x81fff49900<br>
&gt; &gt; script/script.c:50: malloc 0x81fff498c0<br>
&gt; &gt; script/script.c:163: arglist<br>
&gt; &gt; script/script.c:50: malloc 0x81fff49860<br>
&gt; &gt; script/lexer.c:336: token 266 text [{]<br>
&gt; &gt; script/script.c:50: malloc 0x81fff49800<br>
&gt; &gt; script/script.c:50: malloc 0x81fff497c0<br>
&gt; &gt; script/lexer.c:336: token 259 text []<br>
&gt; &gt; script/script.c:50: malloc 0x81fff49640<br>
&gt; &gt; script/script.c:50: malloc 0x81fff49600<br>
&gt; &gt; script/lexer.c:336: token 288 text [linux]<br>
&gt; &gt; script/script.c:50: malloc 0x81fff494e0<br>
&gt; &gt; script/script.c:50: malloc 0x81fff494a0<br>
&gt; &gt; script/script.c:163: arglist<br>
&gt; &gt; script/script.c:50: malloc 0x81fff49440<br>
&gt; &gt; script/lexer.c:336: token 289 text [/Image]<br>
&gt; &gt; script/script.c:50: malloc 0x81fff49320<br>
&gt; &gt; script/script.c:50: malloc 0x81fff492e0<br>
&gt; &gt; script/script.c:163: arglist<br>
&gt; &gt; script/script.c:50: malloc 0x81fff49280<br>
&gt; &gt; script/lexer.c:336: token 289 text [acpi=3Dforce]<br>
&gt; &gt; script/script.c:50: malloc 0x81fff49220<br>
&gt; &gt; script/script.c:50: malloc 0x81fff491e0<br>
&gt; &gt; script/script.c:163: arglist<br>
&gt; &gt; script/script.c:50: malloc 0x81fff49180<br>
&gt; &gt; script/lexer.c:336: token 289 text [console=3DttyAMA0,115200]<br>
&gt; &gt; script/script.c:50: malloc 0x81fff49120<br>
&gt; &gt; script/script.c:50: malloc 0x81fff490c0<br>
&gt; &gt; script/script.c:163: arglist<br>
&gt; &gt; script/script.c:50: malloc 0x81fff49060<br>
&gt; &gt; script/lexer.c:336: token 289 text [ip=3Ddhcp]<br>
&gt; &gt; script/script.c:50: malloc 0x81fff49000<br>
&gt; &gt; script/script.c:50: malloc 0x81fff48fc0<br>
&gt; &gt; script/script.c:163: arglist<br>
&gt; &gt; script/script.c:50: malloc 0x81fff48f60<br>
&gt; &gt; script/lexer.c:336: token 289 text<br>
&gt; &gt; [root=3DPARTUUID=3D9c53a91b-e182-4ff1-aeac-6ee2c432ae94]<br>
&gt; &gt; script/script.c:50: malloc 0x81fff48da0<br>
&gt; &gt; script/script.c:50: malloc 0x81fff48d20<br>
&gt; &gt; script/script.c:163: arglist<br>
&gt; &gt; script/script.c:50: malloc 0x81fff48cc0<br>
&gt; &gt; script/lexer.c:336: token 288 text [rootwait]<br>
&gt; &gt; script/script.c:50: malloc 0x81fff48c60<br>
&gt; &gt; script/script.c:50: malloc 0x81fff48c20<br>
&gt; &gt; script/script.c:163: arglist<br>
&gt; &gt; script/script.c:50: malloc 0x81fff48bc0<br>
&gt; &gt; script/lexer.c:336: token 288 text [verbose]<br>
&gt; &gt; script/script.c:50: malloc 0x81fff48b60<br>
&gt; &gt; script/script.c:50: malloc 0x81fff48b20<br>
&gt; &gt; script/script.c:163: arglist<br>
&gt; &gt; script/script.c:50: malloc 0x81fff48ac0<br>
&gt; &gt; script/lexer.c:336: token 288 text [debug]<br>
&gt; &gt; script/script.c:50: malloc 0x81fff48a60<br>
&gt; &gt; script/script.c:50: malloc 0x81fff48a20<br>
&gt; &gt; script/script.c:163: arglist<br>
&gt; &gt; script/script.c:50: malloc 0x81fff489c0<br>
&gt; &gt; script/lexer.c:336: token 259 text []<br>
&gt; &gt; script/script.c:50: malloc 0x81fff48960<br>
&gt; &gt; script/script.c:50: malloc 0x81fff48920<br>
&gt; &gt; script/script.c:198: cmdline<br>
&gt; &gt; script/script.c:50: malloc 0x81fff488c0<br>
&gt; &gt; script/script.c:294: append command<br>
&gt; &gt; script/script.c:50: malloc 0x81fff48880<br>
&gt; &gt; script/lexer.c:336: token 288 text [initrd]<br>
&gt; &gt; script/script.c:50: malloc 0x81fff48720<br>
&gt; &gt; script/script.c:50: malloc 0x81fff486e0<br>
&gt; &gt; script/script.c:163: arglist<br>
&gt; &gt; script/script.c:50: malloc 0x81fff48680<br>
&gt; &gt; script/lexer.c:336: token 289 text [/ramdisk-busybox.img]<br>
&gt; &gt; script/script.c:50: malloc 0x81fff48620<br>
&gt; &gt; script/script.c:50: malloc 0x81fff485c0<br>
&gt; &gt; script/script.c:163: arglist<br>
&gt; &gt; script/script.c:50: malloc 0x81fff48560<br>
&gt; &gt; script/lexer.c:336: token 259 text []<br>
&gt; &gt; script/script.c:50: malloc 0x81fff48500<br>
&gt; &gt; script/script.c:50: malloc 0x81fff484c0<br>
&gt; &gt; script/script.c:198: cmdline<br>
&gt; &gt; script/script.c:50: malloc 0x81fff48460<br>
&gt; &gt; script/script.c:294: append command<br>
&gt; &gt; script/lexer.c:336: token 267 text [}]<br>
&gt; &gt; script/script.c:50: malloc 0x81fff48300<br>
&gt; &gt; script/script.c:50: malloc 0x81fff482c0<br>
&gt; &gt; script/script.c:50: malloc 0x81fff481e0<br>
&gt; &gt; script/script.c:50: malloc 0x81fff49760<br>
&gt; &gt; script/script.c:50: malloc 0x81fff48100<br>
&gt; &gt; script/script.c:163: arglist<br>
&gt; &gt; script/script.c:50: malloc 0x81fff48040<br>
&gt; &gt; script/script.c:198: cmdline<br>
&gt; &gt; script/script.c:50: malloc 0x81fff47fe0<br>
&gt; &gt; script/lexer.c:336: token 259 text []<br>
&gt; &gt; script/script.c:50: malloc 0x81fff47f80<br>
&gt; &gt; script/script.c:50: malloc 0x81fff47f40<br>
&gt; &gt; script/lexer.c:336: token 0 text []<br>
&gt; &gt; script/script.c:50: malloc 0x81fff48400<br>
&gt; &gt; script/script.c:50: malloc 0x81fff483c0<br>
&gt; &gt; script/script.c:294: append command<br>
&gt; &gt; script/script.c:50: malloc 0x81fff47f00<br>
&gt; &gt; kern/verifiers.c:212: string: menuentry SGI-575 BusyBox {<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0linux /Image acpi=3Dforce consol=
e=3DttyAMA0,115200 ip=3Ddhcp<br>
&gt; &gt; root=3DPARTUUID=3D9c53a91b-e182-4ff1-aeac-6ee2c432ae94 rootwait v=
erbose debug<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0initrd /ramdisk-busybox.img<br>
&gt; &gt; }, type: 2<br>
&gt; &gt; script/script.c:65: free 0x81fff47f00<br>
&gt; &gt; script/script.c:65: free 0x81fff483c0<br>
&gt; &gt; script/script.c:65: free 0x81fff48400<br>
&gt; &gt; script/script.c:65: free 0x81fff47f40<br>
&gt; &gt; ...<br>
&gt; &gt;<br>
&gt; &gt; script/script.c:65: free 0x81fff49440<br>
&gt; &gt; script/script.c:65: free 0x81fff494a0<br>
&gt; &gt; script/script.c:65: free 0x81fff494e0<br>
&gt; &gt; script/script.c:65: free 0x81fff49600<br>
&gt; &gt; script/script.c:65: free 0x81fff49640<br>
&gt; &gt; kern/disk.c:295: Closing `hd0&#39;.<br>
&gt; &gt; disk/efi/efidisk.c:540: closing hd0<br>
&gt; &gt; [0m[30m[40m[2J[01;01H[0m[37m[40m[02;30HGNU GRUB=C2=A0 version 2.1=
1<br>
&gt; &gt;<br>
&gt; &gt; [01C/------------------------------------------------------------=
----------------\[05;02H|[76C|[06;02H|[76C|[07;02H|[76C|[08;02H|[76C|[09;02=
H|[76C|[10;02H|[76C|[11;02H|[76C|[12;02H|[76C|[13;02H|[76C|[14;02H|[76C|[15=
;02H|[76C|[16;02H|[76C|[17;02H|[76C|[18;02H\-------------------------------=
---------------------------------------------/[19;02H[20;02H<br>
&gt; &gt;=C2=A0 =C2=A0 Use the ^ and v keys to select which entry is highli=
ghted.<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0Press enter to boot the selected OS, `e=
&#39; to edit the commands<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0before booting or `c&#39; for a command=
-line.<br>
&gt; &gt;=C2=A0 [05;80H<br>
&gt; &gt; [0m[30m[47m[05;03H*SGI-575 BusyBox<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0[0m[37m[40m[01D[06;03H<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0[01D[07;03H<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0[01D[08;03H<br>
&gt; &gt;<br>
&gt; &gt; [01D[09;03H<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0[01D[10;03H<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0[01D[11;03H<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0[01D[12;0=
3H<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0[01D[13;03H<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0[01D[14;03H<br>
&gt; &gt;<br>
&gt; &gt; [01D[15;03H<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0[01D[16;03H<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0[01D[17;03H<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0[01D[02C<=
br>
&gt; &gt; [05;78H[23;01H=C2=A0 =C2=A0The highlighted entry will be executed=
 automatically in<br>
&gt; &gt; 1s.=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
[05;78H[23;01H=C2=A0 =C2=A0The highlighted entry will be executed<br>
&gt; &gt; automatically in 0s.=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0[05;78H[0m[30m[40m[2J[01;01H[0m[37m[40m<br>
&gt; &gt;=C2=A0 =C2=A0Booting `SGI-575 BusyBox&#39;<br>
&gt; &gt;<br>
&gt; &gt; script/lexer.c:336: token 288 text [setparams]<br>
&gt; &gt; script/script.c:50: malloc 0x81fff4a6a0<br>
&gt; &gt; script/script.c:50: malloc 0x81fff4a660<br>
&gt; &gt; script/script.c:163: arglist<br>
&gt; &gt; script/script.c:50: malloc 0x81fff4a600<br>
&gt; &gt; script/lexer.c:336: token 289 text []<br>
&gt; &gt; script/script.c:50: malloc 0x81fff4a420<br>
&gt; &gt; script/script.c:50: malloc 0x81fff4a3e0<br>
&gt; &gt; script/lexer.c:336: token 289 text [SGI-575 BusyBox]<br>
&gt; &gt; script/script.c:50: malloc 0x81fff4a380<br>
&gt; &gt; script/script.c:50: malloc 0x81fff4a340<br>
&gt; &gt; script/lexer.c:336: token 289 text []<br>
&gt; &gt; script/script.c:50: malloc 0x81fff4a2e0<br>
&gt; &gt; script/script.c:50: malloc 0x81fff4a2a0<br>
&gt; &gt; script/script.c:163: arglist<br>
&gt; &gt; script/script.c:50: malloc 0x81fff4a240<br>
&gt; &gt; script/lexer.c:336: token 259 text []<br>
&gt; &gt; script/script.c:50: malloc 0x81fff4a1e0<br>
&gt; &gt; script/script.c:50: malloc 0x81fff4a1a0<br>
&gt; &gt; script/script.c:198: cmdline<br>
&gt; &gt; script/script.c:50: malloc 0x81fff4a140<br>
&gt; &gt; script/lexer.c:336: token 0 text []<br>
&gt; &gt; script/script.c:50: malloc 0x81fff4a7c0<br>
&gt; &gt; script/script.c:50: malloc 0x81fff4a780<br>
&gt; &gt; script/script.c:294: append command<br>
&gt; &gt; script/script.c:50: malloc 0x81fff4a740<br>
&gt; &gt; kern/verifiers.c:212: string: setparams SGI-575 BusyBox, type: 2<=
br>
&gt; &gt; script/script.c:65: free 0x81fff4a740<br>
&gt; &gt; script/script.c:65: free 0x81fff4a780<br>
&gt; &gt; ...<br>
&gt; &gt;<br>
&gt; &gt; script/script.c:65: free 0x81fff4a660<br>
&gt; &gt; script/script.c:65: free 0x81fff4a6a0<br>
&gt; &gt; script/lexer.c:336: token 288 text [linux]<br>
&gt; &gt; script/script.c:50: malloc 0x81fff4a7c0<br>
&gt; &gt; script/script.c:50: malloc 0x81fff4a5c0<br>
&gt; &gt; script/script.c:163: arglist<br>
&gt; &gt; script/script.c:50: malloc 0x81fff4a560<br>
&gt; &gt; script/lexer.c:336: token 289 text [/Image]<br>
&gt; &gt; script/script.c:50: malloc 0x81fff4a380<br>
&gt; &gt; script/script.c:50: malloc 0x81fff4a340<br>
&gt; &gt; script/script.c:163: arglist<br>
&gt; &gt; script/script.c:50: malloc 0x81fff4a2e0<br>
&gt; &gt; script/lexer.c:336: token 289 text [acpi=3Dforce]<br>
&gt; &gt; script/script.c:50: malloc 0x81fff4a280<br>
&gt; &gt; script/script.c:50: malloc 0x81fff4a240<br>
&gt; &gt; script/script.c:163: arglist<br>
&gt; &gt; script/script.c:50: malloc 0x81fff4a1e0<br>
&gt; &gt; script/lexer.c:336: token 289 text [console=3DttyAMA0,115200]<br>
&gt; &gt; script/script.c:50: malloc 0x81fff4a180<br>
&gt; &gt; script/script.c:50: malloc 0x81fff4a120<br>
&gt; &gt; script/script.c:163: arglist<br>
&gt; &gt; script/script.c:50: malloc 0x81fff4a0c0<br>
&gt; &gt; script/lexer.c:336: token 289 text [ip=3Ddhcp]<br>
&gt; &gt; script/script.c:50: malloc 0x81fff4a060<br>
&gt; &gt; script/script.c:50: malloc 0x81fff4a020<br>
&gt; &gt; script/script.c:163: arglist<br>
&gt; &gt; script/script.c:50: malloc 0x81fff49fc0<br>
&gt; &gt; script/lexer.c:336: token 289 text<br>
&gt; &gt; [root=3DPARTUUID=3D9c53a91b-e182-4ff1-aeac-6ee2c432ae94]<br>
&gt; &gt; script/script.c:50: malloc 0x81fff49d00<br>
&gt; &gt; script/script.c:50: malloc 0x81fff49c80<br>
&gt; &gt; script/script.c:163: arglist<br>
&gt; &gt; script/script.c:50: malloc 0x81fff49c20<br>
&gt; &gt; script/lexer.c:336: token 288 text [rootwait]<br>
&gt; &gt; script/script.c:50: malloc 0x81fff49bc0<br>
&gt; &gt; script/script.c:50: malloc 0x81fff49b80<br>
&gt; &gt; script/script.c:163: arglist<br>
&gt; &gt; script/script.c:50: malloc 0x81fff49b20<br>
&gt; &gt; script/lexer.c:336: token 288 text [verbose]<br>
&gt; &gt; script/script.c:50: malloc 0x81fff49ac0<br>
&gt; &gt; script/script.c:50: malloc 0x81fff49a80<br>
&gt; &gt; script/script.c:163: arglist<br>
&gt; &gt; script/script.c:50: malloc 0x81fff49a20<br>
&gt; &gt; script/lexer.c:336: token 288 text [debug]<br>
&gt; &gt; script/script.c:50: malloc 0x81fff499c0<br>
&gt; &gt; script/script.c:50: malloc 0x81fff49980<br>
&gt; &gt; script/script.c:163: arglist<br>
&gt; &gt; script/script.c:50: malloc 0x81fff49920<br>
&gt; &gt; script/lexer.c:336: token 259 text []<br>
&gt; &gt; script/script.c:50: malloc 0x81fff498c0<br>
&gt; &gt; script/script.c:50: malloc 0x81fff49880<br>
&gt; &gt; script/script.c:198: cmdline<br>
&gt; &gt; script/script.c:50: malloc 0x81fff49820<br>
&gt; &gt; script/lexer.c:336: token 0 text []<br>
&gt; &gt; script/script.c:50: malloc 0x81fff4a760<br>
&gt; &gt; script/script.c:50: malloc 0x81fff4a720<br>
&gt; &gt; script/script.c:294: append command<br>
&gt; &gt; script/script.c:50: malloc 0x81fff4a6e0<br>
&gt; &gt; kern/verifiers.c:212: string: linux /Image acpi=3Dforce<br>
&gt; &gt; console=3DttyAMA0,115200 ip=3Ddhcp<br>
&gt; &gt; root=3DPARTUUID=3D9c53a91b-e182-4ff1-aeac-6ee2c432ae94 rootwait v=
erbose debug,<br>
&gt; &gt; type: 2<br>
&gt; &gt; kern/disk.c:196: Opening `hd0,gpt2&#39;...<br>
&gt; &gt; disk/efi/efidisk.c:482: opening hd0<br>
&gt; &gt; disk/efi/efidisk.c:511: m =3D 0xfe6e8dc0, last block =3D 6efff, b=
lock size =3D<br>
&gt; &gt; 200, io align =3D 0<br>
&gt; &gt; disk/efi/efidisk.c:531: opening hd0 succeeded<br>
&gt; &gt; partmap/gpt.c:93: Read a valid GPT header<br>
&gt; &gt; partmap/gpt.c:115: GPT entry 0: start=3D2048, length=3D40959<br>
&gt; &gt; partmap/gpt.c:115: GPT entry 1: start=3D43008, length=3D409599<br=
>
&gt; &gt; kern/fs.c:56: Detecting ext2...<br>
&gt; &gt; kern/verifiers.c:88: file: /Image type: 3<br>
&gt; &gt; disk/efi/efidisk.c:593: reading 0x40 sectors at the sector 0xcc40=
 from hd0<br>
&gt; &gt; disk/efi/efidisk.c:593: reading 0x40 sectors at the sector 0xcc80=
 from hd0<br>
&gt; &gt; disk/efi/efidisk.c:593: reading 0x40 sectors at the sector 0xccc0=
 from hd0<br>
&gt; &gt; disk/efi/efidisk.c:593: reading 0x40 sectors at the sector 0xcd00=
 from hd0<br>
&gt; &gt; disk/efi/efidisk.c:593: reading 0x40 sectors at the sector 0xcd40=
 from hd0<br>
&gt; &gt; ...<br>
&gt; &gt;<br>
&gt; &gt; disk/efi/efidisk.c:593: reading 0x40 sectors at the sector 0x1db8=
0 from hd0<br>
&gt; &gt; disk/efi/efidisk.c:593: reading 0x40 sectors at the sector 0x1dbc=
0 from hd0<br>
&gt; &gt; disk/efi/efidisk.c:593: reading 0x40 sectors at the sector 0x1dc0=
0 from hd0<br>
&gt; &gt; disk/efi/efidisk.c:593: reading 0x40 sectors at the sector 0x1dc4=
0 from hd0<br>
&gt; &gt; disk/efi/efidisk.c:593: reading 0x40 sectors at the sector 0x1dc8=
0 from hd0<br>
&gt; &gt; disk/efi/efidisk.c:593: reading 0x40 sectors at the sector 0x1dcc=
0 from hd0<br>
&gt; &gt; disk/efi/efidisk.c:593: reading 0x40 sectors at the sector 0x1dd0=
0 from hd0<br>
&gt; &gt; kern/disk.c:295: Closing `hd0&#39;.<br>
&gt; &gt; disk/efi/efidisk.c:540: closing hd0<br>
&gt; &gt; error: shim_lock protocol not found.<br>
&gt; &gt; script/script.c:65: free 0x81fff4a6e0<br>
&gt; &gt; script/script.c:65: free 0x81fff4a720<br>
&gt; &gt; script/script.c:65: free 0x81fff4a760<br>
&gt; &gt; script/script.c:65: free 0x81fff49820<br>
&gt; &gt; ...<br>
&gt; &gt;<br>
&gt; &gt; script/script.c:65: free 0x81fff4a560<br>
&gt; &gt; script/script.c:65: free 0x81fff4a5c0<br>
&gt; &gt; script/script.c:65: free 0x81fff4a7c0<br>
&gt; &gt; script/lexer.c:336: token 288 text [initrd]<br>
&gt; &gt; script/script.c:50: malloc 0x81fff4a660<br>
&gt; &gt; script/script.c:50: malloc 0x81fff4a620<br>
&gt; &gt; script/script.c:163: arglist<br>
&gt; &gt; script/script.c:50: malloc 0x81fff4a5c0<br>
&gt; &gt; script/lexer.c:336: token 289 text [/ramdisk-busybox.img]<br>
&gt; &gt; script/script.c:50: malloc 0x81fff4a3e0<br>
&gt; &gt; script/script.c:50: malloc 0x81fff4a380<br>
&gt; &gt; script/script.c:163: arglist<br>
&gt; &gt; script/script.c:50: malloc 0x81fff4a320<br>
&gt; &gt; script/lexer.c:336: token 259 text []<br>
&gt; &gt; script/script.c:50: malloc 0x81fff4a2c0<br>
&gt; &gt; script/script.c:50: malloc 0x81fff4a280<br>
&gt; &gt; script/script.c:198: cmdline<br>
&gt; &gt; script/script.c:50: malloc 0x81fff4a220<br>
&gt; &gt; script/lexer.c:336: token 0 text []<br>
&gt; &gt; script/script.c:50: malloc 0x81fff4a780<br>
&gt; &gt; script/script.c:50: malloc 0x81fff4a740<br>
&gt; &gt; script/script.c:294: append command<br>
&gt; &gt; script/script.c:50: malloc 0x81fff4a700<br>
&gt; &gt; kern/verifiers.c:212: string: initrd /ramdisk-busybox.img, type: =
2<br>
&gt; &gt; error: you need to load the kernel first.<br>
&gt; &gt; script/script.c:65: free 0x81fff4a700<br>
&gt; &gt; script/script.c:65: free 0x81fff4a740<br>
&gt; &gt; script/script.c:65: free 0x81fff4a780<br>
&gt; &gt; ...<br>
&gt; &gt;<br>
&gt; &gt; script/script.c:65: free 0x81fff4a660<br>
&gt; &gt; script/lexer.c:336: token 259 text []<br>
&gt; &gt; script/script.c:50: malloc 0x81fff4a6a0<br>
&gt; &gt; script/script.c:50: malloc 0x81fff4a660<br>
&gt; &gt; script/lexer.c:336: token 0 text []<br>
&gt; &gt; script/script.c:50: malloc 0x81fff4a7c0<br>
&gt; &gt; script/script.c:50: malloc 0x81fff4a780<br>
&gt; &gt; script/script.c:65: free 0x81fff4a780<br>
&gt; &gt; script/script.c:65: free 0x81fff4a7c0<br>
&gt; &gt; script/script.c:65: free 0x81fff4a660<br>
&gt; &gt; script/script.c:65: free 0x81fff4a6a0<br>
&gt; &gt;<br>
&gt; &gt; Press any key to continue...<br>
&gt; &gt;<br>
&gt; &gt; &gt;Daniel<br>
&gt; &gt;<br>
&gt; &gt; Thanks,<br>
&gt; &gt; Sayanta<br>
&gt; &gt;<br>
<br>
&gt; _______________________________________________<br>
&gt; Grub-devel mailing list<br>
&gt; <a href=3D"mailto:Grub-devel@gnu.org" rel=3D"noreferrer noreferrer" ta=
rget=3D"_blank">Grub-devel@gnu.org</a><br>
&gt; <a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"n=
oreferrer noreferrer noreferrer" target=3D"_blank">https://lists.gnu.org/ma=
ilman/listinfo/grub-devel</a><br>
<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" rel=3D"noreferrer noreferrer" target=
=3D"_blank">Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer noreferrer noreferrer" target=3D"_blank">https://lists.gnu.org/mailman=
/listinfo/grub-devel</a><br>
</blockquote></div></div></div>

--00000000000014430005c69ba846--

