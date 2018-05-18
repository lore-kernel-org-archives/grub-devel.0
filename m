Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1fJgRA-0007Wp-7h
	for mharc-grub-devel@gnu.org; Fri, 18 May 2018 10:32:52 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:49445)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <grub@gustad.com>) id 1fJgR5-0007UV-DO
	for grub-devel@gnu.org; Fri, 18 May 2018 10:32:48 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <grub@gustad.com>) id 1fJgR0-00006D-GA
	for grub-devel@gnu.org; Fri, 18 May 2018 10:32:47 -0400
Received: from gustad.com ([94.23.222.9]:33548)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <grub@gustad.com>) id 1fJgR0-000055-64
	for grub-devel@gnu.org; Fri, 18 May 2018 10:32:42 -0400
Received: from filestore.home.gustad.com (unknown [81.191.150.10])
	by gustad.com (Postfix) with ESMTPA id C8EEE5802E2;
	Fri, 18 May 2018 16:31:33 +0200 (CEST)
Received: from localhost (filestore.home.gustad.com [172.30.30.252])
	by filestore.home.gustad.com (Postfix) with ESMTP id A48B011A0005;
	Fri, 18 May 2018 16:32:39 +0200 (CEST)
Date: Fri, 18 May 2018 16:32:39 +0200 (CEST)
Message-Id: <20180518.163239.1042395263713665873.petter@gustad.com>
To: grub-devel@gnu.org, dkiper@net-space.pl
Subject: Re: FTDI serial console support?
From: Petter Gustad <grub@gustad.com>
In-Reply-To: <20180518115555.GB13069@router-fw-old.local.net-space.pl>
References: <20180516093219.GB24959@router-fw-old.local.net-space.pl>
	<20180518.130141.1533867061088587689.petter@gustad.com>
	<20180518115555.GB13069@router-fw-old.local.net-space.pl>
X-Mailer: Mew version 6.5 on Emacs 24.4 / Mule 6.0 (HANACHIRUSATO)
Mime-Version: 1.0
Content-Type: Text/Plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [fuzzy]
X-Received-From: 94.23.222.9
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
X-List-Received-Date: Fri, 18 May 2018 14:32:49 -0000

From: Daniel Kiper <dkiper@net-space.pl>
Subject: Re: FTDI serial console support?
Date: Fri, 18 May 2018 13:55:55 +0200

> On Fri, May 18, 2018 at 01:01:41PM +0200, Petter Gustad wrote:
>> From: Daniel Kiper <dkiper@net-space.pl>
>> Subject: Re: FTDI serial console support?
>> Date: Wed, 16 May 2018 11:32:19 +0200
>>
>> > On Wed, May 16, 2018 at 06:21:17AM +0200, Petter Gustad wrote:
>> >> From: Daniel Kiper <dkiper@net-space.pl>
>> >> Subject: Re: FTDI serial console support?
>> >> Date: Tue, 15 May 2018 22:00:06 +0200
>> >>
>> >> > On Fri, May 11, 2018 at 03:55:36PM +0200, Petter Gustad wrote:
>> >> >>
>> >> >> Is there a way to specify a FTDI based serial console using
>> >> >> GRUB_TERMINAL, GRUB_SERIAL_COMMAND, or some other variable? If yes,
>> >> >> what is the syntax?
>> >> >>
>> >> >> BTW my serial port adapter matches the vendor id and device id given
>> >> >> in grub-core/bus/usb/serial/ftdi.c:
>> >> >>
>> >> >> Bus 001 Device 008: ID 0403:6001 Future Technology Devices International, Ltd FT232 Serial (UART) IC
>> >> >
>> >> > Have you tried usbserial_ftdi, e.g. GRUB_TERMINAL=usbserial_ftdi?
>> >> > Just guessing...
>> >>
>> >> Yes, I tried (as I found the "usbserial_ftdi" string in the source)
>> >> the but grub-mkconfig does not accecpt it:
>> >>
>> >> grub-mkconfig -o /boot/grub/grub.cfg
>> >> Invalid output terminal "usbserial_ftdi"
>> >>
>> >> Currently I have this:
>> >>
>> >> GRUB_CMDLINE_LINUX_DEFAULT="console=tty0 console=ttyUSB0,115200n8"
>> >> #GRUB_TERMINAL="console serial"
>> >> GRUB_TERMINAL="serial"
>> >> GRUB_SERIAL_COMMAND="usbserial_ftdi --speed=115200 --unit=0 --word=8 --parity=no --stop=1"
>> >>
>> >> But this does not seem to work either, even though I do get console
>> >> output on my USB serial after the kernel has loaded (due to
>> >> GRUB_CMDLINE_LINUX being passed to the kernel), e.g. I can do "echo
>> >> hello > /dev/console" and read "hello" on the USB serial output. When
>> >> I do a "reboot" I observe messages about unmounting filesystems etc.
>> >>
>> >> I was hoping to be able to select kernels and options in grub using
>> >> the USB serial line.
>> >
>> > Please take a look here:
>> >   https://www.coreboot.org/GRUB2#On_a_USB_serial_or_USB_debug_adapter
>> >
>> > I hope that helps.
>>
>> Thank you for the link.
>>
>> Unfortunately, it seems like my system can't access the hard disk
>> after running "insmod ehci" despite doing "insmod nativedisk" first.
>> Some of subsequent insmod commands will fail when accessing the disk
>> and I'm not able to boot linux either.
> 
> Could you just do "insmod usbserial_ftdi"? There is a chance that it
> will pull in all needed dependencies without breaking disk access.

Thanks. Only "insmod usbserial_ftdi" does work in the sense that it
will not break disk access. I also managed to load grub using PXE/tftp
where I was not dependend upon disk access.

But in both cases it does not work like in the coreboot URL above.
After do insmod on usbserial_ftdi and usbserial_usbdebug the
terminal_output command will only return console as its active output
terminal. It will list serial_* as available output terminals, but I
can't select usb0, usb1, etc as argument to the serial command.

Best regards
//Petter

