Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1fIg7Q-0005sb-1r
	for mharc-grub-devel@gnu.org; Tue, 15 May 2018 16:00:20 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:46315)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1fIg7L-0005rZ-Al
	for grub-devel@gnu.org; Tue, 15 May 2018 16:00:19 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1fIg7H-00060S-6N
	for grub-devel@gnu.org; Tue, 15 May 2018 16:00:15 -0400
Received: from boksu.net-space.pl ([185.15.1.105]:55531)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1fIg7G-0005zZ-Qw
	for grub-devel@gnu.org; Tue, 15 May 2018 16:00:11 -0400
Received: (from localhost user: 'dkiper' uid#4000 fake: STDIN
	(dkiper@boksu.net-space.pl)) by router-fw-old.local.net-space.pl
	id S1835515AbeEOUAG (ORCPT <rfc822;grub-devel@gnu.org>);
	Tue, 15 May 2018 22:00:06 +0200
Date: Tue, 15 May 2018 22:00:06 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: grub@gustad.com
Cc: dkiper@net-space.pl, grub-devel@gnu.org
Subject: Re: FTDI serial console support?
Message-ID: <20180515200006.GE16845@router-fw-old.local.net-space.pl>
References: <20180511.155536.850519467596734592.petter@gustad.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20180511.155536.850519467596734592.petter@gustad.com>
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
X-List-Received-Date: Tue, 15 May 2018 20:00:19 -0000

On Fri, May 11, 2018 at 03:55:36PM +0200, Petter Gustad wrote:
>
> Is there a way to specify a FTDI based serial console using
> GRUB_TERMINAL, GRUB_SERIAL_COMMAND, or some other variable? If yes,
> what is the syntax?
>
> BTW my serial port adapter matches the vendor id and device id given
> in grub-core/bus/usb/serial/ftdi.c:
>
> Bus 001 Device 008: ID 0403:6001 Future Technology Devices International, Ltd FT232 Serial (UART) IC

Have you tried usbserial_ftdi, e.g. GRUB_TERMINAL=usbserial_ftdi?
Just guessing...

Daniel

