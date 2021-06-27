Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lxbuu-00016t-DV
	for mharc-grub-devel@gnu.org; Sun, 27 Jun 2021 17:02:12 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:37712)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <xypron.glpk@gmx.de>)
 id 1lxbus-00016j-1o
 for grub-devel@gnu.org; Sun, 27 Jun 2021 17:02:10 -0400
Received: from mout.gmx.net ([212.227.15.18]:33643)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <xypron.glpk@gmx.de>)
 id 1lxbup-00070L-AN
 for grub-devel@gnu.org; Sun, 27 Jun 2021 17:02:09 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=gmx.net;
 s=badeba3b8450; t=1624827713;
 bh=Yz79QboYKshE+cLhk0aLQDHVLidoVSiQzhZ8U/G9nYA=;
 h=X-UI-Sender-Class:Subject:To:Cc:References:From:Date:In-Reply-To;
 b=DJiWCctYVdDqJQVEkNX+g5OavXoLKUAvvpdrDV08pG5LKv/j62xiADGKx5x1qW4/7
 epdZNk8imvl82ag7bHW/Y/B8ZvYARBR23gVyKgX0b+upB72Qvuiomig8YYwMUrp+gR
 8DOUMQcN/GitpSPpRGLwzDLMBbDxg2DJBpkTN6LY=
X-UI-Sender-Class: 01bb95c1-4bf8-414a-932a-4f6e2808ef9c
Received: from [192.168.123.35] ([88.152.144.157]) by mail.gmx.net (mrgmx005
 [212.227.17.190]) with ESMTPSA (Nemesis) id 1MfpOd-1lHyZc0vRh-00gGuy; Sun, 27
 Jun 2021 23:01:53 +0200
Subject: Re: [PATCH v2 0/7] Add LoadFile2 and riscv Linux loader
To: Andreas Schwab <schwab@linux-m68k.org>,
 Ard Biesheuvel <ard.biesheuvel@arm.com>
Cc: GRUB development mailing list <grub-devel@gnu.org>,
 Atish Patra <Atish.Patra@wdc.com>, Daniel Kiper <dkiper@net-space.pl>,
 Leif Lindholm <leif.lindholm@linaro.org>, Nikita Ermakov
 <arei@altlinux.org>, Ilias Apalodimas <ilias.apalodimas@linaro.org>
References: <20210602211235.377366-1-arei@altlinux.org>
 <8735t4lct1.fsf@igel.home>
From: Heinrich Schuchardt <xypron.glpk@gmx.de>
Message-ID: <cddb3cba-1e6e-1002-5b21-7489c34ed2e9@gmx.de>
Date: Sun, 27 Jun 2021 23:01:45 +0200
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:78.0) Gecko/20100101
 Thunderbird/78.11.0
MIME-Version: 1.0
In-Reply-To: <8735t4lct1.fsf@igel.home>
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Language: en-US
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:hc3vJlxlAy5VHAvpSstOE83349jInDkVQ4Td4ha3Ml1bCP8JNiv
 1DwgrreYJD4rvtHwObePsOOWdICD7nTWe2w/atq+HyXEvQu8kGX95/BtnBShmLrJH/V35Cs
 ZNZIDx6NQg75NZMRMYWfeZQ1ah+SGT09gOMApcBXaFdtn9YUW7g/eGQ9omxVvWjZ/OAdS2x
 wsftMYFU7D2D6ivIblMaw==
