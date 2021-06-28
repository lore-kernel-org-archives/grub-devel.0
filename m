Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lxyk8-0005Ie-Vf
	for mharc-grub-devel@gnu.org; Mon, 28 Jun 2021 17:24:36 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:42198)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <xypron.glpk@gmx.de>)
 id 1lxyk6-0005I5-Gk
 for grub-devel@gnu.org; Mon, 28 Jun 2021 17:24:34 -0400
Received: from mout.gmx.net ([212.227.15.18]:56793)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <xypron.glpk@gmx.de>)
 id 1lxyk3-0002tE-Jk
 for grub-devel@gnu.org; Mon, 28 Jun 2021 17:24:34 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=gmx.net;
 s=badeba3b8450; t=1624915462;
 bh=jconUynTIn+sv3KIIPA+KrrzK81ptTTzkojbpDCpEuk=;
 h=X-UI-Sender-Class:Subject:From:To:Cc:References:Date:In-Reply-To;
 b=g6l0w5yIXKa+IItXD3jfGS5eEqL7DRDJRTonfiHTlXGMt4ikAU2GCDpKzwbG58EMh
 brd8uuYGFTHP27OQKtcsVwORft5CdxjmLRBPkiVGW3yhY9QIsS/ElXhm/QC1tVRMPF
 p0BOfaZzRpHROl2+BzzvZwIXpTMinluzzMBXZ0dk=
X-UI-Sender-Class: 01bb95c1-4bf8-414a-932a-4f6e2808ef9c
Received: from [192.168.123.35] ([88.152.144.157]) by mail.gmx.net (mrgmx004
 [212.227.17.190]) with ESMTPSA (Nemesis) id 1MVNAr-1lq28w3cvP-00SMza; Mon, 28
 Jun 2021 23:24:21 +0200
Subject: Re: [PATCH v2 0/7] Add LoadFile2 and riscv Linux loader
From: Heinrich Schuchardt <xypron.glpk@gmx.de>
To: Andreas Schwab <schwab@linux-m68k.org>
Cc: GRUB development mailing list <grub-devel@gnu.org>,
 Atish Patra <Atish.Patra@wdc.com>, Daniel Kiper <dkiper@net-space.pl>,
 Leif Lindholm <leif.lindholm@linaro.org>, Nikita Ermakov
 <arei@altlinux.org>, Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 Ard Biesheuvel <ardb@kernel.org>
References: <20210602211235.377366-1-arei@altlinux.org>
 <8735t4lct1.fsf@igel.home> <cddb3cba-1e6e-1002-5b21-7489c34ed2e9@gmx.de>
Message-ID: <cdfa11dd-a170-b8e7-6952-139d663bd6d3@gmx.de>
Date: Mon, 28 Jun 2021 23:24:19 +0200
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:78.0) Gecko/20100101
 Thunderbird/78.11.0
MIME-Version: 1.0
In-Reply-To: <cddb3cba-1e6e-1002-5b21-7489c34ed2e9@gmx.de>
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Language: en-US
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:VCNAR+AHmPXHGWy0krkpS6zUveypy4tyypJkGBoiB9bp7bBS5K9
 z1hAAISTgT4BBwg8q9BVIZjc92D8eJ23mQJIL42C+9HRdrTVl/QmUV1peTX+xKkHk/MytUl
 7wGoXSL8kztpicvyW0TpG6zQtGvZtQYwweCnPkrBKxItbMchHmZKC0pjx+OrK+TyyENZkAm
 3dTkrsGacIQdBeb/fZVmA==
