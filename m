Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OEKbD-0003vD-LU
	for mharc-grub-devel@gnu.org; Tue, 18 May 2010 07:04:35 -0400
Received: from [140.186.70.92] (port=45153 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OEKbA-0003v7-5b
	for grub-devel@gnu.org; Tue, 18 May 2010 07:04:34 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <cjwatson@ubuntu.com>) id 1OEKb8-0002CL-8R
	for grub-devel@gnu.org; Tue, 18 May 2010 07:04:31 -0400
Received: from smarthost02.mail.zen.net.uk ([212.23.3.141]:58134)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <cjwatson@ubuntu.com>) id 1OEKb8-0002Bq-3A
	for grub-devel@gnu.org; Tue, 18 May 2010 07:04:30 -0400
Received: from [82.69.40.219] (helo=riva.pelham.vpn.ucam.org)
	by smarthost02.mail.zen.net.uk with esmtp (Exim 4.63)
	(envelope-from <cjwatson@ubuntu.com>) id 1OEKb6-000411-81
	for grub-devel@gnu.org; Tue, 18 May 2010 11:04:28 +0000
Received: from cjwatson by riva.pelham.vpn.ucam.org with local (Exim 3.36 #1
	(Debian)) for grub-devel@gnu.org
	id 1OEKb5-0004XB-00; Tue, 18 May 2010 12:04:27 +0100
Date: Tue, 18 May 2010 12:04:27 +0100
From: Colin Watson <cjwatson@ubuntu.com>
To: grub-devel@gnu.org
Message-ID: <20100518110426.GJ21862@riva.ucam.org>
References: <mailman.0.1274102495.27675.grub-devel@gnu.org>
	<4BF23DD1.6090604@pricom.com.au>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <4BF23DD1.6090604@pricom.com.au>
User-Agent: Mutt/1.5.18 (2008-05-17)
X-Originating-Smarthost02-IP: [82.69.40.219]
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: GRUB2 facility to boot ISOs?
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
X-List-Received-Date: Tue, 18 May 2010 11:04:34 -0000

On Tue, May 18, 2010 at 05:12:17PM +1000, Philip Rhoades wrote:
> I started this thread quite a while ago (I have asked LQ why it has  
> another user's name on it):
>
> http://www.linuxquestions.org/questions/linux-software-2/booting-of-raw-iso-from-grub-lilo-though-preferably-grub-367901/
>
> but haven't ever gotten a workable response.  I realise that ISOs from  
> different distros are set up differently but is it a feasible/desirable  
> feature to think about for GRUB2?

GRUB is entirely capable of reading the kernel and initrd from an ISO
using its loopback module, but after that the OS starts up with
basically bare metal and a set of command-line arguments, and it's up to
it to figure out how to mount its root filesystem.  There's no way for
GRUB to give it any more help than it already does.

(That said, we've talked about trying to establish a standard whereby an
OS can advertise to GRUB that it supports this so that appropriate
configuration stanzas can be generated automatically, and this may
happen.)

-- 
Colin Watson                                       [cjwatson@ubuntu.com]

