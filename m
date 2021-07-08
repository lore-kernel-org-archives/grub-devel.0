Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1m1RdD-0005kN-E3
	for mharc-grub-devel@gnu.org; Thu, 08 Jul 2021 06:51:47 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:41368)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dimitri.ledkov@surgut.co.uk>)
 id 1m1RdB-0005gX-65
 for grub-devel@gnu.org; Thu, 08 Jul 2021 06:51:45 -0400
Received: from mail-oi1-f174.google.com ([209.85.167.174]:43549)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <dimitri.ledkov@surgut.co.uk>)
 id 1m1Rd5-0006bX-UZ
 for grub-devel@gnu.org; Thu, 08 Jul 2021 06:51:44 -0400
Received: by mail-oi1-f174.google.com with SMTP id m3so7257118oig.10
 for <grub-devel@gnu.org>; Thu, 08 Jul 2021 03:51:38 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:mime-version:references:in-reply-to:from:date
 :message-id:subject:to:cc;
 bh=nJNVb8prnIzqnBT9XZzU+5wDG/kvCqq303imxKaSou0=;
 b=fkNaxMxqopKZsx5HyDuzHunj9EBQ7wfNhir01hdgu3p4E2b5PrB512sZxJvvEPlmyN
 SGaoDoL8rk4p9CwBoXEqOl/3/plMElvDleAtyP0clkW9d0Tr0PURo4pypJGc7RbwPQlG
 IZvr750dvoT3+ihUtrmW9WLSyOsR+cPTj6gmY7neX8qD8M3dXraQYkWWFp2c14MLrJKT
 CBevTO/cJ+/vQT4VdTEN4vMS121LlfFQBrxbJ72fMrjXLz5QXR7LzwTg8Vk66MKlW4SY
 zOxSURefGADduCposRN9MhCtrR0p3tCz6kdcR9y16vvKidmC1IKsH+Q6GzaZPlPisvXb
 S/pA==
X-Gm-Message-State: AOAM532DFE8kQi5x+K+zdpocowvXMylTYvrJjT8n1mKZLFS2iZeGFx2I
 OPdei7eInq/CgclMmSKb6Youg4nBuFY/BHQSbowaZw==
X-Google-Smtp-Source: ABdhPJymqGUiPNs4vzzJgjLrKE50lVIEMi9mnOjs5t2K2K6u+XJKdlQS4y5h4jAdkzK6YHfyW+p4whLmeJY5RC5hMVQ=
X-Received: by 2002:a05:6808:355:: with SMTP id
 j21mr2560503oie.13.1625741497083; 
 Thu, 08 Jul 2021 03:51:37 -0700 (PDT)
MIME-Version: 1.0
References: <VI1PR08MB4477494D36C2590032C9BA6798009@VI1PR08MB4477.eurprd08.prod.outlook.com>
 <20210707131447.os4pkb6jgyevhfd6@tomti.i.net-space.pl>
 <VI1PR08MB4477E7B4FCEB1C7B1A7DF63198199@VI1PR08MB4477.eurprd08.prod.outlook.com>
In-Reply-To: <VI1PR08MB4477E7B4FCEB1C7B1A7DF63198199@VI1PR08MB4477.eurprd08.prod.outlook.com>
From: Dimitri John Ledkov <xnox@ubuntu.com>
Date: Thu, 8 Jul 2021 11:51:25 +0100
Message-ID: <CANBHLUiSpy0AAobdv7RvH4iRE6HkLm2fooz+GDQiFjrO39_Z3A@mail.gmail.com>
Subject: Re: UEFI Secureboot not succeeding with Grub 2.06 and later version
To: Sayanta Pattanayak <Sayanta.Pattanayak@arm.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>, nd <nd@arm.com>
Content-Type: multipart/alternative; boundary="0000000000006e38fe05c69a700c"
Received-SPF: pass client-ip=209.85.167.174;
 envelope-from=dimitri.ledkov@surgut.co.uk; helo=mail-oi1-f174.google.com
X-Spam_score_int: -15
X-Spam_score: -1.6
X-Spam_bar: -
X-Spam_report: (-1.6 / 5.0 requ) BAYES_00=-1.9,
 HEADER_FROM_DIFFERENT_DOMAINS=0.25, HTML_MESSAGE=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H2=-0.001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=no autolearn_force=no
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
X-List-Received-Date: Thu, 08 Jul 2021 10:51:45 -0000

--0000000000006e38fe05c69a700c
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi,

The below mentioned commands are useful. Hence we need to debug this
further and establish further details about your setup.

1) which keys are in DB? ( mokutil --db --list-enrolled )

2) which keys are used to sign grub image? ( sbverify --list grub*.efi )

3) which keys are used to sign grub image? ( sbverify --list Image )

4) since shim verifier was not disabled during grub mkimage build, which
Shim did you compile, with what toolchain, and which keys was it signed
with?

5) if you don't want to use Shim (and loose ability for users to enroll
their own machine owner key, and revoke grub via sbat revocation - if
underlying firmware can do those things i.e. secure edk2 builds), you must
create grub image with disable shim lock verifier option.

6) if you do not want to sbsign kernel image using secureboot keys, you can
alternative provide detached gpg signature and create grub image with a gpg
public key built-in.

8) maybe there is some other way to verify kernel, i.e. you could implement
a new verifier module that that use calls to a prior stage bootloader or
firmware to verify kernel authenticity.

9) if you do not want to sign kernel at all in any way, you must disable
secureboot at either firmware level (SecureBoot variable) or
shim/grub/linux-only level (MokSBState see mokutil --disable-validation).
Because if firmware SecureBoot is on, and mokutil validation is on, loading
unverifiable kernels is not supported in grub 2.06 thanks to implementing
lockdown.

If the kernel is expected to be verifiable and yet fails to verify please
provide further details. We have experienced buggy compilers, binutils,
sbsign tooling which would produce invalid / unverifiable signatures in the
past. Also we have seen buggy firmware that fail to verify correctly signed
binaries.

On Thu, 8 Jul 2021, 08:05 Sayanta Pattanayak, <Sayanta.Pattanayak@arm.com>
wrote:

