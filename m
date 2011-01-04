Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Pa6IR-0005C0-TN
	for mharc-grub-devel@gnu.org; Tue, 04 Jan 2011 07:47:27 -0500
Received: from [140.186.70.92] (port=44740 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Pa6IO-00058o-WA
	for grub-devel@gnu.org; Tue, 04 Jan 2011 07:47:25 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <cjwatson@debian.org>) id 1Pa6IN-0000l5-9p
	for grub-devel@gnu.org; Tue, 04 Jan 2011 07:47:24 -0500
Received: from smarthost02.mail.zen.net.uk ([212.23.3.141]:34170)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <cjwatson@debian.org>) id 1Pa6IN-0000jc-5K
	for grub-devel@gnu.org; Tue, 04 Jan 2011 07:47:23 -0500
Received: from [82.69.40.219] (helo=riva.pelham.vpn.ucam.org)
	by smarthost02.mail.zen.net.uk with esmtps
	(TLS-1.0:RSA_AES_256_CBC_SHA1:32) (Exim 4.63)
	(envelope-from <cjwatson@debian.org>)
	id 1Pa6ID-0007UZ-6C; Tue, 04 Jan 2011 12:47:13 +0000
Received: from cjwatson by riva.pelham.vpn.ucam.org with local (Exim 4.69)
	(envelope-from <cjwatson@debian.org>)
	id 1Pa6Hv-00064o-0a; Tue, 04 Jan 2011 12:46:55 +0000
Date: Tue, 4 Jan 2011 12:46:54 +0000
From: Colin Watson <cjwatson@debian.org>
To: Steve McIntyre <steve@einval.com>
Message-ID: <20110104124654.GA23334@riva.ucam.org>
References: <4D1FBA58.7040408@nac.net> <20110101235739.GA15590@riva.ucam.org>
	<20110102001459.GD9915@einval.com>
	<20110102181808.GD15590@riva.ucam.org>
	<20110102224150.GH9915@einval.com>
	<20110103001300.GF15590@riva.ucam.org>
	<20110104000653.GA11198@riva.ucam.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20110104000653.GA11198@riva.ucam.org>
User-Agent: Mutt/1.5.18 (2008-05-17)
X-Originating-Smarthost02-IP: [82.69.40.219]
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
Cc: grub-devel@gnu.org, "P. J. McDermott" <pjm@nac.net>,
	Nuutti Kotivuori <naked@iki.fi>, 594967@bugs.debian.org,
	"David A. Greene" <greened@obbligato.org>,
	Matt Zagrabelny <mzagrabe@d.umn.edu>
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
X-List-Received-Date: Tue, 04 Jan 2011 12:47:26 -0000

On Tue, Jan 04, 2011 at 12:06:54AM +0000, Colin Watson wrote:
> On Mon, Jan 03, 2011 at 12:13:01AM +0000, Colin Watson wrote:
> > 2011-01-02  Colin Watson  <cjwatson@ubuntu.com>
> > 
> > 	* grub-core/bus/pci.c (grub_pci_iterate): Skip remaining functions
> > 	on devices that do not implement function 0.
> 
> I've applied this patch to trunk following an ack from Vladimir on IRC.
> I'll prepare an updated package for unstable shortly.

Uploading now.  I'd appreciate confirmation from affected folks that
this is enough to make things boot.  If it is, we can perhaps avoid
worrying about the rest; otherwise, we'll have to get more creative.

Thanks,

-- 
Colin Watson                                       [cjwatson@debian.org]

