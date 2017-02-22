Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1cgTrp-0008FP-LO
	for mharc-grub-devel@gnu.org; Wed, 22 Feb 2017 05:09:49 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:34049)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <matthias.lange@kernkonzept.com>) id 1cgTrk-0008CJ-LQ
	for grub-devel@gnu.org; Wed, 22 Feb 2017 05:09:45 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <matthias.lange@kernkonzept.com>) id 1cgTrg-0008Tw-Ja
	for grub-devel@gnu.org; Wed, 22 Feb 2017 05:09:44 -0500
Received: from serv1.kernkonzept.com ([88.99.87.17]:51627
	helo=mx1.kernkonzept.com)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <matthias.lange@kernkonzept.com>)
	id 1cgTrg-0008SX-C3
	for grub-devel@gnu.org; Wed, 22 Feb 2017 05:09:40 -0500
Received: from [178.24.73.78] (helo=triton.dd1.int.kernkonzept.com)
	by mx1.kernkonzept.com with esmtpsa
	(TLSv1.2:ECDHE-RSA-AES128-SHA256:128) (Exim 4.88) id 1cgTrb-0005w0-CQ
	for grub-devel@gnu.org; Wed, 22 Feb 2017 11:09:35 +0100
From: Matthias Lange <matthias.lange@kernkonzept.com>
To: grub-devel@gnu.org
Subject: [RFC PATCH 0/3] serial: ns8250-compatible PCI UART driver
Date: Wed, 22 Feb 2017 11:09:24 +0100
Message-Id: <1487758167-5905-1-git-send-email-matthias.lange@kernkonzept.com>
X-Mailer: git-send-email 2.7.4
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 88.99.87.17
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
X-List-Received-Date: Wed, 22 Feb 2017 10:09:46 -0000

Hi,

for testing we use a couple of (x86) machines locked away in a server room. To
remotely control what to boot on these machines we use grub2 navigated via a
serial line. Some of those machines don't feature a traditional IO port based
UART. That's why we installed PCI UART cards with an OXSemiconductor chip.
The ns8250-compatible UARTs on those cards are programmed via MMIO.

I am sending three patches to add support for these UARTs to grub2. Basically
the first two patches lay the groundwork and introduce neccessary abstractions
so that patch 3 can implement the driver with a maximum of code reuse from the
existing ns8250 serial driver.

I am asking for guidance on how to get this feature upstream. I think the
driver is an interesting addition to grub and others might be interested in it
as well. At least we have a few customers who would like to use it as well.

I am happy to take your feedback.

Best regards,
Matthias.

Matthias Lange (3):
  serial: Add abstractions to ns8250 driver
  serial: Move static ns8250 functions to ns8250 interface
  serial: Add serial driver for ns8250 compatible PCI UART

 grub-core/Makefile.core.def      |   1 +
 grub-core/term/ns8250-pci-mmio.c | 186 +++++++++++++++++++++++++++++++++++++++
 grub-core/term/ns8250.c          |  59 ++++++++-----
 grub-core/term/serial.c          |   9 +-
 include/grub/ns8250.h            |  48 ++++++++++
 include/grub/pci.h               |   8 ++
 include/grub/serial.h            |  25 ++++++
 7 files changed, 312 insertions(+), 24 deletions(-)
 create mode 100644 grub-core/term/ns8250-pci-mmio.c

-- 
2.7.4