X-UI-Out-Filterresults: notjunk:1;V03:K0:PEhtmCU0j4o=:TTTBy3m57yRjzQUQpVq3qi
 lJcpm2myEbuILKShwtBzrdNznxGIe0tQR0A9G6EPkfnNFCI9HvkokUqglTzSUFc0Du7OkKmQP
 ddP4Mbt23yzK2qZK7cCjtug8gVFXX4nH+09zCd7HKLPVMa2PSUnqMROjk5O18Kyci0G4j6q62
 2hRy9FDYhBvfVBy0GWt/m+YOB/1/5Jh0rZMz+/jj+PmOgyV7OenGCgx6/gfaK29F2E8jhfvNL
 c5NhITmRkh3QFT+EghClzYWK52JyC+bttMiqD8vjxfHaf46ji//WOoBTRHIRByIq8sJtcZEg2
 klSu2f+F5R28ZkT5qtIs6E5j2OzlhnI9WGMN4O+79QOQzzu68Mhpruf1Uk5TNIXLfocM/ULVv
 hp9cFYgi7badsbg9myXvveu+DQEDCmwWSeWsGnOkYzsAiCgn6Hbj715q9HAn62mIQoH4gwxCI
 mq16BvEMSJAwKZ2bIwa1wXnE+E8ViKPLZJoRk+2LxtCTl72rVEpzouFHCcOE28McTbUKdLqvK
 XHEeAs1GzcTupvfniYVBWB3CjFTzpr1qZp1LU40I8ugROvic6r+rNpjmuZwDzV4yruwiQeI6O
 U3OxvtagB9BvF1m+vDZgg0IyL0ClkUmkIYNdXqCg0mb073T3fE5cqrvckbt+IxCLZVdKTjZob
 vIbyrS99RYGxHvBLcdsDb+MplH+ByOPXsqkbVdfTabYl4bj4660lqo+gwxITK9sa1/ke2YM+9
 vxVWcmR8t7IfoSGf4mfFwD2KJ/16FlpzwaJCD88i+4gq9dZonbu1mRtUi78syZFmJ2FxPBSez
 0yK3lH7LmweqE+5GGp3SSGuOBFzFYL6r8thq6dRpU3irOKABS5yc58sbqSoIifyuRpu4/oAWH
 GfDvunV+yPZ3jgmsmf2iP7hzkoqLmfo1RzWQ4BgiTHYR4y7vAMLOLbh35qssit51plsA50V/v
 k7BGmxnE4HRCvrp+oLlt9mmRIdyHyyR7j5zvBSfvKFkp6MoC53PiaLtJz1eqfvb9u61uwaace
 tY45GSYXuP5RRMrsUUmzueAf+zdzx8BL/zo3mqUhkP8ay4m2OHgYMTjBhD7J3W78J5MEYLeSn
 zBiOs/pkbbL6fijMoT3b1aJjbLZpaRfwXvc
Received-SPF: pass client-ip=212.227.15.18; envelope-from=xypron.glpk@gmx.de;
 helo=mout.gmx.net
X-Spam_score_int: -43
X-Spam_score: -4.4
X-Spam_bar: ----
X-Spam_report: (-4.4 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, FREEMAIL_FROM=0.001, NICE_REPLY_A=-1.765,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H2=-0.001, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Sun, 27 Jun 2021 21:02:10 -0000

On 6/26/21 8:07 PM, Andreas Schwab wrote:
> On Jun 03 2021, Nikita Ermakov wrote:
>
>> This series contains patches to add support for LoadFile2 protocol to l=
oad
>> initrd on EFI systems. Also it contains patches to load Linux kernel wi=
th EFI
>> stub on riscv platforms and unites arm and riscv codes together into co=
mmon
>> loader code for EFI systems.
>
> That doesn't work with a CD image.  When I try to run
> http://download.opensuse.org/ports/riscv/tumbleweed/iso/openSUSE-Tumblew=
eed-NET-riscv64-Media.iso
> with qemu, the initrd fails to load.

Please, indicate how you built u-boot.bin.

>
> $ qemu-system-riscv64 -M virt -nographic -serial mon:stdio -smp 4 -m 8g =
-kernel u-boot.bin -drive format=3Draw,if=3Dvirtio,media=3Dcdrom,file=3Dop=
enSUSE-Tumbleweed-NET-riscv64-Media.iso

This command results in an error

qemu-system-riscv64: warning:
No -bios option specified. Not loading a firmware.

Please, provide a repo with the GRUB code you have been compiling.

>
> OpenSBI v0.9
>     ____                    _____ ____ _____
>    / __ \                  / ____|  _ \_   _|
>   | |  | |_ __   ___ _ __ | (___ | |_) || |
>   | |  | | '_ \ / _ \ '_ \ \___ \|  _ < | |
>   | |__| | |_) |  __/ | | |____) | |_) || |_
>    \____/| .__/ \___|_| |_|_____/|____/_____|
>          | |
>          |_|
>
> Platform Name             : riscv-virtio,qemu
> Platform Features         : timer,mfdeleg
> Platform HART Count       : 4
> Firmware Base             : 0x80000000
> Firmware Size             : 124 KB
> Runtime SBI Version       : 0.2
>
> Domain0 Name              : root
> Domain0 Boot HART         : 1
> Domain0 HARTs             : 0*,1*,2*,3*
> Domain0 Region00          : 0x0000000080000000-0x000000008001ffff ()
> Domain0 Region01          : 0x0000000000000000-0xffffffffffffffff (R,W,X=
)
> Domain0 Next Address      : 0x0000000080200000
> Domain0 Next Arg1         : 0x00000000bf000000
> Domain0 Next Mode         : S-mode
> Domain0 SysReset          : yes
>
> Boot HART ID              : 1
> Boot HART Domain          : root
> Boot HART ISA             : rv64imafdcsu
> Boot HART Features        : scounteren,mcounteren,time
> Boot HART PMP Count       : 16
> Boot HART PMP Granularity : 4
> Boot HART PMP Address Bits: 54
> Boot HART MHPM Count      : 0
> Boot HART MHPM Count      : 0
> Boot HART MIDELEG         : 0x0000000000000222
> Boot HART MEDELEG         : 0x000000000000b109
>
>
> U-Boot 2021.04 (Jun 09 2021 - 00:00:00 +0000)
>
> CPU:   rv64imafdcsu
> Model: riscv-virtio,qemu
> DRAM:  8 GiB
> In:    uart@10000000
> Out:   uart@10000000
> Err:   uart@10000000
> Net:   No ethernet found.
> Hit any key to stop autoboot:  0
>
> Device 0: 1af4 VirtIO Block Device
>              Type: Hard Disk
>              Capacity: 225.7 MB =3D 0.2 GB (462376 x 512)
> ... is now current device
> ** Invalid partition 3 **
> ** Invalid partition 4 **
> ** Invalid partition 2 **
> Scanning virtio 0:1...
> ** Unable to read file / **
> Failed to load '/'
> libfdt fdt_check_header(): FDT_ERR_BADMAGIC
> Scanning disk virtio-blk#8...
> Found 2 disks
> No EFI system partition
> BootOrder not defined
> EFI boot manager: Cannot load any image
> Found EFI removable media binary efi/boot/bootriscv64.efi

