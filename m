Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lyJB5-0001Bk-Na
	for mharc-grub-devel@gnu.org; Tue, 29 Jun 2021 15:13:51 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:45276)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <atishp@atishpatra.org>)
 id 1lyJB3-000165-MK
 for grub-devel@gnu.org; Tue, 29 Jun 2021 15:13:45 -0400
Received: from mail-yb1-xb2e.google.com ([2607:f8b0:4864:20::b2e]:42645)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <atishp@atishpatra.org>)
 id 1lyJB0-0005D6-N0
 for grub-devel@gnu.org; Tue, 29 Jun 2021 15:13:45 -0400
Received: by mail-yb1-xb2e.google.com with SMTP id o139so642173ybg.9
 for <grub-devel@gnu.org>; Tue, 29 Jun 2021 12:13:41 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=atishpatra.org; s=google;
 h=mime-version:references:in-reply-to:from:date:message-id:subject:to
 :cc:content-transfer-encoding;
 bh=TKJuib/YhR3igf8qmM0YT7NoakEaH+TprCA79qZQcPM=;
 b=euOOzSOz/QFpRt2pVKWSdrN5eRqGr9iXnalJCvc9ioBoUBEMlug1dnyS7CEgmJShjK
 fFfEt9epqHYSa80o6aober4NhGJlxL5/gCaKaste3rmG5elaZCPsD4XeAxaQLHd4q9Fp
 OHaL1I3sI747WMRpf7l6W3hovw58X3+Dm4uQc=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:mime-version:references:in-reply-to:from:date
 :message-id:subject:to:cc:content-transfer-encoding;
 bh=TKJuib/YhR3igf8qmM0YT7NoakEaH+TprCA79qZQcPM=;
 b=a6kUEOGjRZOvejzw8JfFZHJi/Pe9+Sppk0Dh1HbSggaPXw9I6DFE9DyslKit1yYKpM
 2JSu5hdNP/8RtN8N9RtisYbNgwIhQXloojB+aUb0958oz/9i2FPDwPoA1+d05uPHM2j5
 0SdSu20lfCyF3a1tLGP3hj4BqFDzBm4YbT/4dCsKUfUiKDsVhNY/2PwVGjjkWewXnK8F
 7n7BVTjrMwJlmm7RHs39MlHMURKCQAC2pTMiDLmsN44blEtI0DkhjhaL2iOaGk9x+X68
 vfv79IZ6BB1E8EX8AAJpljNmhhZNGu7MWGeNyQ++Dp81W+X9LvtUZ7IWPOszoepYdrv8
 CktA==
X-Gm-Message-State: AOAM5333h+e+kdzhfIYmxQ+yUNEaLj+bzoEHN7Kdy5Qz2ANigtCu7D1N
 2+2OtPd8tB9BuZNumqhTFzf5D+R7r2xfpFlb2uxPiCWbKFJy
X-Google-Smtp-Source: ABdhPJxbWHQJaEwGe6xS5ExBiK8Nxtb8pcV9vj6pNnOW9dalXolBWB7MgYuqWB/EBoiDpZvNT6J/IJJ5DjxWMZV1DuY=
X-Received: by 2002:a5b:f0a:: with SMTP id x10mr39659661ybr.447.1624994020283; 
 Tue, 29 Jun 2021 12:13:40 -0700 (PDT)
MIME-Version: 1.0
References: <20210602211235.377366-1-arei@altlinux.org>
 <8735t4lct1.fsf@igel.home>
 <cddb3cba-1e6e-1002-5b21-7489c34ed2e9@gmx.de>
 <cdfa11dd-a170-b8e7-6952-139d663bd6d3@gmx.de>
In-Reply-To: <cdfa11dd-a170-b8e7-6952-139d663bd6d3@gmx.de>
From: Atish Patra <atishp@atishpatra.org>
Date: Tue, 29 Jun 2021 12:13:28 -0700
Message-ID: <CAOnJCUJ0LuDvE12-Fw_NjWf2PViWvf3HLj3ZkbJBsXWum=TBxA@mail.gmail.com>
Subject: Re: [PATCH v2 0/7] Add LoadFile2 and riscv Linux loader
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Andreas Schwab <schwab@linux-m68k.org>, Atish Patra <Atish.Patra@wdc.com>, 
 Daniel Kiper <dkiper@net-space.pl>,
 Leif Lindholm <leif.lindholm@linaro.org>, 
 Nikita Ermakov <arei@altlinux.org>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>, 
 Ard Biesheuvel <ardb@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::b2e;
 envelope-from=atishp@atishpatra.org; helo=mail-yb1-xb2e.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Tue, 29 Jun 2021 19:13:45 -0000

