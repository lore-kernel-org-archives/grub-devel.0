Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Mz8pw-00070D-W1
	for mharc-grub-devel@gnu.org; Sat, 17 Oct 2009 08:56:45 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Mz8ps-0006xI-TG
	for grub-devel@gnu.org; Sat, 17 Oct 2009 08:56:41 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Mz8pm-0006tB-Og
	for grub-devel@gnu.org; Sat, 17 Oct 2009 08:56:39 -0400
Received: from [199.232.76.173] (port=52900 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Mz8pm-0006se-Gx
	for grub-devel@gnu.org; Sat, 17 Oct 2009 08:56:34 -0400
Received: from smarthost02.mail.zen.net.uk ([212.23.3.141]:33320)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <cjwatson@ubuntu.com>) id 1Mz8pk-0002TG-S2
	for grub-devel@gnu.org; Sat, 17 Oct 2009 08:56:33 -0400
Received: from [82.69.40.219] (helo=riva.pelham.vpn.ucam.org)
	by smarthost02.mail.zen.net.uk with esmtp (Exim 4.63)
	(envelope-from <cjwatson@ubuntu.com>) id 1Mz8ph-0006n4-Vh
	for grub-devel@gnu.org; Sat, 17 Oct 2009 12:56:30 +0000
Received: from cjwatson by riva.pelham.vpn.ucam.org with local (Exim 3.36 #1
	(Debian)) for grub-devel@gnu.org
	id 1Mz8pg-0001hr-00; Sat, 17 Oct 2009 13:56:28 +0100
Date: Sat, 17 Oct 2009 13:56:28 +0100
From: Colin Watson <cjwatson@ubuntu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20091017125628.GT28534@riva.ucam.org>
References: <4AD9B795.6000201@parallels.com>
	<1255783841.3373.20.camel@fz.local>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <1255783841.3373.20.camel@fz.local>
User-Agent: Mutt/1.5.18 (2008-05-17)
X-Originating-Smarthost02-IP: [82.69.40.219]
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: [patch] incorrect root device while /dev/ on tmpfs
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sat, 17 Oct 2009 12:56:43 -0000

On Sat, Oct 17, 2009 at 02:50:41PM +0200, Felix Zielcke wrote:
> If /dev/disk/by-uuid/abc123 doestn't exit, then this implies
> that /dev/disk/by-uuid is not a directory.

I think you are misreading the original patch. Check it again ...

-- 
Colin Watson                                       [cjwatson@ubuntu.com]