When I press 'e' in GRUB I see:

setparams 'Installation'
set gfxpayload=3Dkeep
echo 'Loading kernel ...'
linux /boot/riscv64/linux splash=3Dsilent
                                                       echo 'Loading
initial ramdisk ...'
                                         initrd /boot/riscv64/initrd

With debug=3Dall I get as output:

kern/verifiers.c:88: file: /boot/riscv64/initrd type: 131076

loader/efi/linux.c:368: LoadFile2 initrd loading protocol installed

With a bit of debugging enabled in U-Boot:

       EFI: Call: image_obj->entry(image_handle, &systab)

         EFI: Entry efi_open_protocol(00000000ff751310,
EFI_LOADED_IMAGE_PROTOCOL_GUID, 00000000ff73a6e0, 00000000ff750050,
0000000000000000, 0x1)

         EFI: Exit: efi_open_protocol: 0

EFI stub: Booting Linux Kernel...

         EFI: Entry efi_locate_handle_ext(2,
EFI_GRAPHICS_OUTPUT_PROTOCOL_GUID, 0000000000000000, 00000000ff73a740,
0000000000000000)

         EFI: Exit: efi_locate_handle_ext: 14

         EFI: Entry efi_locate_protocol(EFI_TPM2_GUID, 0000000000000000,
00000000ff73a648)
         EFI: Exit: efi_locate_protocol: 14

EFI stub: Using DTB from configuration table

         EFI: Entry efi_locate_device_path(EFI_LOAD_FILE2_PROTOCOL_GUID,
00000000ff73a648, 00000000ff73a668)
           EFI: Call: efi_locate_handle_buffer(BY_PROTOCOL, protocol,
NULL, &no_handles, &handles)
             EFI: Entry efi_locate_handle_buffer(2,
EFI_LOAD_FILE2_PROTOCOL_GUID, 0000000000000000, 00000000ff73a5d8,
00000000ff73a5d0)

             EFI: Exit: efi_locate_handle_buffer: 0

           EFI: 0 returned by efi_locate_handle_buffer(BY_PROTOCOL,
protocol, NULL, &no_handles, &handles)
         EFI: Exit: efi_locate_device_path: 0

         EFI: Entry efi_open_protocol(00000000ff74c8b0,
EFI_LOAD_FILE2_PROTOCOL_GUID, 00000000ff73a650, 00000000ff750050,
0000000000000000, 0x1)

         EFI: Exit: efi_open_protocol: 0
         EFI: Exit: efi_open_protocol: 0

         EFI: Entry efi_allocate_pages_ext(AllocateMaxAddress,
EfiLoaderData, 0xc024, 00000000ff73a618)

         EFI: Exit: efi_allocate_pages_ext: 9 (EFI_OUT_OF_RESOURCES)


EFI stub: ERROR: Failed to load initrd!


The LOAD_FILE2 protocol was successfully opened on the handle ff74c8b0
where it was installed by GRUB.

*Allocating memory for the initrd fails.*

0xC024 pages are requested below 0x901fffff.

This is the memory map when the call is executed:

Type             Start            End              Attributes

=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D =3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D =
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D

BOOT DATA        0000000100000000-0000000280000000 WB