On Mon, Jun 28, 2021 at 2:24 PM Heinrich Schuchardt <xypron.glpk@gmx.de> wr=
ote:
>
>
> +cc Ard Biesheuvel <ardb@kernel.org>
>
> Ard, please see question for you below.
>
> On 6/27/21 11:01 PM, Heinrich Schuchardt wrote:
> > On 6/26/21 8:07 PM, Andreas Schwab wrote:
> >> On Jun 03 2021, Nikita Ermakov wrote:
> >>
> >>> This series contains patches to add support for LoadFile2 protocol to
> >>> load
> >>> initrd on EFI systems. Also it contains patches to load Linux kernel
> >>> with EFI
> >>> stub on riscv platforms and unites arm and riscv codes together into
> >>> common
> >>> loader code for EFI systems.
> >>
> >> That doesn't work with a CD image.  When I try to run
> >> http://download.opensuse.org/ports/riscv/tumbleweed/iso/openSUSE-Tumbl=
eweed-NET-riscv64-Media.iso
> >>
> >> with qemu, the initrd fails to load.
> >
> > Please, indicate how you built u-boot.bin.
> >
> >>
> >> $ qemu-system-riscv64 -M virt -nographic -serial mon:stdio -smp 4 -m
> >> 8g -kernel u-boot.bin -drive
> >> format=3Draw,if=3Dvirtio,media=3Dcdrom,file=3DopenSUSE-Tumbleweed-NET-=
riscv64-Media.iso
> >>
> >
> > This command results in an error
> >
> > qemu-system-riscv64: warning:
> > No -bios option specified. Not loading a firmware.
> >
> > Please, provide a repo with the GRUB code you have been compiling.
> >
> >>
> >> OpenSBI v0.9
> >>     ____                    _____ ____ _____
> >>    / __ \                  / ____|  _ \_   _|
> >>   | |  | |_ __   ___ _ __ | (___ | |_) || |
> >>   | |  | | '_ \ / _ \ '_ \ \___ \|  _ < | |
> >>   | |__| | |_) |  __/ | | |____) | |_) || |_
> >>    \____/| .__/ \___|_| |_|_____/|____/_____|
> >>          | |
> >>          |_|
> >>
> >> Platform Name             : riscv-virtio,qemu
> >> Platform Features         : timer,mfdeleg
> >> Platform HART Count       : 4
> >> Firmware Base             : 0x80000000
> >> Firmware Size             : 124 KB
> >> Runtime SBI Version       : 0.2
> >>
> >> Domain0 Name              : root
> >> Domain0 Boot HART         : 1
> >> Domain0 HARTs             : 0*,1*,2*,3*
> >> Domain0 Region00          : 0x0000000080000000-0x000000008001ffff ()
> >> Domain0 Region01          : 0x0000000000000000-0xffffffffffffffff (R,W=
,X)
> >> Domain0 Next Address      : 0x0000000080200000
> >> Domain0 Next Arg1         : 0x00000000bf000000
> >> Domain0 Next Mode         : S-mode
> >> Domain0 SysReset          : yes
> >>
> >> Boot HART ID              : 1
> >> Boot HART Domain          : root
> >> Boot HART ISA             : rv64imafdcsu
> >> Boot HART Features        : scounteren,mcounteren,time
> >> Boot HART PMP Count       : 16
> >> Boot HART PMP Granularity : 4
> >> Boot HART PMP Address Bits: 54
> >> Boot HART MHPM Count      : 0
> >> Boot HART MHPM Count      : 0
> >> Boot HART MIDELEG         : 0x0000000000000222
> >> Boot HART MEDELEG         : 0x000000000000b109
> >>
> >>
> >> U-Boot 2021.04 (Jun 09 2021 - 00:00:00 +0000)
> >>
> >> CPU:   rv64imafdcsu
> >> Model: riscv-virtio,qemu
> >> DRAM:  8 GiB
> >> In:    uart@10000000
> >> Out:   uart@10000000
> >> Err:   uart@10000000
> >> Net:   No ethernet found.
> >> Hit any key to stop autoboot:  0
> >>
> >> Device 0: 1af4 VirtIO Block Device
> >>              Type: Hard Disk
> >>              Capacity: 225.7 MB =3D 0.2 GB (462376 x 512)
> >> ... is now current device
> >> ** Invalid partition 3 **
> >> ** Invalid partition 4 **
> >> ** Invalid partition 2 **
> >> Scanning virtio 0:1...
> >> ** Unable to read file / **
> >> Failed to load '/'
> >> libfdt fdt_check_header(): FDT_ERR_BADMAGIC
> >> Scanning disk virtio-blk#8...
> >> Found 2 disks
> >> No EFI system partition
> >> BootOrder not defined
> >> EFI boot manager: Cannot load any image
> >> Found EFI removable media binary efi/boot/bootriscv64.efi
> >
> > When I press 'e' in GRUB I see:
> >
> > setparams 'Installation'
> > set gfxpayload=3Dkeep
> > echo 'Loading kernel ...'
> > linux /boot/riscv64/linux splash=3Dsilent
> >                                                        echo 'Loading
> > initial ramdisk ...'                                         initrd
> > /boot/riscv64/initrd
> >
> > With debug=3Dall I get as output:
> >
> > kern/verifiers.c:88: file: /boot/riscv64/initrd type: 131076
> > loader/efi/linux.c:368: LoadFile2 initrd loading protocol installed
> >
> > With a bit of debugging enabled in U-Boot:
> >
> >        EFI: Call: image_obj->entry(image_handle, &systab)
> >          EFI: Entry efi_open_protocol(00000000ff751310,
> > EFI_LOADED_IMAGE_PROTOCOL_GUID, 00000000ff73a6e0, 00000000ff750050,
> > 0000000000000000, 0x1)
> >          EFI: Exit: efi_open_protocol: 0
> > EFI stub: Booting Linux Kernel...
> >          EFI: Entry efi_locate_handle_ext(2,
> > EFI_GRAPHICS_OUTPUT_PROTOCOL_GUID, 0000000000000000, 00000000ff73a740,
> > 0000000000000000)
> >          EFI: Exit: efi_locate_handle_ext: 14
> >          EFI: Entry efi_locate_protocol(EFI_TPM2_GUID, 0000000000000000=
,
> > 00000000ff73a648)
> >          EFI: Exit: efi_locate_protocol: 14
> > EFI stub: Using DTB from configuration table
> >          EFI: Entry efi_locate_device_path(EFI_LOAD_FILE2_PROTOCOL_GUID=
,
> > 00000000ff73a648, 00000000ff73a668)
> >            EFI: Call: efi_locate_handle_buffer(BY_PROTOCOL, protocol,
> > NULL, &no_handles, &handles)
> >              EFI: Entry efi_locate_handle_buffer(2,
> > EFI_LOAD_FILE2_PROTOCOL_GUID, 0000000000000000, 00000000ff73a5d8,
> > 00000000ff73a5d0)
> >              EFI: Exit: efi_locate_handle_buffer: 0
> >            EFI: 0 returned by efi_locate_handle_buffer(BY_PROTOCOL,
> > protocol, NULL, &no_handles, &handles)
> >          EFI: Exit: efi_locate_device_path: 0
> >          EFI: Entry efi_open_protocol(00000000ff74c8b0,
> > EFI_LOAD_FILE2_PROTOCOL_GUID, 00000000ff73a650, 00000000ff750050,
> > 0000000000000000, 0x1)
> >          EFI: Exit: efi_open_protocol: 0
> >          EFI: Exit: efi_open_protocol: 0
> >          EFI: Entry efi_allocate_pages_ext(AllocateMaxAddress,
> > EfiLoaderData, 0xc024, 00000000ff73a618)
> >          EFI: Exit: efi_allocate_pages_ext: 9 (EFI_OUT_OF_RESOURCES)
> >
> > EFI stub: ERROR: Failed to load initrd!
> >
> > The LOAD_FILE2 protocol was successfully opened on the handle ff74c8b0
> > where it was installed by GRUB.
> >
> > *Allocating memory for the initrd fails.*
> >
> > 0xC024 pages are requested below 0x901fffff.
> >
> > This is the memory map when the call is executed:
> >
> > Type             Start            End              Attributes
> > =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D =3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> > BOOT DATA        0000000100000000-0000000280000000 WB
> > LOADER DATA      00000000fff62000-0000000100000000 WB
> > RUNTIME CODE     00000000fff61000-00000000fff62000 WB|RT
> > LOADER DATA      00000000fe73f000-00000000fff61000 WB
> > BOOT DATA        00000000fe73d000-00000000fe73f000 WB
> > RESERVED         00000000fe73c000-00000000fe73d000 WB
> > BOOT DATA        00000000fe73a000-00000000fe73c000 WB
> > RESERVED         00000000fe739000-00000000fe73a000 WB
> > RUNTIME DATA     00000000fe735000-00000000fe739000 WB|RT
> > BOOT DATA        00000000fe734000-00000000fe735000 WB
> > RUNTIME DATA     00000000fe730000-00000000fe734000 WB|RT
> > BOOT DATA        00000000fe72f000-00000000fe730000 WB
> > RESERVED         00000000fe728000-00000000fe72f000 WB
> > LOADER CODE      00000000fe4aa000-00000000fe728000 WB
> > LOADER DATA      00000000fe4a9000-00000000fe4aa000 WB
> > BOOT DATA        00000000fe4a8000-00000000fe4a9000 WB
> > RESERVED         00000000fe4a6000-00000000fe4a8000 WB
> > LOADER DATA      00000000fe4a3000-00000000fe4a6000 WB
> > LOADER CODE      00000000deb8d000-00000000fe4a3000 WB
> > LOADER DATA      00000000dd620000-00000000deb8d000 WB
> > LOADER CODE      00000000dbfc3000-00000000dd620000 WB
> > BOOT DATA        00000000dbfc2000-00000000dbfc3000 WB
> > CONVENTIONAL     0000000087f05000-00000000dbfc2000 WB
> > ACPI RECLAIM MEM 0000000087efb000-0000000087f05000 WB
> > CONVENTIONAL     000000008185d000-0000000087efb000 WB
> > LOADER DATA      0000000080200000-000000008185d000 WB
> > CONVENTIONAL     0000000080040000-0000000080200000 WB
> > BOOT DATA        0000000080000000-0000000080040000 WB
> >
> > 0x901fffff - 0x1000 * 0xC024 =3D 0x841DBFFF
> >
> > So U-Boot is correct in indicating that the memory is not available at
> > the required low address.
> >
> > In Linux efi_load_initrd() is called with parameter hard_limit being th=
e
> > 'minimum size of allocated memory'. But this parameter is passed to

