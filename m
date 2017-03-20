Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1cpvwJ-0002rP-Gr
	for mharc-grub-devel@gnu.org; Mon, 20 Mar 2017 07:57:31 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:55694)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1cpvwG-0002py-AK
	for grub-devel@gnu.org; Mon, 20 Mar 2017 07:57:29 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1cpvwE-0007g4-Sf
	for grub-devel@gnu.org; Mon, 20 Mar 2017 07:57:28 -0400
Received: from mail-qk0-x235.google.com ([2607:f8b0:400d:c09::235]:34071)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <arvidjaar@gmail.com>) id 1cpvwE-0007fB-On
	for grub-devel@gnu.org; Mon, 20 Mar 2017 07:57:26 -0400
Received: by mail-qk0-x235.google.com with SMTP id p64so107459625qke.1
	for <grub-devel@gnu.org>; Mon, 20 Mar 2017 04:57:26 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to
	:cc; bh=0TxtNxzwTHRozIOAnVFnnS97sPbQJ5aLiFBhPXdhMYk=;
	b=VpKeg2CXDEpnky0sDBghf72+ZhAY4R2PYFRHoBDvPrQKJteI0RK3YweVlRQiKSpLF3
	JvZsaKred3K4/hk3uV0rGunpxEAmbbGy5qrzRcVvP3850A6UMw55FTtBvoHxmUIIC+Bp
	oPAe2xeRag1s6BRzaNC5cYqnaCnklUZFLAhrdMvB3Uf2gsGG0W+ospHl8W8N0CcLwgTh
	EcG7ttJvO/WX+Z5EOdtKOuqLkmBdnwbL6QEgHQXpOIS9OrKMghje6+PxYhJyumbNJBaE
	Kb+/b0NThhzloA1sH4ffX1qzQc/my22OV6xcZVzJp+eKTu27II23ET8BnuTB0n063o31
	70Nw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:in-reply-to:references:from:date
	:message-id:subject:to:cc;
	bh=0TxtNxzwTHRozIOAnVFnnS97sPbQJ5aLiFBhPXdhMYk=;
	b=aLKV0yFIniLLmkMxWLcR2sgPIJneeSfUEBwi6yZ431jRVYVtuGN2ESNJESfgO940vh
	9kIUFLYPslcmyuuamEbrGkT5J9Ti0zQtHN/Dto+zH2x6f/j3cjFHlewKXaTYMYwCXmC3
	TWNAYrqPLkd8XjddfputRTzUpD7fdCWfLWyXFuPr4/vJyYaPM9jMD2bt8L+s79VFYH+S
	cWFHoXbN+C0fiWfhPQrnCuPtyeQQX/DxwlmWYUpo6zKVoS+6N09+SRjfZ+lErj82c+Xz
	IJDQ9WsmX/ttMxiLJArU5UBEVWlT3mkC+ziNjd/ptSnl2d0lxMRv1H3pyKSlw3vC+wQ+
	ZAHA==
X-Gm-Message-State: AFeK/H0zCieXNo4Ny/Kh8OZc8bpKDNGKmOpoRRGTSmCLx5P3VAbhWLrxGjaRaI772d1oZ8rQHErqSIgtMTWpIg==
X-Received: by 10.55.27.205 with SMTP id m74mr13025226qkh.173.1490011045669;
	Mon, 20 Mar 2017 04:57:25 -0700 (PDT)
MIME-Version: 1.0
Received: by 10.200.41.131 with HTTP; Mon, 20 Mar 2017 04:57:25 -0700 (PDT)
In-Reply-To: <CAOifn+03+v791x4nCYksKi5oDO33DWtgyJ+fC5SjhCJX+1w3Xg@mail.gmail.com>
References: <CAOifn+3Be1+dvdw5kzoqPKt1dVhEt0XAOiLCGxQXoW_U+O62dg@mail.gmail.com>
	<20170320103631.GA17308@router-fw-old.local.net-space.pl>
	<CAOifn+03+v791x4nCYksKi5oDO33DWtgyJ+fC5SjhCJX+1w3Xg@mail.gmail.com>
From: Andrei Borzenkov <arvidjaar@gmail.com>
Date: Mon, 20 Mar 2017 14:57:25 +0300
Message-ID: <CAA91j0VKVrYWRzcP8p8iwQyJT0a3F=Ua1A4ZC57Dp+v+sH_Zww@mail.gmail.com>
Subject: Re: Disable graphics completly
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Daniel Kiper <dkiper@net-space.pl>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2607:f8b0:400d:c09::235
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
X-List-Received-Date: Mon, 20 Mar 2017 11:57:30 -0000

On Mon, Mar 20, 2017 at 1:47 PM, Gailu Singh <gailu96@gmail.com> wrote:
> Thanks Daniel.
>
> I do not see video specific modules in the below list (guessing based on the
> names though, so may be wrong)
>

Default output driver on coreboot platform in text mode VGA.
Unfortunately GRUB starts output even before evaluating embedded
config so it will probably reset screen anyway. For testing

1. use terminal_output to change output driver in embedded config
2. Comment out


> ./grub-mkstandalone --grub-mkimage=./grub-mkimage -O i386-coreboot -o
> default_payload.elf --modules='ls ahci pata ehci uhci ohci usb_keyboard
> usbms part_msdos ext2 fat at_keyboard part_gpt usbserial_usbdebug cbfs'
> --install-modules='linux search configfile normal cbtime cbls memrw iorw
> minicmd lsmmap lspci halt reboot hexdump pcidump regexp setpci lsacpi chain
> test serial multiboot cbmemc linux16 gzio echo help syslinuxcfg xnu affs afs
> bfs btrfs cbfs cpio cpio_be exfat ext2 fat hfs hfsplus iso9660 jfs minix
> minix2 minix2_be minix3 minix3_be minix_be newc nilfs2 ntfs odc procfs
> reiserfs romfs sfs squash4 tar udf ufs1 ufs1_be ufs2 xfs zfs password_pbkdf2
> ' --fonts= --themes= --locales= -d grub-core/
> /boot/grub/grub.cfg=./coreboot.cfg
>
> On Mon, Mar 20, 2017 at 4:06 PM, Daniel Kiper <dkiper@net-space.pl> wrote:
>>
>> On Mon, Mar 20, 2017 at 02:58:01PM +0530, Gailu Singh wrote:
>> > Hi Experts,
>> >
>> > We are using coreboot + grub to load Linux. We display splash screen in
>> > coreboot but this splash screen is wiped out by GRUB. Our requirement is
>> > to
>> > continue same splash screen (loaded by coreboot) on display until Linux
>> > booting is completed. Grub console/menu is needed on on serial port but
>> > not
>> > on display
>> >
>> > Is this possible? If yes how can I achieve it in grub.cfg.
>>
>> I am not sure but you can try to not load any of video modules
>> and fiddle with terminal_input and terminal_output commands.
>>
>> Daniel
>
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