LOADER DATA      00000000fff62000-0000000100000000 WB

RUNTIME CODE     00000000fff61000-00000000fff62000 WB|RT

LOADER DATA      00000000fe73f000-00000000fff61000 WB

BOOT DATA        00000000fe73d000-00000000fe73f000 WB

RESERVED         00000000fe73c000-00000000fe73d000 WB

BOOT DATA        00000000fe73a000-00000000fe73c000 WB

RESERVED         00000000fe739000-00000000fe73a000 WB

RUNTIME DATA     00000000fe735000-00000000fe739000 WB|RT

BOOT DATA        00000000fe734000-00000000fe735000 WB

RUNTIME DATA     00000000fe730000-00000000fe734000 WB|RT

BOOT DATA        00000000fe72f000-00000000fe730000 WB

RESERVED         00000000fe728000-00000000fe72f000 WB

LOADER CODE      00000000fe4aa000-00000000fe728000 WB

LOADER DATA      00000000fe4a9000-00000000fe4aa000 WB

BOOT DATA        00000000fe4a8000-00000000fe4a9000 WB

RESERVED         00000000fe4a6000-00000000fe4a8000 WB

LOADER DATA      00000000fe4a3000-00000000fe4a6000 WB

LOADER CODE      00000000deb8d000-00000000fe4a3000 WB

LOADER DATA      00000000dd620000-00000000deb8d000 WB

LOADER CODE      00000000dbfc3000-00000000dd620000 WB

BOOT DATA        00000000dbfc2000-00000000dbfc3000 WB

CONVENTIONAL     0000000087f05000-00000000dbfc2000 WB

ACPI RECLAIM MEM 0000000087efb000-0000000087f05000 WB

CONVENTIONAL     000000008185d000-0000000087efb000 WB

LOADER DATA      0000000080200000-000000008185d000 WB

CONVENTIONAL     0000000080040000-0000000080200000 WB

BOOT DATA        0000000080000000-0000000080040000 WB

0x901fffff - 0x1000 * 0xC024 =3D 0x841DBFFF

So U-Boot is correct in indicating that the memory is not available at
the required low address.

In Linux efi_load_initrd() is called with parameter hard_limit being the
'minimum size of allocated memory'. But this parameter is passed to
efi_load_initrd_dev_path() as 'upper limit for the initrd memory
allocation' and further to efi_allocate_pages() as 'the address that the
last allocated memory page shall not exceed'.

@Ard
Why does Linux require allocating the memory below 0x901fffff which is
the value of 'minimum size of allocated memory'? I think initrd can be
allocated anywhere in memory even above 4GiB.

Best regards

Heinrich

> 2584576 bytes read in 3 ms (821.6 MiB/s)
> libfdt fdt_check_header(): FDT_ERR_BADMAGIC
> Booting /efi\boot\bootriscv64.efi
> Welcome to GRUB!
>
> Please press 't' to show the boot menu on this console
> error: ../../grub-core/video/video.c:761:no suitable video mode found.
>
>
>                                openSUSE Tumbleweed
>
>   =E2=94=8C=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=
=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=
=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=
=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=
=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=
=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=
=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=
=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=
=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=
=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=90
>   =E2=94=82 Boot from Hard Disk                                         =
               =E2=94=82
>   =E2=94=82*Installation                                                =
               =E2=94=82
>   =E2=94=82 Upgrade                                                     =
               =E2=94=82
>   =E2=94=82 More ...                                                    =
               =E2=94=82
>   =E2=94=82                                                             =
               =E2=94=82
>   =E2=94=82                                                             =
               =E2=94=82
>   =E2=94=82                                                             =
               =E2=94=82
>   =E2=94=82                                                             =
               =E2=94=82
>   =E2=94=82                                                             =
               =E2=94=82
>   =E2=94=82                                                             =
               =E2=94=82
>   =E2=94=82                                                             =
               =E2=94=82
>   =E2=94=82                                                             =
               =E2=94=82
>   =E2=94=82                                                             =
               =E2=94=82
>   =E2=94=94=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=
=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=
=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=
=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=
=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=
=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=
=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=
=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=
=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=
=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=98
>
>        Use the =E2=96=B2 and =E2=96=BC keys to select which entry is hig=
hlighted.
>        Press enter to boot the selected OS, `e' to edit the commands
>        before booting or `c' for a command-line.
>
> Loading kernel ...
> Loading initial ramdisk ...
> EFI stub: Booting Linux Kernel...
> EFI stub: Using DTB from configuration table
> EFI stub: ERROR: Failed to load initrd!
> EFI stub: Exiting boot services and installing virtual address map...
>




