Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1fIsnc-0007l6-IQ
	for mharc-grub-devel@gnu.org; Wed, 16 May 2018 05:32:44 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:55523)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1fIsnY-0007jQ-B5
	for grub-devel@gnu.org; Wed, 16 May 2018 05:32:43 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1fIsnU-00012c-CF
	for grub-devel@gnu.org; Wed, 16 May 2018 05:32:40 -0400
Received: from boksu.net-space.pl ([185.15.1.105]:56386)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1fIsnU-00010s-0z
	for grub-devel@gnu.org; Wed, 16 May 2018 05:32:36 -0400
Received: (from localhost user: 'dkiper' uid#4000 fake: STDIN
	(dkiper@boksu.net-space.pl)) by router-fw-old.local.net-space.pl
	id S1839719AbeEPJcT (ORCPT <rfc822;grub-devel@gnu.org>);
	Wed, 16 May 2018 11:32:19 +0200
Date: Wed, 16 May 2018 11:32:19 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Petter Gustad <grub@gustad.com>
Cc: dkiper@net-space.pl, grub-devel@gnu.org
Subject: Re: FTDI serial console support?
Message-ID: <20180516093219.GB24959@router-fw-old.local.net-space.pl>
References: <20180511.155536.850519467596734592.petter@gustad.com>
	<20180515200006.GE16845@router-fw-old.local.net-space.pl>
	<20180516.062117.724628561441093953.petter@gustad.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20180516.062117.724628561441093953.petter@gustad.com>
User-Agent: Mutt/1.3.28i
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 185.15.1.105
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
X-List-Received-Date: Wed, 16 May 2018 09:32:43 -0000

On Wed, May 16, 2018 at 06:21:17AM +0200, Petter Gustad wrote:
> From: Daniel Kiper <dkiper@net-space.pl>
> Subject: Re: FTDI serial console support?
> Date: Tue, 15 May 2018 22:00:06 +0200
>
> > On Fri, May 11, 2018 at 03:55:36PM +0200, Petter Gustad wrote:
> >>
> >> Is there a way to specify a FTDI based serial console using
> >> GRUB_TERMINAL, GRUB_SERIAL_COMMAND, or some other variable? If yes,
> >> what is the syntax?
> >>
> >> BTW my serial port adapter matches the vendor id and device id given
> >> in grub-core/bus/usb/serial/ftdi.c:
> >>
> >> Bus 001 Device 008: ID 0403:6001 Future Technology Devices International, Ltd FT232 Serial (UART) IC
> >
> > Have you tried usbserial_ftdi, e.g. GRUB_TERMINAL=usbserial_ftdi?
> > Just guessing...
>
> Yes, I tried (as I found the "usbserial_ftdi" string in the source)
> the but grub-mkconfig does not accecpt it:
>
> grub-mkconfig -o /boot/grub/grub.cfg
> Invalid output terminal "usbserial_ftdi"
>
> Currently I have this:
>
> GRUB_CMDLINE_LINUX_DEFAULT="console=tty0 console=ttyUSB0,115200n8"
> #GRUB_TERMINAL="console serial"
> GRUB_TERMINAL="serial"
> GRUB_SERIAL_COMMAND="usbserial_ftdi --speed=115200 --unit=0 --word=8 --parity=no --stop=1"
>
> But this does not seem to work either, even though I do get console
> output on my USB serial after the kernel has loaded (due to
> GRUB_CMDLINE_LINUX being passed to the kernel), e.g. I can do "echo
> hello > /dev/console" and read "hello" on the USB serial output. When
> I do a "reboot" I observe messages about unmounting filesystems etc.
>
> I was hoping to be able to select kernels and options in grub using
> the USB serial line.

Please take a look here:
  https://www.coreboot.org/GRUB2#On_a_USB_serial_or_USB_debug_adapter

I hope that helps.

Daniel