X-UI-Out-Filterresults: notjunk:1;V03:K0:fn0/r0PKyso=:AOoddi+2/Tx//xVq8oucep
 U6vmz/nWWZtIbbJuJdlumxtm2sJuEXpxLX4yF5hFzn5CDqJ1VMyAQYfBMYLizSVMbQHaHG3Rl
 pcZqWhquwQsw3n8b+0N3aWwdj9jWbUWvuaNYwpb3vO0YkRXtVUycxqwphbmsG15h2ejWcdDCU
 kSP4Gmja5sHY24AeSp0HszAz0axlMdmt/6tbFpd7Vj+i1gDoYCIong0XQVau7SF9XphqyVHX2
 uADiS+YrEHkTO/sJjZjBrEL2xRbrHjBr0uilyRhGcBJK73ftHY5pzAGSVg3cpRYQxIMJJyLbo
 4DrasM3uMMB1LFgU3142DQIJJ4Y/3k+GgvA92Je+XaL7zzJTM5tz61Pjqo32cKKP2Lejb8d5A
 erne4aY+3Vz9eWGeOhMX9MEV1uD7IPMq078K9cHiRSQwQ8LrBnpy5Z9/S1NkkNboiDB9BxvJC
 UQrGw2ptkaz+PQO0G12l7Mhpe4+JnJmW3lvjR8HpfajACuiilrR3h8UaGVXiweWK6WctUvVzP
 JGxWa9p70sQoHJRfi28Lco7mjr+kbFpZgGcRmR/tL7dSSCbgS1OO29rChYIPk+RB3lBTTlxKZ
 ae9JMs5dgrccs2Z5u7qhjO7+nkmx1kOTpGTRW1xRn5Kj0TVUR6hX2I5jIiRxPLaNJzLxW4ZDT
 YY3+GNzxyYFSfeWpYYxf4TUP9TvFTvIzrwy3MI0ztiSv0Hr/9KlG/vYaa6B72AeDnxpsQ5kNC
 nOfLmVvTkLnFbgBmo7owvy3w/Anduhv7GWQYm39DWjymphFu7aQ24iP6+v4nOWcVvZXl7pYbD
 ZBCgQIDVruxx95Xsla3AyBp+KKPU3vY8Fd+WzdUguNuW+nOJ1li1rrYRfBJ/Aq9jQ62r0czqn
 tMbmeq98nvLpNX6Ca9WD+DG+2awQmrEimZZfVaF86fwT8P+SBlMrk7oGK3BrAeih7tNCGsy8W
 G5nipFQFBcS3OiZlvU7jH1mdPnsG0uGaVEB1FTOMqX1mfnmMrF+cm7D4cQfYjGfb6QPEq60yX
 AQBrnmBC9+jMl1OUEHn8lGQvhtU9Hvi1s1iqlRwDQRlGaPqodfdmfwA6qXptIXicEpm/ZBq6z
 QmSSqZPM4v4FBTpSIVzSdO4qeXy/N+A+Gnc
Received-SPF: pass client-ip=212.227.15.18; envelope-from=xypron.glpk@gmx.de;
 helo=mout.gmx.net
