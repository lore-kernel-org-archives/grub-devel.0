Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1cpvxE-0003Or-1p
	for mharc-grub-devel@gnu.org; Mon, 20 Mar 2017 07:58:28 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:56081)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1cpvxB-0003M3-B8
	for grub-devel@gnu.org; Mon, 20 Mar 2017 07:58:26 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1cpvxA-00087n-3Y
	for grub-devel@gnu.org; Mon, 20 Mar 2017 07:58:25 -0400
Received: from mail-qt0-x22d.google.com ([2607:f8b0:400d:c0d::22d]:35135)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <arvidjaar@gmail.com>) id 1cpvx9-00087b-V4
	for grub-devel@gnu.org; Mon, 20 Mar 2017 07:58:24 -0400
Received: by mail-qt0-x22d.google.com with SMTP id x35so104084358qtc.2
	for <grub-devel@gnu.org>; Mon, 20 Mar 2017 04:58:23 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to
	:cc; bh=sIo0MTK0eEYZINo82uGaAoJVdT9DxQGPj9xu1hkmV8U=;
	b=R8ftmQ0IsSlG3FyqxkHoeiGCUWx9RcS0GIuFuxdtt/eAXIeUby3NgVNSyL8jIbLG77
	s4pSs7zAZ1G1CO3JbRfrYS678UOqgpUqCewNbfR0XtlO05kPGCLdHB3sjqEuAiT61d3k
	5btDdNf28Ic3MfiVWIfmrW04V8ACE508uFhryDUHgB/SZHsWrZYfcRyEAeHg8s1w9haE
	LqpBnXKkwjIrsLZK/1gcFF+/5c9+fuVE+csqtpZYN/W+N/GxA0bbI1tL4vwVpMMRpTK4
	wFptKj9kNtruPuxQkh1yiC5Hjeuhe4SrrM1FuRkYZbqR2TS6Snbx1rwJeZMTjnAke73N
	SdWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:in-reply-to:references:from:date
	:message-id:subject:to:cc;
	bh=sIo0MTK0eEYZINo82uGaAoJVdT9DxQGPj9xu1hkmV8U=;
	b=Tz/QPhWgsHGtyhpy00bi/YOBGf1tvjw9poF2723pmVyN5bHscCuUriPp3HhsUyc31S
	Wr/MG1eY+XR8SrVPDYBD/DHJjwffPNpB9bTqEaQxteNa1BqEcyvXlcUhHSNDj88TyRAA
	5br0K+fyliQjlpsq+Wd5DYYpLKbKB1wjAk+GZpoTub3DJwNW7cfPRbXwKsruuxDUKbIM
	vzUrwl6iaERhVi8I6Ey1ffKn9Lf08WHuYC04vSnviPWKU3oKb2/7CpeoL+JP1vvzyOqf
	GNk3YF5+lMVApAHOI93UPnAd/dMzv2lMzyvuzc7wPrKvzImCZt1UUqXIfpGkaqXouDjS
	boLw==
X-Gm-Message-State: AFeK/H1h+TBEm4ESRgDuBhPQJGUC8k2mrMKnoS5r2UDxcjqzn1beJ2NRPGFX2jivw4LWnQUltlvMGNVqYoqCLQ==
X-Received: by 10.237.37.41 with SMTP id v38mr25851461qtc.24.1490011103050;
	Mon, 20 Mar 2017 04:58:23 -0700 (PDT)
MIME-Version: 1.0
Received: by 10.200.41.131 with HTTP; Mon, 20 Mar 2017 04:58:22 -0700 (PDT)
In-Reply-To: <CAA91j0VKVrYWRzcP8p8iwQyJT0a3F=Ua1A4ZC57Dp+v+sH_Zww@mail.gmail.com>
References: <CAOifn+3Be1+dvdw5kzoqPKt1dVhEt0XAOiLCGxQXoW_U+O62dg@mail.gmail.com>
	<20170320103631.GA17308@router-fw-old.local.net-space.pl>
	<CAOifn+03+v791x4nCYksKi5oDO33DWtgyJ+fC5SjhCJX+1w3Xg@mail.gmail.com>
	<CAA91j0VKVrYWRzcP8p8iwQyJT0a3F=Ua1A4ZC57Dp+v+sH_Zww@mail.gmail.com>
