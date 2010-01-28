Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NaVn2-0000vV-Bl
	for mharc-grub-devel@gnu.org; Thu, 28 Jan 2010 09:56:12 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NaVn0-0000uS-Mv
	for grub-devel@gnu.org; Thu, 28 Jan 2010 09:56:10 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NaVmv-0000qa-R4
	for grub-devel@gnu.org; Thu, 28 Jan 2010 09:56:10 -0500
Received: from [199.232.76.173] (port=44311 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NaVmv-0000qP-KA
	for grub-devel@gnu.org; Thu, 28 Jan 2010 09:56:05 -0500
Received: from smarthost01.mail.zen.net.uk ([212.23.3.140]:57095)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <cjwatson@ubuntu.com>) id 1NaVmv-0007rX-1Z
	for grub-devel@gnu.org; Thu, 28 Jan 2010 09:56:05 -0500
Received: from [82.69.40.219] (helo=riva.pelham.vpn.ucam.org)
	by smarthost01.mail.zen.net.uk with esmtp (Exim 4.63)
	(envelope-from <cjwatson@ubuntu.com>) id 1NaVmq-0003P4-Kh
	for grub-devel@gnu.org; Thu, 28 Jan 2010 14:56:00 +0000
Received: from cjwatson by riva.pelham.vpn.ucam.org with local (Exim 3.36 #1
	(Debian)) for grub-devel@gnu.org
	id 1NaVmp-0005Rd-00; Thu, 28 Jan 2010 14:55:59 +0000
Date: Thu, 28 Jan 2010 14:55:59 +0000
From: Colin Watson <cjwatson@ubuntu.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Message-ID: <20100128145559.GK4409@riva.ucam.org>
References: <loom.20100128T041511-405@post.gmane.org>
	<20100128114547.GI4409@riva.ucam.org> <4B619B17.7010709@web.de>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <4B619B17.7010709@web.de>
User-Agent: Mutt/1.5.18 (2008-05-17)
X-Originating-Smarthost01-IP: [82.69.40.219]
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: Is it possible to have grub2's boot.img as my MBR, but have it
	look in a separate partition for core.img?
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 28 Jan 2010 14:56:10 -0000

On Thu, Jan 28, 2010 at 03:11:35PM +0100, edgar.soldin@web.de wrote:
> I had also problems to install grub2 to a partition boot record. It  
> complained and wouldn't do it.

Did you try using grub-install --force?

-- 
Colin Watson                                       [cjwatson@ubuntu.com]