X-Spam_score_int: -25
X-Spam_score: -2.6
X-Spam_bar: --
X-Spam_report: (-2.6 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, FREEMAIL_FROM=0.001, NICE_REPLY_A=-0.001,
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
X-List-Received-Date: Mon, 28 Jun 2021 21:24:34 -0000


+cc Ard Biesheuvel <ardb@kernel.org>

Ard, please see question for you below.

On 6/27/21 11:01 PM, Heinrich Schuchardt wrote:
> On 6/26/21 8:07 PM, Andreas Schwab wrote:
>> On Jun 03 2021, Nikita Ermakov wrote:
>>
>>> This series contains patches to add support for LoadFile2 protocol to
>>> load
>>> initrd on EFI systems. Also it contains patches to load Linux kernel
>>> with EFI
>>> stub on riscv platforms and unites arm and riscv codes together into
>>> common
>>> loader code for EFI systems.
>>
>> That doesn't work with a CD image.=C2=A0 When I try to run
>> http://download.opensuse.org/ports/riscv/tumbleweed/iso/openSUSE-Tumble=
weed-NET-riscv64-Media.iso
>>
>> with qemu, the initrd fails to load.
>
> Please, indicate how you built u-boot.bin.
>
>>
>> $ qemu-system-riscv64 -M virt -nographic -serial mon:stdio -smp 4 -m
>> 8g -kernel u-boot.bin -drive
>> format=3Draw,if=3Dvirtio,media=3Dcdrom,file=3DopenSUSE-Tumbleweed-NET-r=
iscv64-Media.iso
>>
>
> This command results in an error
>
> qemu-system-riscv64: warning:
> No -bios option specified. Not loading a firmware.
>
> Please, provide a repo with the GRUB code you have been compiling.
>
>>
>> OpenSBI v0.9
>> =C2=A0=C2=A0=C2=A0 ____=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 _____ _=
___ _____
>> =C2=A0=C2=A0 / __ \=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 / ____|=C2=A0 _ \_=C2=
=A0=C2=A0 _|
>> =C2=A0 | |=C2=A0 | |_ __=C2=A0=C2=A0 ___ _ __ | (___ | |_) || |
>> =C2=A0 | |=C2=A0 | | '_ \ / _ \ '_ \ \___ \|=C2=A0 _ < | |
>> =C2=A0 | |__| | |_) |=C2=A0 __/ | | |____) | |_) || |_
>> =C2=A0=C2=A0 \____/| .__/ \___|_| |_|_____/|____/_____|
>> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 | |
>> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 |_|
>>
>> Platform Name=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0 : riscv-virtio,qemu
>> Platform Features=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 : tim=
er,mfdeleg
>> Platform HART Count=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 : 4
>> Firmware Base=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0 : 0x80000000
>> Firmware Size=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0 : 124 KB
>> Runtime SBI Version=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 : 0.2
>>
>> Domain0 Name=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0 : root
>> Domain0 Boot HART=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 : 1
>> Domain0 HARTs=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0 : 0*,1*,2*,3*
>> Domain0 Region00=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 =
: 0x0000000080000000-0x000000008001ffff ()
>> Domain0 Region01=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 =
: 0x0000000000000000-0xffffffffffffffff (R,W,X)
>> Domain0 Next Address=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 : 0x0000000080200000
>> Domain0 Next Arg1=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 : 0x0=
0000000bf000000
>> Domain0 Next Mode=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 : S-m=
ode
>> Domain0 SysReset=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 =
: yes
>>
>> Boot HART ID=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0 : 1
>> Boot HART Domain=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 =
: root
>> Boot HART ISA=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0 : rv64imafdcsu
>> Boot HART Features=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 : scounter=
en,mcounteren,time
>> Boot HART PMP Count=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 : 16
>> Boot HART PMP Granularity : 4
>> Boot HART PMP Address Bits: 54
>> Boot HART MHPM Count=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 : 0
>> Boot HART MHPM Count=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 : 0
>> Boot HART MIDELEG=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 : 0x0=
000000000000222
>> Boot HART MEDELEG=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 : 0x0=
00000000000b109
>>
>>
>> U-Boot 2021.04 (Jun 09 2021 - 00:00:00 +0000)
>>
>> CPU:=C2=A0=C2=A0 rv64imafdcsu
>> Model: riscv-virtio,qemu
>> DRAM:=C2=A0 8 GiB
>> In:=C2=A0=C2=A0=C2=A0 uart@10000000
>> Out:=C2=A0=C2=A0 uart@10000000
>> Err:=C2=A0=C2=A0 uart@10000000
>> Net:=C2=A0=C2=A0 No ethernet found.
>> Hit any key to stop autoboot:=C2=A0 0
>>
>> Device 0: 1af4 VirtIO Block Device
>> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0 Type: Hard Disk
>> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0 Capacity: 225.7 MB =3D 0.2 GB (462376 x 512)
>> ... is now current device
>> ** Invalid partition 3 **
>> ** Invalid partition 4 **
>> ** Invalid partition 2 **
>> Scanning virtio 0:1...
>> ** Unable to read file / **
>> Failed to load '/'
>> libfdt fdt_check_header(): FDT_ERR_BADMAGIC
>> Scanning disk virtio-blk#8...
>> Found 2 disks
>> No EFI system partition
>> BootOrder not defined
>> EFI boot manager: Cannot load any image
>> Found EFI removable media binary efi/boot/bootriscv64.efi
>
> When I press 'e' in GRUB I see:
>
> setparams 'Installation'
> set gfxpayload=3Dkeep
> echo 'Loading kernel ...'
> linux /boot/riscv64/linux splash=3Dsilent
>  =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 echo 'Loading
> initial ramdisk ...' =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 initrd
> /boot/riscv64/initrd
>
> With debug=3Dall I get as output:
>
> kern/verifiers.c:88: file: /boot/riscv64/initrd type: 131076
> loader/efi/linux.c:368: LoadFile2 initrd loading protocol installed
>
> With a bit of debugging enabled in U-Boot:
>
>  =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 EFI: Call: image_obj->entry(image_handle=
, &systab)
>  =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 EFI: Entry efi_open_protocol=
(00000000ff751310,
> EFI_LOADED_IMAGE_PROTOCOL_GUID, 00000000ff73a6e0, 00000000ff750050,
> 0000000000000000, 0x1)
>  =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 EFI: Exit: efi_open_protocol=
: 0
> EFI stub: Booting Linux Kernel...
>  =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 EFI: Entry efi_locate_handle=
_ext(2,
> EFI_GRAPHICS_OUTPUT_PROTOCOL_GUID, 0000000000000000, 00000000ff73a740,
> 0000000000000000)
>  =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 EFI: Exit: efi_locate_handle=
_ext: 14
>  =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 EFI: Entry efi_locate_protoc=
ol(EFI_TPM2_GUID, 0000000000000000,
> 00000000ff73a648)
>  =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 EFI: Exit: efi_locate_protoc=
ol: 14
> EFI stub: Using DTB from configuration table
>  =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 EFI: Entry efi_locate_device=
_path(EFI_LOAD_FILE2_PROTOCOL_GUID,
> 00000000ff73a648, 00000000ff73a668)
>  =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 EFI: Call: efi_l=
ocate_handle_buffer(BY_PROTOCOL, protocol,
> NULL, &no_handles, &handles)
>  =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 EFI:=
 Entry efi_locate_handle_buffer(2,
> EFI_LOAD_FILE2_PROTOCOL_GUID, 0000000000000000, 00000000ff73a5d8,
> 00000000ff73a5d0)
>  =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 EFI:=
 Exit: efi_locate_handle_buffer: 0