From: Andrei Borzenkov <arvidjaar@gmail.com>
Date: Mon, 20 Mar 2017 14:58:22 +0300
Message-ID: <CAA91j0X447oVWBB78mWKRQHMPrDqhxwPbRX3i6Z=47_c1Q6-HA@mail.gmail.com>
Subject: Re: Disable graphics completly
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Daniel Kiper <dkiper@net-space.pl>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2607:f8b0:400d:c0d::22d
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
X-List-Received-Date: Mon, 20 Mar 2017 11:58:26 -0000

On Mon, Mar 20, 2017 at 2:57 PM, Andrei Borzenkov <arvidjaar@gmail.com> wrote:
> On Mon, Mar 20, 2017 at 1:47 PM, Gailu Singh <gailu96@gmail.com> wrote:
>> Thanks Daniel.
>>
>> I do not see video specific modules in the below list (guessing based on the
>> names though, so may be wrong)
>>
>
> Default output driver on coreboot platform in text mode VGA.
> Unfortunately GRUB starts output even before evaluating embedded
> config so it will probably reset screen anyway. For testing
>
> 1. use terminal_output to change output driver in embedded config
> 2. Comment out
>

[I hate webmail]

  /* Hello.  */
  grub_setcolorstate (GRUB_TERM_COLOR_HIGHLIGHT);
  grub_printf ("Welcome to GRUB!\n\n");
  grub_setcolorstate (GRUB_TERM_COLOR_STANDARD);

In grub-core/kern/main.c:main()

Does it help?

>
>> ./grub-mkstandalone --grub-mkimage=./grub-mkimage -O i386-coreboot -o
>> default_payload.elf --modules='ls ahci pata ehci uhci ohci usb_keyboard
>> usbms part_msdos ext2 fat at_keyboard part_gpt usbserial_usbdebug cbfs'
>> --install-modules='linux search configfile normal cbtime cbls memrw iorw
>> minicmd lsmmap lspci halt reboot hexdump pcidump regexp setpci lsacpi chain
>> test serial multiboot cbmemc linux16 gzio echo help syslinuxcfg xnu affs afs
>> bfs btrfs cbfs cpio cpio_be exfat ext2 fat hfs hfsplus iso9660 jfs minix
>> minix2 minix2_be minix3 minix3_be minix_be newc nilfs2 ntfs odc procfs
>> reiserfs romfs sfs squash4 tar udf ufs1 ufs1_be ufs2 xfs zfs password_pbkdf2
>> ' --fonts= --themes= --locales= -d grub-core/
>> /boot/grub/grub.cfg=./coreboot.cfg
>>
>> On Mon, Mar 20, 2017 at 4:06 PM, Daniel Kiper <dkiper@net-space.pl> wrote:
>>>
>>> On Mon, Mar 20, 2017 at 02:58:01PM +0530, Gailu Singh wrote:
>>> > Hi Experts,
>>> >
>>> > We are using coreboot + grub to load Linux. We display splash screen in
>>> > coreboot but this splash screen is wiped out by GRUB. Our requirement is
>>> > to
>>> > continue same splash screen (loaded by coreboot) on display until Linux
>>> > booting is completed. Grub console/menu is needed on on serial port but
>>> > not
>>> > on display
>>> >
>>> > Is this possible? If yes how can I achieve it in grub.cfg.
>>>
>>> I am not sure but you can try to not load any of video modules
>>> and fiddle with terminal_input and terminal_output commands.
>>>
>>> Daniel
>>
>>
>>
>> _______________________________________________
>> Grub-devel mailing list
>> Grub-devel@gnu.org
>> https://lists.gnu.org/mailman/listinfo/grub-devel
>>