> Hi Daniel,
>
> Thanks for your reply and hope you had a great vacation.
> We use Upstream 2.06 tagged version. Mentioning below the Build Commands
> and Console Output.
>
> >-----Original Message-----
> >From: Daniel Kiper <dkiper@net-space.pl>
> >Sent: Wednesday, July 7, 2021 6:45 PM
> >To: Sayanta Pattanayak <Sayanta.Pattanayak@arm.com>
> >Cc: grub-devel@gnu.org; nd <nd@arm.com>; javierm@redhat.com;
> >xnox@ubuntu.com; pjones@redhat.com; leif@nuviainc.com
> >Subject: Re: UEFI Secureboot not succeeding with Grub 2.06 and later
> version
> >
> >Hi Sayanta,
> >
> >Sorry for late reply but I am just recovering after vacation...
> >
> >CC-ing Javier, Dimitri, Peter and Leif.
> >
> >On Thu, Jul 01, 2021 at 03:23:03PM +0000, Sayanta Pattanayak wrote:
> >> Hi All,
> >> I am new to grub and UEFI secure boot and so a beginners question.
> >> UEFI secureboot on a Arm64 platform works fine with Grub 2.04 version.
> >> The linux kernel image is authenticated and loaded. But the same with
> >> Grub 2.06 version does not progress - following error messages are
> >> displayed.
> >>
> >> error: shim_lock protocol not found.
> >> error: you need to load the kernel first.
> >>
> >> With reference of
> >> "https://www.mail-archive.com/help-grub@gnu.org/msg05375.html",
> >> created Grub image with "--disable-shim-lock" option. This change
> >> solved the "shim_lock" error but then the following error message
> >> started appearing-
> >>
> >> error: verification requested but nobody cares: /Image.
> >> error: you need to load the kernel first.
> >> Press any key to continue...
> >>
> >> A large set of patches addressing bootHole vulnerability
> >> (https://lists.gnu.org/archive/html/grub-devel/2021-03/msg00007.html)
> >> have been merged in the Grub 2.06 version. Does this change the way
> >> images are signed or is there any other change introduced that
> >> required UEFI secure boot to be handled differently on the platform.
> >>
> >> Request any suggestion that would help validate UEFI secure boot with
> >> Grub 2.06 and later version.
> >
> >Do you use GRUB 2.06 upstream or a Linux distribution variant? If upstre=
am
> >could you provide us commands used to build the GRUB and console output
> >when debug is enabled, i.e. "set debug=3Dall"?
> >
>
>
> Commands used -
>
> ./autogen.sh
> ./configure
> STRIP=3Dgcc-arm-10.2-2020.11-x86_64-aarch64-none-linux-gnu/bin/aarch64-no=
ne-linux-gnu-strip
> --target=3Daarch64-none-linux-gnu --with-platform=3Defi --prefix=3Dgrub/o=
utput/
> --disable-werror
> Make
> make -j $PARALLELISM install
> output/bin/grub-mkimage -v -c ${GRUB_PLAT_CONFIG_FILE} -o
> output/grubaa64.efi -O arm64-efi -p "" part_gpt part_msdos ntfs ntfscomp
> hfsplus fat ext2 normal chain boot configfile linux help part_msdos
> terminal terminfo configfile lsefi search normal gettext loadenv read
> search_fs_file search_fs_uuid search_label
>
>
>
> Following is the console output when "--disable-shim-lock" Not used -
>
> [2J[04D[=3D3h[2J[09DPress ESCAPE for boot options ...........[Bds]Booting
> UEFI Non-Block Boot Device [Bds]Booting UEFI Misc Device [Bds]Booting UEF=
I
> Misc Device 2 Installed Fat filesystem on FE6E9318 Loading driver at
> 0x000F9264000 EntryPoint=3D0x000F9265000 Loading driver at 0x000F9264000
> EntryPoint=3D0x000F9265000 [0m[30m[47mWelcome to GRUB!
>
> [0m[37m[40mscript/script.c:65: free 0x81fff49d60
> script/script.c:65: free 0x81fff49da0
> script/script.c:65: free 0x81fff49de0
> script/script.c:65: free 0x81fff497c0
> script/script.c:65: free 0x81fff49820
> script/script.c:65: free 0x81fff49860
> script/script.c:65: free 0x81fff498c0
> script/script.c:65: free 0x81fff49920
> script/script.c:65: free 0x81fff49b40
> script/script.c:65: free 0x81fff49960
> script/script.c:65: free 0x81fff499a0
> script/script.c:65: free 0x81fff49a00
> script/script.c:65: free 0x81fff49a40
> script/script.c:65: free 0x81fff49c20
> script/script.c:65: free 0x81fff49c80
> script/script.c:65: free 0x81fff49cc0
> script/lexer.c:336: token 288 text [set]
> script/script.c:50: malloc 0x81fff49cc0
> script/script.c:50: malloc 0x81fff49c80
> script/script.c:163: arglist
> script/script.c:50: malloc 0x81fff49c20
> script/lexer.c:336: token 289 text [term=3D]
> script/script.c:50: malloc 0x81fff49a40
> script/script.c:50: malloc 0x81fff49a00
> script/lexer.c:336: token 289 text [vt100]
> script/script.c:50: malloc 0x81fff499a0
> script/script.c:50: malloc 0x81fff49960
> script/lexer.c:336: token 289 text []
> script/script.c:50: malloc 0x81fff49900
> script/script.c:50: malloc 0x81fff498c0
> script/script.c:163: arglist
> script/script.c:50: malloc 0x81fff49860
> script/lexer.c:336: token 259 text []
> script/script.c:50: malloc 0x81fff49800
> script/script.c:50: malloc 0x81fff497c0
> script/script.c:198: cmdline
> script/script.c:50: malloc 0x81fff49760
> script/lexer.c:336: token 0 text []
> script/script.c:50: malloc 0x81fff49de0
> script/script.c:50: malloc 0x81fff49da0
> script/script.c:294: append command
> script/script.c:50: malloc 0x81fff49d60
> kern/verifiers.c:212: string: set term=3Dvt100, type: 2
> script/script.c:65: free 0x81fff49d60
> script/script.c:65: free 0x81fff49da0
> ...
>
> script/script.c:294: append command
> script/script.c:50: malloc 0x81fff49d60
> kern/verifiers.c:212: string: set timeout=3D1, type: 2
> script/script.c:65: free 0x81fff49d60
> ...
>
> script/script.c:65: free 0x81fff49cc0
> script/lexer.c:336: token 288 text [search]
> script/script.c:50: malloc 0x81fff49de0
> script/script.c:50: malloc 0x81fff49c60
> script/script.c:163: arglist
> script/script.c:50: malloc 0x81fff49c00
> script/lexer.c:336: token 289 text [--set=3Droot]
> script/script.c:50: malloc 0x81fff49a20
> script/script.c:50: malloc 0x81fff499e0
> script/script.c:163: arglist
> script/script.c:50: malloc 0x81fff49980
> script/lexer.c:336: token 289 text [--fs-uuid]
> script/script.c:50: malloc 0x81fff49920
> script/script.c:50: malloc 0x81fff498e0
> script/script.c:163: arglist
> script/script.c:50: malloc 0x81fff49880
> script/lexer.c:336: token 289 text [535add81-5875-4b4a-b44a-464aee5f5cbd]
> script/script.c:50: malloc 0x81fff496e0
> script/script.c:50: malloc 0x81fff49680
> script/script.c:163: arglist
> script/script.c:50: malloc 0x81fff49620
> script/lexer.c:336: token 259 text []
> script/script.c:50: malloc 0x81fff495c0
> script/script.c:50: malloc 0x81fff49580
> script/script.c:198: cmdline
> script/script.c:50: malloc 0x81fff49520
> script/lexer.c:336: token 0 text []
> script/script.c:50: malloc 0x81fff49d80
> script/script.c:50: malloc 0x81fff49d40
> script/script.c:294: append command
> script/script.c:50: malloc 0x81fff49d00
> kern/verifiers.c:212: string: search --set=3Droot --fs-uuid
> 535add81-5875-4b4a-b44a-464aee5f5cbd, type: 2
> disk/efi/efidisk.c:413: iterating hd0
> kern/disk.c:196: Opening `hd0'...
> disk/efi/efidisk.c:482: opening hd0
> disk/efi/efidisk.c:511: m =3D 0xfe6e8dc0, last block =3D 6efff, block siz=
e =3D
> 200, io align =3D 0
> disk/efi/efidisk.c:531: opening hd0 succeeded
> kern/fs.c:56: Detecting ext2...
> kern/fs.c:78: ext2 detection failed.
> kern/fs.c:56: Detecting fat...
> kern/fs.c:78: fat detection failed.
> kern/fs.c:56: Detecting hfsplus...
> kern/fs.c:78: hfsplus detection failed.
> kern/fs.c:56: Detecting ntfs...
> kern/fs.c:78: ntfs detection failed.
> kern/disk.c:295: Closing `hd0'.
> disk/efi/efidisk.c:540: closing hd0
> kern/disk.c:196: Opening `hd0'...
> disk/efi/efidisk.c:482: opening hd0
> disk/efi/efidisk.c:511: m =3D 0xfe6e8dc0, last block =3D 6efff, block siz=
e =3D
> 200, io align =3D 0
> disk/efi/efidisk.c:531: opening hd0 succeeded
> partmap/gpt.c:93: Read a valid GPT header
> partmap/gpt.c:115: GPT entry 0: start=3D2048, length=3D40959
> partmap/msdos.c:184: partition 0: flag 0x0, type 0x0, start 0x0, len 0x0
> partmap/msdos.c:184: partition 1: flag 0x0, type 0x0, start 0x0, len 0x0
> partmap/msdos.c:184: partition 2: flag 0x0, type 0x0, start 0x0, len 0x0
> partmap/msdos.c:184: partition 3: flag 0x0, type 0x0, start 0x0, len 0x0
> partmap/gpt.c:115: GPT entry 1: start=3D43008, length=3D409599
> disk/efi/efidisk.c:593: reading 0x40 sectors at the sector 0xa800 from hd=
0
> kern/disk.c:295: Closing `hd0'.
> disk/efi/efidisk.c:540: closing hd0
> kern/disk.c:196: Opening `hd0,gpt2'...
> disk/efi/efidisk.c:482: opening hd0
> disk/efi/efidisk.c:511: m =3D 0xfe6e8dc0, last block =3D 6efff, block siz=
e =3D
> 200, io align =3D 0
> disk/efi/efidisk.c:531: opening hd0 succeeded
> partmap/gpt.c:93: Read a valid GPT header
> partmap/gpt.c:115: GPT entry 0: start=3D2048, length=3D40959
> partmap/gpt.c:115: GPT entry 1: start=3D43008, length=3D409599
> kern/fs.c:56: Detecting ext2...
> disk/efi/efidisk.c:593: reading 0x40 sectors at the sector 0xaa00 from hd=
0
> disk/efi/efidisk.c:593: reading 0x40 sectors at the sector 0xac00 from hd=
0
> kern/disk.c:295: Closing `hd0'.
> disk/efi/efidisk.c:540: closing hd0
> script/script.c:65: free 0x81fff49d00
> script/script.c:65: free 0x81fff49d40
> ...
>
> script/script.c:65: free 0x81fff49de0
> script/lexer.c:336: token 259 text []
> script/script.c:50: malloc 0x81fff49cc0
> script/script.c:50: malloc 0x81fff49c80
> script/lexer.c:336: token 0 text []
> script/script.c:50: malloc 0x81fff49de0
> script/script.c:50: malloc 0x81fff49da0
> script/script.c:65: free 0x81fff49da0
> script/script.c:65: free 0x81fff49de0
> script/script.c:65: free 0x81fff49c80
> script/script.c:65: free 0x81fff49cc0
> script/lexer.c:336: token 288 text [menuentry]
> script/script.c:50: malloc 0x81fff49cc0
> script/script.c:50: malloc 0x81fff49c80
> script/script.c:163: arglist
> script/script.c:50: malloc 0x81fff49c20
> script/lexer.c:336: token 289 text []
> script/script.c:50: malloc 0x81fff49a40
> script/script.c:50: malloc 0x81fff49a00
> script/lexer.c:336: token 289 text [SGI-575 BusyBox]
> script/script.c:50: malloc 0x81fff499a0
> script/script.c:50: malloc 0x81fff49960
> script/lexer.c:336: token 289 text []
> script/script.c:50: malloc 0x81fff49900
> script/script.c:50: malloc 0x81fff498c0
> script/script.c:163: arglist
> script/script.c:50: malloc 0x81fff49860
> script/lexer.c:336: token 266 text [{]
> script/script.c:50: malloc 0x81fff49800
> script/script.c:50: malloc 0x81fff497c0
> script/lexer.c:336: token 259 text []
> script/script.c:50: malloc 0x81fff49640
> script/script.c:50: malloc 0x81fff49600
> script/lexer.c:336: token 288 text [linux]
> script/script.c:50: malloc 0x81fff494e0
> script/script.c:50: malloc 0x81fff494a0
> script/script.c:163: arglist
> script/script.c:50: malloc 0x81fff49440
> script/lexer.c:336: token 289 text [/Image]
> script/script.c:50: malloc 0x81fff49320
> script/script.c:50: malloc 0x81fff492e0
> script/script.c:163: arglist
> script/script.c:50: malloc 0x81fff49280
> script/lexer.c:336: token 289 text [acpi=3Dforce]
> script/script.c:50: malloc 0x81fff49220
> script/script.c:50: malloc 0x81fff491e0
> script/script.c:163: arglist
> script/script.c:50: malloc 0x81fff49180
> script/lexer.c:336: token 289 text [console=3DttyAMA0,115200]
> script/script.c:50: malloc 0x81fff49120
> script/script.c:50: malloc 0x81fff490c0
> script/script.c:163: arglist
> script/script.c:50: malloc 0x81fff49060
> script/lexer.c:336: token 289 text [ip=3Ddhcp]
> script/script.c:50: malloc 0x81fff49000
> script/script.c:50: malloc 0x81fff48fc0
> script/script.c:163: arglist
> script/script.c:50: malloc 0x81fff48f60
> script/lexer.c:336: token 289 text
> [root=3DPARTUUID=3D9c53a91b-e182-4ff1-aeac-6ee2c432ae94]
> script/script.c:50: malloc 0x81fff48da0
> script/script.c:50: malloc 0x81fff48d20
> script/script.c:163: arglist
> script/script.c:50: malloc 0x81fff48cc0
> script/lexer.c:336: token 288 text [rootwait]
> script/script.c:50: malloc 0x81fff48c60
> script/script.c:50: malloc 0x81fff48c20
> script/script.c:163: arglist
> script/script.c:50: malloc 0x81fff48bc0
> script/lexer.c:336: token 288 text [verbose]
> script/script.c:50: malloc 0x81fff48b60
> script/script.c:50: malloc 0x81fff48b20
> script/script.c:163: arglist
> script/script.c:50: malloc 0x81fff48ac0
> script/lexer.c:336: token 288 text [debug]
> script/script.c:50: malloc 0x81fff48a60
> script/script.c:50: malloc 0x81fff48a20
> script/script.c:163: arglist
> script/script.c:50: malloc 0x81fff489c0
> script/lexer.c:336: token 259 text []
> script/script.c:50: malloc 0x81fff48960
> script/script.c:50: malloc 0x81fff48920
> script/script.c:198: cmdline
> script/script.c:50: malloc 0x81fff488c0
> script/script.c:294: append command
> script/script.c:50: malloc 0x81fff48880
> script/lexer.c:336: token 288 text [initrd]
> script/script.c:50: malloc 0x81fff48720
> script/script.c:50: malloc 0x81fff486e0
> script/script.c:163: arglist
> script/script.c:50: malloc 0x81fff48680
> script/lexer.c:336: token 289 text [/ramdisk-busybox.img]
> script/script.c:50: malloc 0x81fff48620
> script/script.c:50: malloc 0x81fff485c0
> script/script.c:163: arglist
> script/script.c:50: malloc 0x81fff48560
> script/lexer.c:336: token 259 text []
> script/script.c:50: malloc 0x81fff48500
> script/script.c:50: malloc 0x81fff484c0
> script/script.c:198: cmdline
> script/script.c:50: malloc 0x81fff48460
> script/script.c:294: append command
> script/lexer.c:336: token 267 text [}]
> script/script.c:50: malloc 0x81fff48300
> script/script.c:50: malloc 0x81fff482c0
> script/script.c:50: malloc 0x81fff481e0
> script/script.c:50: malloc 0x81fff49760
> script/script.c:50: malloc 0x81fff48100
> script/script.c:163: arglist
> script/script.c:50: malloc 0x81fff48040
> script/script.c:198: cmdline
> script/script.c:50: malloc 0x81fff47fe0
> script/lexer.c:336: token 259 text []
> script/script.c:50: malloc 0x81fff47f80
> script/script.c:50: malloc 0x81fff47f40
> script/lexer.c:336: token 0 text []
> script/script.c:50: malloc 0x81fff48400
> script/script.c:50: malloc 0x81fff483c0
> script/script.c:294: append command
> script/script.c:50: malloc 0x81fff47f00
> kern/verifiers.c:212: string: menuentry SGI-575 BusyBox {
>         linux /Image acpi=3Dforce console=3DttyAMA0,115200 ip=3Ddhcp
> root=3DPARTUUID=3D9c53a91b-e182-4ff1-aeac-6ee2c432ae94 rootwait verbose d=
ebug
>         initrd /ramdisk-busybox.img
> }, type: 2
> script/script.c:65: free 0x81fff47f00
> script/script.c:65: free 0x81fff483c0
> script/script.c:65: free 0x81fff48400
> script/script.c:65: free 0x81fff47f40
> ...
>
> script/script.c:65: free 0x81fff49440
> script/script.c:65: free 0x81fff494a0
> script/script.c:65: free 0x81fff494e0
> script/script.c:65: free 0x81fff49600
> script/script.c:65: free 0x81fff49640
> kern/disk.c:295: Closing `hd0'.
> disk/efi/efidisk.c:540: closing hd0
> [0m[30m[40m[2J[01;01H[0m[37m[40m[02;30HGNU GRUB  version 2.11
>
> [01C/--------------------------------------------------------------------=
--------\[05;02H|[76C|[06;02H|[76C|[07;02H|[76C|[08;02H|[76C|[09;02H|[76C|[=
10;02H|[76C|[11;02H|[76C|[12;02H|[76C|[13;02H|[76C|[14;02H|[76C|[15;02H|[76=
C|[16;02H|[76C|[17;02H|[76C|[18;02H\---------------------------------------=
-------------------------------------/[19;02H[20;02H
>    Use the ^ and v keys to select which entry is highlighted.
>       Press enter to boot the selected OS, `e' to edit the commands
>       before booting or `c' for a command-line.
>  [05;80H
> [0m[30m[47m[05;03H*SGI-575 BusyBox
>                     [0m[37m[40m[01D[06;03H
>                                           [01D[07;03H
>                                                       [01D[08;03H
>
> [01D[09;03H
>             [01D[10;03H
>                         [01D[11;03H
>                                     [01D[12;03H
>                                                 [01D[13;03H
>                                                             [01D[14;03H
>
> [01D[15;03H
>             [01D[16;03H
>                         [01D[17;03H
>                                     [01D[02C
> [05;78H[23;01H   The highlighted entry will be executed automatically in
> 1s.                 [05;78H[23;01H   The highlighted entry will be execut=
ed
> automatically in 0s.                 [05;78H[0m[30m[40m[2J[01;01H[0m[37m[=
40m
>   Booting `SGI-575 BusyBox'
>
> script/lexer.c:336: token 288 text [setparams]
> script/script.c:50: malloc 0x81fff4a6a0
> script/script.c:50: malloc 0x81fff4a660
> script/script.c:163: arglist
> script/script.c:50: malloc 0x81fff4a600
> script/lexer.c:336: token 289 text []
> script/script.c:50: malloc 0x81fff4a420
> script/script.c:50: malloc 0x81fff4a3e0
> script/lexer.c:336: token 289 text [SGI-575 BusyBox]
> script/script.c:50: malloc 0x81fff4a380
> script/script.c:50: malloc 0x81fff4a340
> script/lexer.c:336: token 289 text []
> script/script.c:50: malloc 0x81fff4a2e0
> script/script.c:50: malloc 0x81fff4a2a0
> script/script.c:163: arglist
> script/script.c:50: malloc 0x81fff4a240
> script/lexer.c:336: token 259 text []
> script/script.c:50: malloc 0x81fff4a1e0
> script/script.c:50: malloc 0x81fff4a1a0
> script/script.c:198: cmdline
> script/script.c:50: malloc 0x81fff4a140
> script/lexer.c:336: token 0 text []
> script/script.c:50: malloc 0x81fff4a7c0
> script/script.c:50: malloc 0x81fff4a780
> script/script.c:294: append command
> script/script.c:50: malloc 0x81fff4a740
> kern/verifiers.c:212: string: setparams SGI-575 BusyBox, type: 2
> script/script.c:65: free 0x81fff4a740
> script/script.c:65: free 0x81fff4a780
> ...
>
> script/script.c:65: free 0x81fff4a660
> script/script.c:65: free 0x81fff4a6a0
> script/lexer.c:336: token 288 text [linux]
> script/script.c:50: malloc 0x81fff4a7c0
> script/script.c:50: malloc 0x81fff4a5c0
> script/script.c:163: arglist
> script/script.c:50: malloc 0x81fff4a560
> script/lexer.c:336: token 289 text [/Image]
> script/script.c:50: malloc 0x81fff4a380
> script/script.c:50: malloc 0x81fff4a340
> script/script.c:163: arglist
> script/script.c:50: malloc 0x81fff4a2e0
> script/lexer.c:336: token 289 text [acpi=3Dforce]
> script/script.c:50: malloc 0x81fff4a280
> script/script.c:50: malloc 0x81fff4a240
> script/script.c:163: arglist
> script/script.c:50: malloc 0x81fff4a1e0
> script/lexer.c:336: token 289 text [console=3DttyAMA0,115200]
> script/script.c:50: malloc 0x81fff4a180
> script/script.c:50: malloc 0x81fff4a120
> script/script.c:163: arglist
> script/script.c:50: malloc 0x81fff4a0c0
> script/lexer.c:336: token 289 text [ip=3Ddhcp]
> script/script.c:50: malloc 0x81fff4a060
> script/script.c:50: malloc 0x81fff4a020
> script/script.c:163: arglist
> script/script.c:50: malloc 0x81fff49fc0
> script/lexer.c:336: token 289 text
> [root=3DPARTUUID=3D9c53a91b-e182-4ff1-aeac-6ee2c432ae94]
> script/script.c:50: malloc 0x81fff49d00
> script/script.c:50: malloc 0x81fff49c80
> script/script.c:163: arglist
> script/script.c:50: malloc 0x81fff49c20
> script/lexer.c:336: token 288 text [rootwait]
> script/script.c:50: malloc 0x81fff49bc0
> script/script.c:50: malloc 0x81fff49b80
> script/script.c:163: arglist
> script/script.c:50: malloc 0x81fff49b20
> script/lexer.c:336: token 288 text [verbose]
> script/script.c:50: malloc 0x81fff49ac0
> script/script.c:50: malloc 0x81fff49a80
> script/script.c:163: arglist
> script/script.c:50: malloc 0x81fff49a20
> script/lexer.c:336: token 288 text [debug]
> script/script.c:50: malloc 0x81fff499c0
> script/script.c:50: malloc 0x81fff49980
> script/script.c:163: arglist
> script/script.c:50: malloc 0x81fff49920
> script/lexer.c:336: token 259 text []
> script/script.c:50: malloc 0x81fff498c0
> script/script.c:50: malloc 0x81fff49880
> script/script.c:198: cmdline
> script/script.c:50: malloc 0x81fff49820
> script/lexer.c:336: token 0 text []
> script/script.c:50: malloc 0x81fff4a760
> script/script.c:50: malloc 0x81fff4a720
> script/script.c:294: append command
> script/script.c:50: malloc 0x81fff4a6e0
> kern/verifiers.c:212: string: linux /Image acpi=3Dforce
> console=3DttyAMA0,115200 ip=3Ddhcp
> root=3DPARTUUID=3D9c53a91b-e182-4ff1-aeac-6ee2c432ae94 rootwait verbose d=
ebug,
> type: 2
> kern/disk.c:196: Opening `hd0,gpt2'...
> disk/efi/efidisk.c:482: opening hd0
> disk/efi/efidisk.c:511: m =3D 0xfe6e8dc0, last block =3D 6efff, block siz=
e =3D
> 200, io align =3D 0
> disk/efi/efidisk.c:531: opening hd0 succeeded
> partmap/gpt.c:93: Read a valid GPT header
> partmap/gpt.c:115: GPT entry 0: start=3D2048, length=3D40959
> partmap/gpt.c:115: GPT entry 1: start=3D43008, length=3D409599
> kern/fs.c:56: Detecting ext2...
> kern/verifiers.c:88: file: /Image type: 3
> disk/efi/efidisk.c:593: reading 0x40 sectors at the sector 0xcc40 from hd=
0
> disk/efi/efidisk.c:593: reading 0x40 sectors at the sector 0xcc80 from hd=
0
> disk/efi/efidisk.c:593: reading 0x40 sectors at the sector 0xccc0 from hd=
0
> disk/efi/efidisk.c:593: reading 0x40 sectors at the sector 0xcd00 from hd=
0
> disk/efi/efidisk.c:593: reading 0x40 sectors at the sector 0xcd40 from hd=
0
> ...
>
> disk/efi/efidisk.c:593: reading 0x40 sectors at the sector 0x1db80 from h=
d0
> disk/efi/efidisk.c:593: reading 0x40 sectors at the sector 0x1dbc0 from h=
d0
> disk/efi/efidisk.c:593: reading 0x40 sectors at the sector 0x1dc00 from h=
d0
> disk/efi/efidisk.c:593: reading 0x40 sectors at the sector 0x1dc40 from h=
d0
> disk/efi/efidisk.c:593: reading 0x40 sectors at the sector 0x1dc80 from h=
d0
> disk/efi/efidisk.c:593: reading 0x40 sectors at the sector 0x1dcc0 from h=
d0
> disk/efi/efidisk.c:593: reading 0x40 sectors at the sector 0x1dd00 from h=
d0
> kern/disk.c:295: Closing `hd0'.
> disk/efi/efidisk.c:540: closing hd0
> error: shim_lock protocol not found.
> script/script.c:65: free 0x81fff4a6e0
> script/script.c:65: free 0x81fff4a720
> script/script.c:65: free 0x81fff4a760
> script/script.c:65: free 0x81fff49820
> ...
>
> script/script.c:65: free 0x81fff4a560
> script/script.c:65: free 0x81fff4a5c0
> script/script.c:65: free 0x81fff4a7c0
> script/lexer.c:336: token 288 text [initrd]
> script/script.c:50: malloc 0x81fff4a660
> script/script.c:50: malloc 0x81fff4a620
> script/script.c:163: arglist
> script/script.c:50: malloc 0x81fff4a5c0
> script/lexer.c:336: token 289 text [/ramdisk-busybox.img]
> script/script.c:50: malloc 0x81fff4a3e0
> script/script.c:50: malloc 0x81fff4a380
> script/script.c:163: arglist
> script/script.c:50: malloc 0x81fff4a320
> script/lexer.c:336: token 259 text []
> script/script.c:50: malloc 0x81fff4a2c0
> script/script.c:50: malloc 0x81fff4a280
> script/script.c:198: cmdline
> script/script.c:50: malloc 0x81fff4a220
> script/lexer.c:336: token 0 text []
> script/script.c:50: malloc 0x81fff4a780
> script/script.c:50: malloc 0x81fff4a740
> script/script.c:294: append command
> script/script.c:50: malloc 0x81fff4a700
> kern/verifiers.c:212: string: initrd /ramdisk-busybox.img, type: 2
> error: you need to load the kernel first.
> script/script.c:65: free 0x81fff4a700
> script/script.c:65: free 0x81fff4a740
> script/script.c:65: free 0x81fff4a780
> ...
>
> script/script.c:65: free 0x81fff4a660
> script/lexer.c:336: token 259 text []
> script/script.c:50: malloc 0x81fff4a6a0
> script/script.c:50: malloc 0x81fff4a660
> script/lexer.c:336: token 0 text []
> script/script.c:50: malloc 0x81fff4a7c0
> script/script.c:50: malloc 0x81fff4a780
> script/script.c:65: free 0x81fff4a780
> script/script.c:65: free 0x81fff4a7c0
> script/script.c:65: free 0x81fff4a660
> script/script.c:65: free 0x81fff4a6a0
>
> Press any key to continue...
>
> >Daniel
>
> Thanks,
> Sayanta
>

--0000000000006e38fe05c69a700c
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto"><div>Hi,</div><div dir=3D"auto"><br></div><div dir=3D"aut=
o">The below mentioned commands are useful. Hence we need to debug this fur=
ther and establish further details about your setup.</div><div dir=3D"auto"=
><br></div><div dir=3D"auto">1) which keys are in DB? ( mokutil --db --list=
-enrolled )</div><div dir=3D"auto"><br></div><div dir=3D"auto">2) which key=
s are used to sign grub image? ( sbverify --list grub*.efi )</div><div dir=
=3D"auto"><br></div><div dir=3D"auto">3) which keys are used to sign grub i=
mage? ( sbverify --list Image )</div><div dir=3D"auto"><br></div><div dir=
=3D"auto">4) since shim verifier was not disabled during grub mkimage build=
, which Shim did you compile, with what toolchain, and which keys was it si=
gned with?</div><div dir=3D"auto"><br></div><div dir=3D"auto">5) if you don=
&#39;t want to use Shim (and loose ability for users to enroll their own ma=
chine owner key, and revoke grub via sbat revocation - if underlying firmwa=
re can do those things i.e. secure edk2 builds), you must create grub image=
 with disable shim lock verifier option.</div><div dir=3D"auto"><br></div><=
div dir=3D"auto">6) if you do not want to sbsign kernel image using secureb=
oot keys, you can alternative provide detached gpg signature and create gru=
b image with a gpg public key built-in.</div><div dir=3D"auto"><br></div><d=
iv dir=3D"auto">8) maybe there is some other way to verify kernel, i.e. you=
 could implement a new verifier module that that use calls to a prior stage=
 bootloader or firmware to verify kernel authenticity.</div><div dir=3D"aut=
o"><br></div><div dir=3D"auto">9) if you do not want to sign kernel at all =
in any way, you must disable secureboot at either firmware level (SecureBoo=
t variable) or shim/grub/linux-only level (MokSBState see mokutil --disable=
-validation). Because if firmware SecureBoot is on, and mokutil validation =
is on, loading unverifiable kernels is not supported in grub 2.06 thanks to=
 implementing lockdown.</div><div dir=3D"auto"><br></div><div dir=3D"auto">=
If the kernel is expected to be verifiable and yet fails to verify please p=
rovide further details. We have experienced buggy compilers, binutils, sbsi=
gn tooling which would produce invalid / unverifiable signatures in the pas=
t. Also we have seen buggy firmware that fail to verify correctly signed bi=
naries.</div><div dir=3D"auto"><br><div class=3D"gmail_quote" dir=3D"auto">=
<div dir=3D"ltr" class=3D"gmail_attr">On Thu, 8 Jul 2021, 08:05 Sayanta Pat=
tanayak, &lt;<a href=3D"mailto:Sayanta.Pattanayak@arm.com">Sayanta.Pattanay=
ak@arm.com</a>&gt; wrote:<br></div><blockquote class=3D"gmail_quote" style=
=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">Hi Danie=
l,<br>
<br>
Thanks for your reply and hope you had a great vacation.<br>
We use Upstream 2.06 tagged version. Mentioning below the Build Commands an=
d Console Output.<br>
<br>
&gt;-----Original Message-----<br>
&gt;From: Daniel Kiper &lt;<a href=3D"mailto:dkiper@net-space.pl" target=3D=
"_blank" rel=3D"noreferrer">dkiper@net-space.pl</a>&gt;<br>
&gt;Sent: Wednesday, July 7, 2021 6:45 PM<br>
&gt;To: Sayanta Pattanayak &lt;<a href=3D"mailto:Sayanta.Pattanayak@arm.com=
" target=3D"_blank" rel=3D"noreferrer">Sayanta.Pattanayak@arm.com</a>&gt;<b=
r>
&gt;Cc: <a href=3D"mailto:grub-devel@gnu.org" target=3D"_blank" rel=3D"nore=
ferrer">grub-devel@gnu.org</a>; nd &lt;<a href=3D"mailto:nd@arm.com" target=
=3D"_blank" rel=3D"noreferrer">nd@arm.com</a>&gt;; <a href=3D"mailto:javier=
m@redhat.com" target=3D"_blank" rel=3D"noreferrer">javierm@redhat.com</a>;<=
br>
&gt;<a href=3D"mailto:xnox@ubuntu.com" target=3D"_blank" rel=3D"noreferrer"=
>xnox@ubuntu.com</a>; <a href=3D"mailto:pjones@redhat.com" target=3D"_blank=
" rel=3D"noreferrer">pjones@redhat.com</a>; <a href=3D"mailto:leif@nuviainc=
.com" target=3D"_blank" rel=3D"noreferrer">leif@nuviainc.com</a><br>
&gt;Subject: Re: UEFI Secureboot not succeeding with Grub 2.06 and later ve=
rsion<br>
&gt;<br>
&gt;Hi Sayanta,<br>
&gt;<br>
&gt;Sorry for late reply but I am just recovering after vacation...<br>
&gt;<br>
&gt;CC-ing Javier, Dimitri, Peter and Leif.<br>
&gt;<br>
&gt;On Thu, Jul 01, 2021 at 03:23:03PM +0000, Sayanta Pattanayak wrote:<br>
&gt;&gt; Hi All,<br>
&gt;&gt; I am new to grub and UEFI secure boot and so a beginners question.=
<br>
&gt;&gt; UEFI secureboot on a Arm64 platform works fine with Grub 2.04 vers=
ion.<br>
&gt;&gt; The linux kernel image is authenticated and loaded. But the same w=
ith<br>
&gt;&gt; Grub 2.06 version does not progress - following error messages are=
<br>
&gt;&gt; displayed.<br>
&gt;&gt;<br>
&gt;&gt; error: shim_lock protocol not found.<br>
&gt;&gt; error: you need to load the kernel first.<br>
&gt;&gt;<br>
&gt;&gt; With reference of<br>
&gt;&gt; &quot;<a href=3D"https://www.mail-archive.com/help-grub@gnu.org/ms=
g05375.html" rel=3D"noreferrer noreferrer" target=3D"_blank">https://www.ma=
il-archive.com/help-grub@gnu.org/msg05375.html</a>&quot;,<br>
&gt;&gt; created Grub image with &quot;--disable-shim-lock&quot; option. Th=
is change<br>
&gt;&gt; solved the &quot;shim_lock&quot; error but then the following erro=
r message<br>
&gt;&gt; started appearing-<br>
&gt;&gt;<br>
&gt;&gt; error: verification requested but nobody cares: /Image.<br>
&gt;&gt; error: you need to load the kernel first.<br>
&gt;&gt; Press any key to continue...<br>
&gt;&gt;<br>
&gt;&gt; A large set of patches addressing bootHole vulnerability<br>
&gt;&gt; (<a href=3D"https://lists.gnu.org/archive/html/grub-devel/2021-03/=
msg00007.html" rel=3D"noreferrer noreferrer" target=3D"_blank">https://list=
s.gnu.org/archive/html/grub-devel/2021-03/msg00007.html</a>)<br>
&gt;&gt; have been merged in the Grub 2.06 version. Does this change the wa=
y<br>
&gt;&gt; images are signed or is there any other change introduced that<br>
&gt;&gt; required UEFI secure boot to be handled differently on the platfor=
m.<br>
&gt;&gt;<br>
&gt;&gt; Request any suggestion that would help validate UEFI secure boot w=
ith<br>
&gt;&gt; Grub 2.06 and later version.<br>
&gt;<br>
&gt;Do you use GRUB 2.06 upstream or a Linux distribution variant? If upstr=
eam<br>
&gt;could you provide us commands used to build the GRUB and console output=
<br>
&gt;when debug is enabled, i.e. &quot;set debug=3Dall&quot;?<br>
&gt;<br>
<br>
<br>
Commands used -<br>
<br>
./autogen.sh<br>
./configure STRIP=3Dgcc-arm-10.2-2020.11-x86_64-aarch64-none-linux-gnu/bin/=
aarch64-none-linux-gnu-strip --target=3Daarch64-none-linux-gnu --with-platf=
orm=3Defi --prefix=3Dgrub/output/ --disable-werror<br>
Make<br>
make -j $PARALLELISM install<br>
output/bin/grub-mkimage -v -c ${GRUB_PLAT_CONFIG_FILE} -o output/grubaa64.e=
fi -O arm64-efi -p &quot;&quot; part_gpt part_msdos ntfs ntfscomp hfsplus f=
at ext2 normal chain boot configfile linux help part_msdos terminal terminf=
o configfile lsefi search normal gettext loadenv read search_fs_file search=
_fs_uuid search_label<br>
<br>
<br>
<br>
Following is the console output when &quot;--disable-shim-lock&quot; Not us=
ed -<br>
<br>
[2J[04D[=3D3h[2J[09DPress ESCAPE for boot options ...........[Bds]Booting U=
EFI Non-Block Boot Device [Bds]Booting UEFI Misc Device [Bds]Booting UEFI M=
isc Device 2 Installed Fat filesystem on FE6E9318 Loading driver at 0x000F9=
264000 EntryPoint=3D0x000F9265000 Loading driver at 0x000F9264000 EntryPoin=
t=3D0x000F9265000 [0m[30m[47mWelcome to GRUB!<br>
<br>
[0m[37m[40mscript/script.c:65: free 0x81fff49d60<br>
script/script.c:65: free 0x81fff49da0<br>
script/script.c:65: free 0x81fff49de0<br>
script/script.c:65: free 0x81fff497c0<br>
script/script.c:65: free 0x81fff49820<br>
script/script.c:65: free 0x81fff49860<br>
script/script.c:65: free 0x81fff498c0<br>
script/script.c:65: free 0x81fff49920<br>
script/script.c:65: free 0x81fff49b40<br>
script/script.c:65: free 0x81fff49960<br>
script/script.c:65: free 0x81fff499a0<br>
script/script.c:65: free 0x81fff49a00<br>
script/script.c:65: free 0x81fff49a40<br>
script/script.c:65: free 0x81fff49c20<br>
script/script.c:65: free 0x81fff49c80<br>
script/script.c:65: free 0x81fff49cc0<br>
script/lexer.c:336: token 288 text [set]<br>
script/script.c:50: malloc 0x81fff49cc0<br>
script/script.c:50: malloc 0x81fff49c80<br>
script/script.c:163: arglist<br>
script/script.c:50: malloc 0x81fff49c20<br>
script/lexer.c:336: token 289 text [term=3D]<br>
script/script.c:50: malloc 0x81fff49a40<br>
script/script.c:50: malloc 0x81fff49a00<br>
script/lexer.c:336: token 289 text [vt100]<br>
script/script.c:50: malloc 0x81fff499a0<br>
script/script.c:50: malloc 0x81fff49960<br>
script/lexer.c:336: token 289 text []<br>
script/script.c:50: malloc 0x81fff49900<br>
script/script.c:50: malloc 0x81fff498c0<br>
script/script.c:163: arglist<br>
script/script.c:50: malloc 0x81fff49860<br>
script/lexer.c:336: token 259 text []<br>
script/script.c:50: malloc 0x81fff49800<br>
script/script.c:50: malloc 0x81fff497c0<br>
script/script.c:198: cmdline<br>
script/script.c:50: malloc 0x81fff49760<br>
script/lexer.c:336: token 0 text []<br>
script/script.c:50: malloc 0x81fff49de0<br>
script/script.c:50: malloc 0x81fff49da0<br>
script/script.c:294: append command<br>
script/script.c:50: malloc 0x81fff49d60<br>
kern/verifiers.c:212: string: set term=3Dvt100, type: 2<br>
script/script.c:65: free 0x81fff49d60<br>
script/script.c:65: free 0x81fff49da0<br>
...<br>
<br>
script/script.c:294: append command<br>
script/script.c:50: malloc 0x81fff49d60<br>
kern/verifiers.c:212: string: set timeout=3D1, type: 2<br>
script/script.c:65: free 0x81fff49d60<br>
...<br>
<br>
script/script.c:65: free 0x81fff49cc0<br>
script/lexer.c:336: token 288 text [search]<br>
script/script.c:50: malloc 0x81fff49de0<br>
script/script.c:50: malloc 0x81fff49c60<br>
script/script.c:163: arglist<br>
script/script.c:50: malloc 0x81fff49c00<br>
script/lexer.c:336: token 289 text [--set=3Droot]<br>
script/script.c:50: malloc 0x81fff49a20<br>
script/script.c:50: malloc 0x81fff499e0<br>
script/script.c:163: arglist<br>
script/script.c:50: malloc 0x81fff49980<br>
script/lexer.c:336: token 289 text [--fs-uuid]<br>
script/script.c:50: malloc 0x81fff49920<br>
script/script.c:50: malloc 0x81fff498e0<br>
script/script.c:163: arglist<br>
script/script.c:50: malloc 0x81fff49880<br>
script/lexer.c:336: token 289 text [535add81-5875-4b4a-b44a-464aee5f5cbd]<b=
r>
script/script.c:50: malloc 0x81fff496e0<br>
script/script.c:50: malloc 0x81fff49680<br>
script/script.c:163: arglist<br>
script/script.c:50: malloc 0x81fff49620<br>
script/lexer.c:336: token 259 text []<br>
script/script.c:50: malloc 0x81fff495c0<br>
script/script.c:50: malloc 0x81fff49580<br>
script/script.c:198: cmdline<br>
script/script.c:50: malloc 0x81fff49520<br>
script/lexer.c:336: token 0 text []<br>
script/script.c:50: malloc 0x81fff49d80<br>
script/script.c:50: malloc 0x81fff49d40<br>
script/script.c:294: append command<br>
script/script.c:50: malloc 0x81fff49d00<br>
kern/verifiers.c:212: string: search --set=3Droot --fs-uuid 535add81-5875-4=
b4a-b44a-464aee5f5cbd, type: 2<br>
disk/efi/efidisk.c:413: iterating hd0<br>
kern/disk.c:196: Opening `hd0&#39;...<br>
disk/efi/efidisk.c:482: opening hd0<br>
disk/efi/efidisk.c:511: m =3D 0xfe6e8dc0, last block =3D 6efff, block size =
=3D 200, io align =3D 0<br>
disk/efi/efidisk.c:531: opening hd0 succeeded<br>
kern/fs.c:56: Detecting ext2...<br>
kern/fs.c:78: ext2 detection failed.<br>
kern/fs.c:56: Detecting fat...<br>
kern/fs.c:78: fat detection failed.<br>
kern/fs.c:56: Detecting hfsplus...<br>
kern/fs.c:78: hfsplus detection failed.<br>
kern/fs.c:56: Detecting ntfs...<br>
kern/fs.c:78: ntfs detection failed.<br>
kern/disk.c:295: Closing `hd0&#39;.<br>
disk/efi/efidisk.c:540: closing hd0<br>
kern/disk.c:196: Opening `hd0&#39;...<br>
disk/efi/efidisk.c:482: opening hd0<br>
disk/efi/efidisk.c:511: m =3D 0xfe6e8dc0, last block =3D 6efff, block size =
=3D 200, io align =3D 0<br>
disk/efi/efidisk.c:531: opening hd0 succeeded<br>
partmap/gpt.c:93: Read a valid GPT header<br>
partmap/gpt.c:115: GPT entry 0: start=3D2048, length=3D40959<br>
partmap/msdos.c:184: partition 0: flag 0x0, type 0x0, start 0x0, len 0x0<br=
>
partmap/msdos.c:184: partition 1: flag 0x0, type 0x0, start 0x0, len 0x0<br=
>
partmap/msdos.c:184: partition 2: flag 0x0, type 0x0, start 0x0, len 0x0<br=
>
partmap/msdos.c:184: partition 3: flag 0x0, type 0x0, start 0x0, len 0x0<br=
>
partmap/gpt.c:115: GPT entry 1: start=3D43008, length=3D409599<br>
disk/efi/efidisk.c:593: reading 0x40 sectors at the sector 0xa800 from hd0<=
br>
kern/disk.c:295: Closing `hd0&#39;.<br>
disk/efi/efidisk.c:540: closing hd0<br>
kern/disk.c:196: Opening `hd0,gpt2&#39;...<br>
disk/efi/efidisk.c:482: opening hd0<br>
disk/efi/efidisk.c:511: m =3D 0xfe6e8dc0, last block =3D 6efff, block size =
=3D 200, io align =3D 0<br>
disk/efi/efidisk.c:531: opening hd0 succeeded<br>
partmap/gpt.c:93: Read a valid GPT header<br>
partmap/gpt.c:115: GPT entry 0: start=3D2048, length=3D40959<br>
partmap/gpt.c:115: GPT entry 1: start=3D43008, length=3D409599<br>
kern/fs.c:56: Detecting ext2...<br>
disk/efi/efidisk.c:593: reading 0x40 sectors at the sector 0xaa00 from hd0<=
br>
disk/efi/efidisk.c:593: reading 0x40 sectors at the sector 0xac00 from hd0<=
br>
kern/disk.c:295: Closing `hd0&#39;.<br>
disk/efi/efidisk.c:540: closing hd0<br>
script/script.c:65: free 0x81fff49d00<br>
script/script.c:65: free 0x81fff49d40<br>
...<br>
<br>
script/script.c:65: free 0x81fff49de0<br>
script/lexer.c:336: token 259 text []<br>
script/script.c:50: malloc 0x81fff49cc0<br>
script/script.c:50: malloc 0x81fff49c80<br>
script/lexer.c:336: token 0 text []<br>
script/script.c:50: malloc 0x81fff49de0<br>
script/script.c:50: malloc 0x81fff49da0<br>
script/script.c:65: free 0x81fff49da0<br>
script/script.c:65: free 0x81fff49de0<br>
script/script.c:65: free 0x81fff49c80<br>
script/script.c:65: free 0x81fff49cc0<br>
script/lexer.c:336: token 288 text [menuentry]<br>
script/script.c:50: malloc 0x81fff49cc0<br>
script/script.c:50: malloc 0x81fff49c80<br>
script/script.c:163: arglist<br>
script/script.c:50: malloc 0x81fff49c20<br>
script/lexer.c:336: token 289 text []<br>
script/script.c:50: malloc 0x81fff49a40<br>
script/script.c:50: malloc 0x81fff49a00<br>
script/lexer.c:336: token 289 text [SGI-575 BusyBox]<br>
script/script.c:50: malloc 0x81fff499a0<br>
script/script.c:50: malloc 0x81fff49960<br>
script/lexer.c:336: token 289 text []<br>
script/script.c:50: malloc 0x81fff49900<br>
script/script.c:50: malloc 0x81fff498c0<br>
script/script.c:163: arglist<br>
script/script.c:50: malloc 0x81fff49860<br>
script/lexer.c:336: token 266 text [{]<br>
script/script.c:50: malloc 0x81fff49800<br>
script/script.c:50: malloc 0x81fff497c0<br>
script/lexer.c:336: token 259 text []<br>
script/script.c:50: malloc 0x81fff49640<br>
script/script.c:50: malloc 0x81fff49600<br>
script/lexer.c:336: token 288 text [linux]<br>
script/script.c:50: malloc 0x81fff494e0<br>
script/script.c:50: malloc 0x81fff494a0<br>
script/script.c:163: arglist<br>
script/script.c:50: malloc 0x81fff49440<br>
script/lexer.c:336: token 289 text [/Image]<br>
script/script.c:50: malloc 0x81fff49320<br>
script/script.c:50: malloc 0x81fff492e0<br>
script/script.c:163: arglist<br>
script/script.c:50: malloc 0x81fff49280<br>
script/lexer.c:336: token 289 text [acpi=3Dforce]<br>
script/script.c:50: malloc 0x81fff49220<br>
script/script.c:50: malloc 0x81fff491e0<br>
script/script.c:163: arglist<br>
script/script.c:50: malloc 0x81fff49180<br>
script/lexer.c:336: token 289 text [console=3DttyAMA0,115200]<br>
script/script.c:50: malloc 0x81fff49120<br>
script/script.c:50: malloc 0x81fff490c0<br>
script/script.c:163: arglist<br>
script/script.c:50: malloc 0x81fff49060<br>
script/lexer.c:336: token 289 text [ip=3Ddhcp]<br>
script/script.c:50: malloc 0x81fff49000<br>
script/script.c:50: malloc 0x81fff48fc0<br>
script/script.c:163: arglist<br>
script/script.c:50: malloc 0x81fff48f60<br>
script/lexer.c:336: token 289 text<br>
[root=3DPARTUUID=3D9c53a91b-e182-4ff1-aeac-6ee2c432ae94]<br>
script/script.c:50: malloc 0x81fff48da0<br>
script/script.c:50: malloc 0x81fff48d20<br>
script/script.c:163: arglist<br>
script/script.c:50: malloc 0x81fff48cc0<br>
script/lexer.c:336: token 288 text [rootwait]<br>
script/script.c:50: malloc 0x81fff48c60<br>
script/script.c:50: malloc 0x81fff48c20<br>
script/script.c:163: arglist<br>
script/script.c:50: malloc 0x81fff48bc0<br>
script/lexer.c:336: token 288 text [verbose]<br>
script/script.c:50: malloc 0x81fff48b60<br>
script/script.c:50: malloc 0x81fff48b20<br>
script/script.c:163: arglist<br>
script/script.c:50: malloc 0x81fff48ac0<br>
script/lexer.c:336: token 288 text [debug]<br>
script/script.c:50: malloc 0x81fff48a60<br>
script/script.c:50: malloc 0x81fff48a20<br>
script/script.c:163: arglist<br>
script/script.c:50: malloc 0x81fff489c0<br>
script/lexer.c:336: token 259 text []<br>
script/script.c:50: malloc 0x81fff48960<br>
script/script.c:50: malloc 0x81fff48920<br>
script/script.c:198: cmdline<br>
script/script.c:50: malloc 0x81fff488c0<br>
script/script.c:294: append command<br>
script/script.c:50: malloc 0x81fff48880<br>
script/lexer.c:336: token 288 text [initrd]<br>
script/script.c:50: malloc 0x81fff48720<br>
script/script.c:50: malloc 0x81fff486e0<br>
script/script.c:163: arglist<br>
script/script.c:50: malloc 0x81fff48680<br>
script/lexer.c:336: token 289 text [/ramdisk-busybox.img]<br>
script/script.c:50: malloc 0x81fff48620<br>
script/script.c:50: malloc 0x81fff485c0<br>
script/script.c:163: arglist<br>
script/script.c:50: malloc 0x81fff48560<br>
script/lexer.c:336: token 259 text []<br>
script/script.c:50: malloc 0x81fff48500<br>
script/script.c:50: malloc 0x81fff484c0<br>
script/script.c:198: cmdline<br>
script/script.c:50: malloc 0x81fff48460<br>
script/script.c:294: append command<br>
script/lexer.c:336: token 267 text [}]<br>
script/script.c:50: malloc 0x81fff48300<br>
script/script.c:50: malloc 0x81fff482c0<br>
script/script.c:50: malloc 0x81fff481e0<br>
script/script.c:50: malloc 0x81fff49760<br>
script/script.c:50: malloc 0x81fff48100<br>
script/script.c:163: arglist<br>
script/script.c:50: malloc 0x81fff48040<br>
script/script.c:198: cmdline<br>
script/script.c:50: malloc 0x81fff47fe0<br>
script/lexer.c:336: token 259 text []<br>
script/script.c:50: malloc 0x81fff47f80<br>
script/script.c:50: malloc 0x81fff47f40<br>
script/lexer.c:336: token 0 text []<br>
script/script.c:50: malloc 0x81fff48400<br>
script/script.c:50: malloc 0x81fff483c0<br>
script/script.c:294: append command<br>
script/script.c:50: malloc 0x81fff47f00<br>
kern/verifiers.c:212: string: menuentry SGI-575 BusyBox {<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 linux /Image acpi=3Dforce console=3DttyAMA0,115=
200 ip=3Ddhcp<br>
root=3DPARTUUID=3D9c53a91b-e182-4ff1-aeac-6ee2c432ae94 rootwait verbose deb=
ug<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 initrd /ramdisk-busybox.img<br>
}, type: 2<br>
script/script.c:65: free 0x81fff47f00<br>
script/script.c:65: free 0x81fff483c0<br>
script/script.c:65: free 0x81fff48400<br>
script/script.c:65: free 0x81fff47f40<br>
...<br>
<br>
script/script.c:65: free 0x81fff49440<br>
script/script.c:65: free 0x81fff494a0<br>
script/script.c:65: free 0x81fff494e0<br>
script/script.c:65: free 0x81fff49600<br>
script/script.c:65: free 0x81fff49640<br>
kern/disk.c:295: Closing `hd0&#39;.<br>
disk/efi/efidisk.c:540: closing hd0<br>
[0m[30m[40m[2J[01;01H[0m[37m[40m[02;30HGNU GRUB=C2=A0 version 2.11<br>
<br>
[01C/----------------------------------------------------------------------=
------\[05;02H|[76C|[06;02H|[76C|[07;02H|[76C|[08;02H|[76C|[09;02H|[76C|[10=
;02H|[76C|[11;02H|[76C|[12;02H|[76C|[13;02H|[76C|[14;02H|[76C|[15;02H|[76C|=
[16;02H|[76C|[17;02H|[76C|[18;02H\-----------------------------------------=
-----------------------------------/[19;02H[20;02H=C2=A0 =C2=A0 =C2=A0Use t=
he ^ and v keys to select which entry is highlighted.=C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 <br>
=C2=A0 =C2=A0 =C2=A0 Press enter to boot the selected OS, `e&#39; to edit t=
he commands=C2=A0 =C2=A0 =C2=A0 =C2=A0<br>
=C2=A0 =C2=A0 =C2=A0 before booting or `c&#39; for a command-line.=C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0[05;80H <br>
[0m[30m[47m[05;03H*SGI-575 BusyBox=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 [0m[37m[40m[01D[06;03H=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 [01D[07;03H=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 [01D[=
08;03H=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 [01D[09;03H=C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 [01D[10;03H=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 [01D[11;03H=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 [01D[=
12;03H=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 [01D[13;03H=C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 [01D[14;03H=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 [01D[15;03H=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 [01D[=
16;03H=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 [01D[17;03H=C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 [01D[02C<br>
[05;78H[23;01H=C2=A0 =C2=A0The highlighted entry will be executed automatic=
ally in 1s.=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0[0=
5;78H[23;01H=C2=A0 =C2=A0The highlighted entry will be executed automatical=
ly in 0s.=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0[05;=
78H[0m[30m[40m[2J[01;01H[0m[37m[40m<br>
=C2=A0 Booting `SGI-575 BusyBox&#39;<br>
<br>
script/lexer.c:336: token 288 text [setparams]<br>
script/script.c:50: malloc 0x81fff4a6a0<br>
script/script.c:50: malloc 0x81fff4a660<br>
script/script.c:163: arglist<br>
script/script.c:50: malloc 0x81fff4a600<br>
script/lexer.c:336: token 289 text []<br>
script/script.c:50: malloc 0x81fff4a420<br>
script/script.c:50: malloc 0x81fff4a3e0<br>
script/lexer.c:336: token 289 text [SGI-575 BusyBox]<br>
script/script.c:50: malloc 0x81fff4a380<br>
script/script.c:50: malloc 0x81fff4a340<br>
script/lexer.c:336: token 289 text []<br>
script/script.c:50: malloc 0x81fff4a2e0<br>
script/script.c:50: malloc 0x81fff4a2a0<br>
script/script.c:163: arglist<br>
script/script.c:50: malloc 0x81fff4a240<br>
script/lexer.c:336: token 259 text []<br>
script/script.c:50: malloc 0x81fff4a1e0<br>
script/script.c:50: malloc 0x81fff4a1a0<br>
script/script.c:198: cmdline<br>
script/script.c:50: malloc 0x81fff4a140<br>
script/lexer.c:336: token 0 text []<br>
script/script.c:50: malloc 0x81fff4a7c0<br>
script/script.c:50: malloc 0x81fff4a780<br>
script/script.c:294: append command<br>
script/script.c:50: malloc 0x81fff4a740<br>
kern/verifiers.c:212: string: setparams SGI-575 BusyBox, type: 2<br>
script/script.c:65: free 0x81fff4a740<br>
script/script.c:65: free 0x81fff4a780<br>
...<br>
<br>
script/script.c:65: free 0x81fff4a660<br>
script/script.c:65: free 0x81fff4a6a0<br>
script/lexer.c:336: token 288 text [linux]<br>
script/script.c:50: malloc 0x81fff4a7c0<br>
script/script.c:50: malloc 0x81fff4a5c0<br>
script/script.c:163: arglist<br>
script/script.c:50: malloc 0x81fff4a560<br>
script/lexer.c:336: token 289 text [/Image]<br>
script/script.c:50: malloc 0x81fff4a380<br>
script/script.c:50: malloc 0x81fff4a340<br>
script/script.c:163: arglist<br>
script/script.c:50: malloc 0x81fff4a2e0<br>
script/lexer.c:336: token 289 text [acpi=3Dforce]<br>
script/script.c:50: malloc 0x81fff4a280<br>
script/script.c:50: malloc 0x81fff4a240<br>
script/script.c:163: arglist<br>
script/script.c:50: malloc 0x81fff4a1e0<br>
script/lexer.c:336: token 289 text [console=3DttyAMA0,115200]<br>
script/script.c:50: malloc 0x81fff4a180<br>
script/script.c:50: malloc 0x81fff4a120<br>
script/script.c:163: arglist<br>
script/script.c:50: malloc 0x81fff4a0c0<br>
script/lexer.c:336: token 289 text [ip=3Ddhcp]<br>
script/script.c:50: malloc 0x81fff4a060<br>
script/script.c:50: malloc 0x81fff4a020<br>
script/script.c:163: arglist<br>
script/script.c:50: malloc 0x81fff49fc0<br>
script/lexer.c:336: token 289 text<br>
[root=3DPARTUUID=3D9c53a91b-e182-4ff1-aeac-6ee2c432ae94]<br>
script/script.c:50: malloc 0x81fff49d00<br>
script/script.c:50: malloc 0x81fff49c80<br>
script/script.c:163: arglist<br>
script/script.c:50: malloc 0x81fff49c20<br>
script/lexer.c:336: token 288 text [rootwait]<br>
script/script.c:50: malloc 0x81fff49bc0<br>
script/script.c:50: malloc 0x81fff49b80<br>
script/script.c:163: arglist<br>
script/script.c:50: malloc 0x81fff49b20<br>
script/lexer.c:336: token 288 text [verbose]<br>
script/script.c:50: malloc 0x81fff49ac0<br>
script/script.c:50: malloc 0x81fff49a80<br>
script/script.c:163: arglist<br>
script/script.c:50: malloc 0x81fff49a20<br>
script/lexer.c:336: token 288 text [debug]<br>
script/script.c:50: malloc 0x81fff499c0<br>
script/script.c:50: malloc 0x81fff49980<br>
script/script.c:163: arglist<br>
script/script.c:50: malloc 0x81fff49920<br>
script/lexer.c:336: token 259 text []<br>
script/script.c:50: malloc 0x81fff498c0<br>
script/script.c:50: malloc 0x81fff49880<br>
script/script.c:198: cmdline<br>
script/script.c:50: malloc 0x81fff49820<br>
script/lexer.c:336: token 0 text []<br>
script/script.c:50: malloc 0x81fff4a760<br>
script/script.c:50: malloc 0x81fff4a720<br>
script/script.c:294: append command<br>
script/script.c:50: malloc 0x81fff4a6e0<br>
kern/verifiers.c:212: string: linux /Image acpi=3Dforce console=3DttyAMA0,1=
15200 ip=3Ddhcp root=3DPARTUUID=3D9c53a91b-e182-4ff1-aeac-6ee2c432ae94 root=
wait verbose debug, type: 2<br>
kern/disk.c:196: Opening `hd0,gpt2&#39;...<br>
disk/efi/efidisk.c:482: opening hd0<br>
disk/efi/efidisk.c:511: m =3D 0xfe6e8dc0, last block =3D 6efff, block size =
=3D 200, io align =3D 0<br>
disk/efi/efidisk.c:531: opening hd0 succeeded<br>
partmap/gpt.c:93: Read a valid GPT header<br>
partmap/gpt.c:115: GPT entry 0: start=3D2048, length=3D40959<br>
partmap/gpt.c:115: GPT entry 1: start=3D43008, length=3D409599<br>
kern/fs.c:56: Detecting ext2...<br>
kern/verifiers.c:88: file: /Image type: 3<br>
disk/efi/efidisk.c:593: reading 0x40 sectors at the sector 0xcc40 from hd0<=
br>
disk/efi/efidisk.c:593: reading 0x40 sectors at the sector 0xcc80 from hd0<=
br>
disk/efi/efidisk.c:593: reading 0x40 sectors at the sector 0xccc0 from hd0<=
br>
disk/efi/efidisk.c:593: reading 0x40 sectors at the sector 0xcd00 from hd0<=
br>
disk/efi/efidisk.c:593: reading 0x40 sectors at the sector 0xcd40 from hd0 =
...<br>
<br>
disk/efi/efidisk.c:593: reading 0x40 sectors at the sector 0x1db80 from hd0=
<br>
disk/efi/efidisk.c:593: reading 0x40 sectors at the sector 0x1dbc0 from hd0=
<br>
disk/efi/efidisk.c:593: reading 0x40 sectors at the sector 0x1dc00 from hd0=
<br>
disk/efi/efidisk.c:593: reading 0x40 sectors at the sector 0x1dc40 from hd0=
<br>
disk/efi/efidisk.c:593: reading 0x40 sectors at the sector 0x1dc80 from hd0=
<br>
disk/efi/efidisk.c:593: reading 0x40 sectors at the sector 0x1dcc0 from hd0=
<br>
disk/efi/efidisk.c:593: reading 0x40 sectors at the sector 0x1dd00 from hd0=
<br>
kern/disk.c:295: Closing `hd0&#39;.<br>
disk/efi/efidisk.c:540: closing hd0<br>
error: shim_lock protocol not found.<br>
script/script.c:65: free 0x81fff4a6e0<br>
script/script.c:65: free 0x81fff4a720<br>
script/script.c:65: free 0x81fff4a760<br>
script/script.c:65: free 0x81fff49820<br>
...<br>
<br>
script/script.c:65: free 0x81fff4a560<br>
script/script.c:65: free 0x81fff4a5c0<br>
script/script.c:65: free 0x81fff4a7c0<br>
script/lexer.c:336: token 288 text [initrd]<br>
script/script.c:50: malloc 0x81fff4a660<br>
script/script.c:50: malloc 0x81fff4a620<br>
script/script.c:163: arglist<br>
script/script.c:50: malloc 0x81fff4a5c0<br>
script/lexer.c:336: token 289 text [/ramdisk-busybox.img]<br>
script/script.c:50: malloc 0x81fff4a3e0<br>
script/script.c:50: malloc 0x81fff4a380<br>
script/script.c:163: arglist<br>
script/script.c:50: malloc 0x81fff4a320<br>
script/lexer.c:336: token 259 text []<br>
script/script.c:50: malloc 0x81fff4a2c0<br>
script/script.c:50: malloc 0x81fff4a280<br>
script/script.c:198: cmdline<br>
script/script.c:50: malloc 0x81fff4a220<br>
script/lexer.c:336: token 0 text []<br>
script/script.c:50: malloc 0x81fff4a780<br>
script/script.c:50: malloc 0x81fff4a740<br>
script/script.c:294: append command<br>
script/script.c:50: malloc 0x81fff4a700<br>
kern/verifiers.c:212: string: initrd /ramdisk-busybox.img, type: 2<br>
error: you need to load the kernel first.<br>
script/script.c:65: free 0x81fff4a700<br>
script/script.c:65: free 0x81fff4a740<br>
script/script.c:65: free 0x81fff4a780<br>
...<br>
<br>
script/script.c:65: free 0x81fff4a660<br>
script/lexer.c:336: token 259 text []<br>
script/script.c:50: malloc 0x81fff4a6a0<br>
script/script.c:50: malloc 0x81fff4a660<br>
script/lexer.c:336: token 0 text []<br>
script/script.c:50: malloc 0x81fff4a7c0<br>
script/script.c:50: malloc 0x81fff4a780<br>
script/script.c:65: free 0x81fff4a780<br>
script/script.c:65: free 0x81fff4a7c0<br>
script/script.c:65: free 0x81fff4a660<br>
script/script.c:65: free 0x81fff4a6a0<br>
<br>
Press any key to continue...<br>
<br>
&gt;Daniel<br>
<br>
Thanks,<br>
Sayanta<br>
</blockquote></div></div></div>

--0000000000006e38fe05c69a700c--