>  =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 EFI: 0 returned =
by efi_locate_handle_buffer(BY_PROTOCOL,
> protocol, NULL, &no_handles, &handles)
>  =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 EFI: Exit: efi_locate_device=
_path: 0
>  =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 EFI: Entry efi_open_protocol=
(00000000ff74c8b0,
> EFI_LOAD_FILE2_PROTOCOL_GUID, 00000000ff73a650, 00000000ff750050,
> 0000000000000000, 0x1)
>  =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 EFI: Exit: efi_open_protocol=
: 0
>  =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 EFI: Exit: efi_open_protocol=
: 0
>  =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 EFI: Entry efi_allocate_page=
s_ext(AllocateMaxAddress,
> EfiLoaderData, 0xc024, 00000000ff73a618)
>  =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 EFI: Exit: efi_allocate_page=
s_ext: 9 (EFI_OUT_OF_RESOURCES)
>
> EFI stub: ERROR: Failed to load initrd!
>
> The LOAD_FILE2 protocol was successfully opened on the handle ff74c8b0
> where it was installed by GRUB.
>
> *Allocating memory for the initrd fails.*
>
> 0xC024 pages are requested below 0x901fffff.
>
> This is the memory map when the call is executed:
>
> Type=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0 Start=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0 End=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0 Attributes
> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D =3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> BOOT DATA=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 0000000100000000-000=
0000280000000 WB
> LOADER DATA=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 00000000fff62000-0000000100000=
000 WB
> RUNTIME CODE=C2=A0=C2=A0=C2=A0=C2=A0 00000000fff61000-00000000fff62000 W=
B|RT
> LOADER DATA=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 00000000fe73f000-00000000fff61=
000 WB
> BOOT DATA=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 00000000fe73d000-000=
00000fe73f000 WB
> RESERVED=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 00000000fe73c00=
0-00000000fe73d000 WB
> BOOT DATA=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 00000000fe73a000-000=
00000fe73c000 WB
> RESERVED=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 00000000fe73900=
0-00000000fe73a000 WB
> RUNTIME DATA=C2=A0=C2=A0=C2=A0=C2=A0 00000000fe735000-00000000fe739000 W=
B|RT
> BOOT DATA=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 00000000fe734000-000=
00000fe735000 WB
> RUNTIME DATA=C2=A0=C2=A0=C2=A0=C2=A0 00000000fe730000-00000000fe734000 W=
B|RT
> BOOT DATA=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 00000000fe72f000-000=
00000fe730000 WB
> RESERVED=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 00000000fe72800=
0-00000000fe72f000 WB
> LOADER CODE=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 00000000fe4aa000-00000000fe728=
000 WB
> LOADER DATA=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 00000000fe4a9000-00000000fe4aa=
000 WB
> BOOT DATA=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 00000000fe4a8000-000=
00000fe4a9000 WB
> RESERVED=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 00000000fe4a600=
0-00000000fe4a8000 WB
> LOADER DATA=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 00000000fe4a3000-00000000fe4a6=
000 WB
> LOADER CODE=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 00000000deb8d000-00000000fe4a3=
000 WB
> LOADER DATA=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 00000000dd620000-00000000deb8d=
000 WB
> LOADER CODE=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 00000000dbfc3000-00000000dd620=
000 WB
> BOOT DATA=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 00000000dbfc2000-000=
00000dbfc3000 WB
> CONVENTIONAL=C2=A0=C2=A0=C2=A0=C2=A0 0000000087f05000-00000000dbfc2000 W=
B
> ACPI RECLAIM MEM 0000000087efb000-0000000087f05000 WB
> CONVENTIONAL=C2=A0=C2=A0=C2=A0=C2=A0 000000008185d000-0000000087efb000 W=
B
> LOADER DATA=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 0000000080200000-000000008185d=
000 WB
> CONVENTIONAL=C2=A0=C2=A0=C2=A0=C2=A0 0000000080040000-0000000080200000 W=
B
> BOOT DATA=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 0000000080000000-000=
0000080040000 WB
>
> 0x901fffff - 0x1000 * 0xC024 =3D 0x841DBFFF
>
> So U-Boot is correct in indicating that the memory is not available at
> the required low address.
>
> In Linux efi_load_initrd() is called with parameter hard_limit being the
> 'minimum size of allocated memory'. But this parameter is passed to
> efi_load_initrd_dev_path() as 'upper limit for the initrd memory
> allocation' and further to efi_allocate_pages() as 'the address that the
> last allocated memory page shall not exceed'.
>
> @Ard
> Why does Linux require allocating the memory below 0x901fffff which is
> the value of 'minimum size of allocated memory'? I think initrd can be
> allocated anywhere in memory even above 4GiB.
>
> Best regards
>
> Heinrich
>
>> 2584576 bytes read in 3 ms (821.6 MiB/s)
>> libfdt fdt_check_header(): FDT_ERR_BADMAGIC
>> Booting /efi\boot\bootriscv64.efi
>> Welcome to GRUB!
>>
>> Please press 't' to show the boot menu on this console
>> error: ../../grub-core/video/video.c:761:no suitable video mode found.
>>
>>
>> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 openSUSE Tumbleweed
>>
>>
>> =E2=94=8C=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=
=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=
=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=
=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=
=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=
=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=
=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=
=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=
=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=
=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=90
>>
>> =C2=A0 =E2=94=82 Boot from Hard
>> Disk=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 =E2=94=82
>>
>> =E2=94=82*Installation
>> =E2=94=82
>> =C2=A0 =E2=94=82
>> Upgrade
>> =E2=94=82
>> =C2=A0 =E2=94=82 More
>> ...=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 =E2=94=82
>>
>> =E2=94=82
>> =E2=94=82
>>
>> =E2=94=82
>> =E2=94=82
>>
>> =E2=94=82
>> =E2=94=82
>>
>> =E2=94=82
>> =E2=94=82
>>
>> =E2=94=82
>> =E2=94=82
>>
>> =E2=94=82
>> =E2=94=82
>>
>> =E2=94=82
>> =E2=94=82
>>
>> =E2=94=82
>> =E2=94=82
>>
>> =E2=94=82
>> =E2=94=82
>>
>> =E2=94=94=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=
=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=
=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=
=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=
=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=
=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=
=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=
=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=
=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=
=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=98
>>
>>
>> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 Use the =E2=96=B2 and =E2=96=BC ke=
ys to select which entry is highlighted.
>> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 Press enter to boot the selected O=
S, `e' to edit the commands
>> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 before booting or `c' for a comman=
d-line.
>>
>> Loading kernel ...
>> Loading initial ramdisk ...
>> EFI stub: Booting Linux Kernel...
>> EFI stub: Using DTB from configuration table
>> EFI stub: ERROR: Failed to load initrd!
>> EFI stub: Exiting boot services and installing virtual address map...
>>
>
>
>


