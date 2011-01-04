Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1PaGyK-0004Yv-Cd
	for mharc-grub-devel@gnu.org; Tue, 04 Jan 2011 19:11:24 -0500
Received: from [140.186.70.92] (port=34965 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1PaGyH-0004Xi-Kg
	for grub-devel@gnu.org; Tue, 04 Jan 2011 19:11:22 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <prvs=098603bc25=steve@einval.com>)
	id 1PaGyG-0004kx-Db
	for grub-devel@gnu.org; Tue, 04 Jan 2011 19:11:21 -0500
Received: from lump.einval.com ([78.32.9.209]:41846 helo=mail.einval.com)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <prvs=098603bc25=steve@einval.com>)
	id 1PaGyG-0004ju-4B
	for grub-devel@gnu.org; Tue, 04 Jan 2011 19:11:20 -0500
Received: from bsmtp by mail.einval.com with local-bsmtp (Exim 4.69)
	(envelope-from <steve@einval.com>)
	id 1PaGy3-0001Ib-AL; Wed, 05 Jan 2011 00:11:07 +0000
Received: from steve by tack.local with local (Exim 4.72)
	(envelope-from <steve@einval.com>)
	id 1PaFpQ-0000Ir-G5; Tue, 04 Jan 2011 22:58:08 +0000
Date: Tue, 4 Jan 2011 22:58:08 +0000
From: Steve McIntyre <steve@einval.com>
To: Colin Watson <cjwatson@debian.org>
Message-ID: <20110104225808.GL9915@einval.com>
References: <4D1FBA58.7040408@nac.net> <20110101235739.GA15590@riva.ucam.org>
	<20110102001459.GD9915@einval.com>
	<20110102181808.GD15590@riva.ucam.org>
	<20110102224150.GH9915@einval.com>
	<20110103001300.GF15590@riva.ucam.org>
	<20110104000653.GA11198@riva.ucam.org>
	<20110104124654.GA23334@riva.ucam.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20110104124654.GA23334@riva.ucam.org>
X-attached: unknown
User-Agent: Mutt/1.5.20 (2009-06-14)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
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
X-List-Received-Date: Wed, 05 Jan 2011 00:11:22 -0000

On Tue, Jan 04, 2011 at 12:46:54PM +0000, Colin Watson wrote:
>On Tue, Jan 04, 2011 at 12:06:54AM +0000, Colin Watson wrote:
>> On Mon, Jan 03, 2011 at 12:13:01AM +0000, Colin Watson wrote:
>> > 2011-01-02  Colin Watson  <cjwatson@ubuntu.com>
>> > 
>> > 	* grub-core/bus/pci.c (grub_pci_iterate): Skip remaining functions
>> > 	on devices that do not implement function 0.
>> 
>> I've applied this patch to trunk following an ack from Vladimir on IRC.
>> I'll prepare an updated package for unstable shortly.
>
>Uploading now.  I'd appreciate confirmation from affected folks that
>this is enough to make things boot.  If it is, we can perhaps avoid
>worrying about the rest; otherwise, we'll have to get more creative.

Just tested on Jo's laptop now, and the new version works exactly as
hoped. Thanks for the quick fix! Jo says "many thankyous" too. :-)

-- 
Steve McIntyre, Cambridge, UK.                                steve@einval.com
"Since phone messaging became popular, the young generation has lost the
 ability to read or write anything that is longer than one hundred and sixty
 characters."  -- Ignatios Souvatzis


