Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OZ4EL-0007nS-QZ
	for mharc-grub-devel@gnu.org; Wed, 14 Jul 2010 11:50:41 -0400
Received: from [140.186.70.92] (port=55472 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OZ4EI-0007jc-H9
	for grub-devel@gnu.org; Wed, 14 Jul 2010 11:50:39 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <cjwatson@ubuntu.com>) id 1OZ4EG-0006fb-Q1
	for grub-devel@gnu.org; Wed, 14 Jul 2010 11:50:37 -0400
Received: from smarthost02.mail.zen.net.uk ([212.23.3.141]:37193)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <cjwatson@ubuntu.com>) id 1OZ4EG-0006f2-LB
	for grub-devel@gnu.org; Wed, 14 Jul 2010 11:50:36 -0400
Received: from [82.69.40.219] (helo=riva.pelham.vpn.ucam.org)
	by smarthost02.mail.zen.net.uk with esmtp (Exim 4.63)
	(envelope-from <cjwatson@ubuntu.com>) id 1OZ4ED-0006RL-P6
	for grub-devel@gnu.org; Wed, 14 Jul 2010 15:50:33 +0000
Received: from cjwatson by riva.pelham.vpn.ucam.org with local (Exim 3.36 #1
	(Debian)) for grub-devel@gnu.org
	id 1OZ4ED-0006sN-00; Wed, 14 Jul 2010 16:50:33 +0100
Date: Wed, 14 Jul 2010 16:50:33 +0100
From: Colin Watson <cjwatson@ubuntu.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Message-ID: <20100714155032.GB21862@riva.ucam.org>
References: <20100713054523.GC10155@kryten> <4C3C3018.3080508@gmail.com>
	<20100713101242.GA15491@kryten> <4C3DAD15.5030700@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <4C3DAD15.5030700@gmail.com>
User-Agent: Mutt/1.5.18 (2008-05-17)
X-Originating-Smarthost02-IP: [82.69.40.219]
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: [PATCH] Fix for relocatable PowerPC kernels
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
X-List-Received-Date: Wed, 14 Jul 2010 15:50:39 -0000

On Wed, Jul 14, 2010 at 02:27:01PM +0200, Vladimir 'φ-coder/phcoder' Serbinenko wrote:
> On 07/13/2010 12:12 PM, Anton Blanchard wrote:
> > This is supported upstream on a number of architectures, for example
> > the PowerPC configuration option is:
> 
> Then I'm ok with your patch but I'm on wacky connection and don't want
> to risk a stale lock (unfortunately bzr-ssh isn't supported on
> savannah). Could someone with good access commit it?

Committed.  Thanks!

-- 
Colin Watson                                       [cjwatson@ubuntu.com]

