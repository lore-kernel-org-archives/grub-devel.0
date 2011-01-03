Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Pa9bD-0008SG-L6
	for mharc-grub-devel@gnu.org; Tue, 04 Jan 2011 11:19:03 -0500
Received: from [140.186.70.92] (port=33230 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1PZiEN-000197-Ik
	for grub-devel@gnu.org; Mon, 03 Jan 2011 06:05:43 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <prvs=0984827193=steve@einval.com>)
	id 1PZiEI-0000H0-SD
	for grub-devel@gnu.org; Mon, 03 Jan 2011 06:05:35 -0500
Received: from lump.einval.com ([78.32.9.209]:36201 helo=mail.einval.com)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <prvs=0984827193=steve@einval.com>)
	id 1PZiEI-0000Fy-H3
	for grub-devel@gnu.org; Mon, 03 Jan 2011 06:05:34 -0500
Received: from bsmtp by mail.einval.com with local-bsmtp (Exim 4.69)
	(envelope-from <steve@einval.com>)
	id 1PZiDq-0007HW-40; Mon, 03 Jan 2011 11:05:06 +0000
Received: from steve by tack.local with local (Exim 4.72)
	(envelope-from <steve@einval.com>)
	id 1PZiD3-0002e5-97; Mon, 03 Jan 2011 11:04:17 +0000
Date: Mon, 3 Jan 2011 11:04:17 +0000
From: Steve McIntyre <steve@einval.com>
To: Colin Watson <cjwatson@debian.org>, 594967@bugs.debian.org
Message-ID: <20110103110417.GJ9915@einval.com>
References: <4D1FBA58.7040408@nac.net> <20110101235739.GA15590@riva.ucam.org>
	<20110102001459.GD9915@einval.com>
	<20110102181808.GD15590@riva.ucam.org>
	<20110102224150.GH9915@einval.com>
	<20110103001300.GF15590@riva.ucam.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20110103001300.GF15590@riva.ucam.org>
X-attached: unknown
User-Agent: Mutt/1.5.20 (2009-06-14)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Mailman-Approved-At: Tue, 04 Jan 2011 11:19:01 -0500
Cc: grub-devel@gnu.org, Matt Zagrabelny <mzagrabe@d.umn.edu>,
	"P. J. McDermott" <pjm@nac.net>, "David A. Greene" <greened@obbligato.org>,
	Nuutti Kotivuori <naked@iki.fi>
Subject: Re: Bug#594967: Bug #594967: [poulsbo] grub-pc Hangs After
 "Welcome to GRUB!"
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 03 Jan 2011 11:05:43 -0000

On Mon, Jan 03, 2011 at 12:13:01AM +0000, Colin Watson wrote:
>
>Whoops, I forgot to right-shift the header word.  Can you try 4.iso
>instead, at the same location?  I also made it handle PCI-to-CardBus
>bridges the same way as PCI-to-PCI bridges since that's what pciutils
>does.
>
>(In addition to 'set debug=pci', I'd recommend also doing 'set pager=1'
>so that lspci's output will be paged.)

4.iso:

  grub> set debug=pci
  grub> set pager=1
  grub> lspci
  bus/pci.c:92: bus 0x0
  00:00.0 8086:8100 [0600] Host Bridge
  00:02.0 8086:8108 [0300] VGA Controller
  00:1b.0 8086:811b [0403] Multimedia device
  bus/pci.c:143: bridge range 0x2-0x2
  00:1c.0 8086:8110 [0604] PCI-PCI Bridge
  bus/pci.c:143: bridge range 0x3-0x3
  00:1c.1 8086:8112 [0604] PCI-PCI Bridge
  00:1d.0 8086:8114 [0c03] USB Controller
  00:1d.1 8086:8115 [0c03] USB Controller
  00:1d.2 8086:8116 [0c03] USB Controller
  00:1d.7 8086:8117 [0c03] USB Controller [PI 20]
  00:1f.0 8086:8119 [0601] ISA Bridge
  00:1f.1 8086:811a [0101] IDE Controller [PI 80]
  bus/pci.c:92: bus 0x2
  02:00.0 10ec:8136 [0200] Ethernet Controller
  bus/pci.c:92: bus 0x3
  03:00.0 168c:001c [0200] Ethernet Controller
  grub>


-- 
Steve McIntyre, Cambridge, UK.                                steve@einval.com
"Because heaters aren't purple!" -- Catherine Pitt