The function comment header should be updated to reflect the correct usage.=
 No ?

> > efi_load_initrd_dev_path() as 'upper limit for the initrd memory
> > allocation' and further to efi_allocate_pages() as 'the address that th=
e
> > last allocated memory page shall not exceed'.
> >
> > @Ard
> > Why does Linux require allocating the memory below 0x901fffff which is
> > the value of 'minimum size of allocated memory'? I think initrd can be
> > allocated anywhere in memory even above 4GiB.
> >

That should be fine. I think this bug was present during initial
porting but never got exposed because I never used
such a big initrd. Thanks for providing the fix.

> > Best regards
> >
> > Heinrich
> >
> >> 2584576 bytes read in 3 ms (821.6 MiB/s)
> >> libfdt fdt_check_header(): FDT_ERR_BADMAGIC
> >> Booting /efi\boot\bootriscv64.efi
> >> Welcome to GRUB!
> >>
> >> Please press 't' to show the boot menu on this console
> >> error: ../../grub-core/video/video.c:761:no suitable video mode found.
> >>
> >>
> >>                                openSUSE Tumbleweed
> >>
> >>
> >> =E2=94=8C=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=
=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=
=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=
=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=
=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=
=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=
=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=
=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=
=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=
=94=80=E2=94=80=E2=94=80=E2=94=90
> >>
> >>   =E2=94=82 Boot from Hard
> >> Disk                                                        =E2=94=82
> >>
> >> =E2=94=82*Installation
> >> =E2=94=82
> >>   =E2=94=82
> >> Upgrade
> >> =E2=94=82
> >>   =E2=94=82 More
> >> ...                                                                   =
=E2=94=82
> >>
> >> =E2=94=82
> >> =E2=94=82
> >>
> >> =E2=94=82
> >> =E2=94=82
> >>
> >> =E2=94=82
> >> =E2=94=82
> >>
> >> =E2=94=82
> >> =E2=94=82
> >>
> >> =E2=94=82
> >> =E2=94=82
> >>
> >> =E2=94=82
> >> =E2=94=82
> >>
> >> =E2=94=82
> >> =E2=94=82
> >>
> >> =E2=94=82
> >> =E2=94=82
> >>
> >> =E2=94=82
> >> =E2=94=82
> >>
> >> =E2=94=94=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=
=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=
=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=
=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=
=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=
=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=
=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=
=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=
=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=
=94=80=E2=94=80=E2=94=80=E2=94=98
> >>
> >>
> >>        Use the =E2=96=B2 and =E2=96=BC keys to select which entry is h=
ighlighted.
> >>        Press enter to boot the selected OS, `e' to edit the commands
> >>        before booting or `c' for a command-line.
> >>
> >> Loading kernel ...
> >> Loading initial ramdisk ...
> >> EFI stub: Booting Linux Kernel...
> >> EFI stub: Using DTB from configuration table
> >> EFI stub: ERROR: Failed to load initrd!
> >> EFI stub: Exiting boot services and installing virtual address map...
> >>
> >
> >
> >
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel



--=20
Regards,
Atish

