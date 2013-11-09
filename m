Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VfByQ-0007hI-Gl
	for mharc-grub-devel@gnu.org; Sat, 09 Nov 2013 12:05:26 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:39423)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <aaro.koskinen@iki.fi>) id 1VfByF-0007Pp-Q4
	for grub-devel@gnu.org; Sat, 09 Nov 2013 12:05:23 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <aaro.koskinen@iki.fi>) id 1VfBy7-0001xf-Ow
	for grub-devel@gnu.org; Sat, 09 Nov 2013 12:05:15 -0500
Received: from filtteri5.pp.htv.fi ([213.243.153.188]:53263)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <aaro.koskinen@iki.fi>) id 1VfBy7-0001m4-JL
	for grub-devel@gnu.org; Sat, 09 Nov 2013 12:05:07 -0500
Received: from localhost (localhost [127.0.0.1])
	by filtteri5.pp.htv.fi (Postfix) with ESMTP id 12A3E5A71E9;
	Sat,  9 Nov 2013 19:04:59 +0200 (EET)
X-Virus-Scanned: Debian amavisd-new at pp.htv.fi
Received: from smtp4.welho.com ([213.243.153.38])
	by localhost (filtteri5.pp.htv.fi [213.243.153.188]) (amavisd-new,
	port 10024)
	with ESMTP id SyIQ1DWhp+eI; Sat,  9 Nov 2013 19:04:54 +0200 (EET)
Received: from musicnaut.iki.fi (cs181064211.pp.htv.fi [82.181.64.211])
	by smtp4.welho.com (Postfix) with SMTP id D50FD5BC012;
	Sat,  9 Nov 2013 19:04:53 +0200 (EET)
Received: by musicnaut.iki.fi (sSMTP sendmail emulation);
	Sat, 09 Nov 2013 19:04:51 +0200
Date: Sat, 9 Nov 2013 19:04:51 +0200
From: Aaro Koskinen <aaro.koskinen@iki.fi>
To: Vladimir =?utf-8?Q?'=CF=86-coder=2Fphcoder'?= Serbinenko
	<phcoder@gmail.com>, grub-devel@gnu.org
Subject: PowerMac serial console confusion
Message-ID: <20131109170451.GB2623@blackmetal.musicnaut.iki.fi>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/1.5.21 (2010-09-15)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6.x
X-Received-From: 213.243.153.188
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sat, 09 Nov 2013 17:05:24 -0000

Hi,

On Apple Xserve G5, the device tree looks like this with Linux v3.12:

	/proc/device-tree/ht@0,f2000000/pci@3/mac-io@7/escc@13000/ch-b@13000
	/proc/device-tree/ht@0,f2000000/pci@3/mac-io@7/escc@13000/ch-a@13020

Linux picks the ch-a as the first serial port:

	[    2.288585] 0.00013020:ch-a: ttyS0 at MMIO 0x80013020 [...]

Also in Open Firmware the primary serial port seems to be ch-a (there
is only one port in the box anyway). However, that won't work in GRUB
and I need to say "serial escc-ch-b --speed=57600" to get the serial
console working.

It would seem that GRUB 2.00 has ch-a and ch-b the other way round:

	add_device (macio_addr[2] + escc_addr[0] + 32, 1);
	add_device (macio_addr[2] + escc_addr[0], 0);

[...]

	add_device (grub_addr_t addr, int channel)

[...]

	port->name = grub_xasprintf ("escc-ch-%c", channel + 'a');

Is this a bug or maybe I have missed something?

A.

