Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MpjhP-0001Cg-JN
	for mharc-grub-devel@gnu.org; Mon, 21 Sep 2009 10:17:03 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MpjhM-0001CP-V6
	for grub-devel@gnu.org; Mon, 21 Sep 2009 10:17:00 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MpjhI-0001CC-5O
	for grub-devel@gnu.org; Mon, 21 Sep 2009 10:17:00 -0400
Received: from [199.232.76.173] (port=38981 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MpjhI-0001C9-0i
	for grub-devel@gnu.org; Mon, 21 Sep 2009 10:16:56 -0400
Received: from smarthost03.mail.zen.net.uk ([212.23.3.142]:53646)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <cjwatson@ubuntu.com>) id 1MpjhH-0007H2-Mi
	for grub-devel@gnu.org; Mon, 21 Sep 2009 10:16:55 -0400
Received: from [82.69.40.219] (helo=riva.pelham.vpn.ucam.org)
	by smarthost03.mail.zen.net.uk with esmtp (Exim 4.63)
	(envelope-from <cjwatson@ubuntu.com>) id 1MpjhG-0004d1-5S
	for grub-devel@gnu.org; Mon, 21 Sep 2009 14:16:54 +0000
Received: from cjwatson by riva.pelham.vpn.ucam.org with local (Exim 3.36 #1
	(Debian)) for grub-devel@gnu.org
	id 1MpjhE-0007BX-00; Mon, 21 Sep 2009 15:16:52 +0100
Date: Mon, 21 Sep 2009 15:16:52 +0100
From: Colin Watson <cjwatson@ubuntu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20090921141652.GL13423@riva.ucam.org>
References: <4ab6528a.9153f10a.3360.ffffaa79SMTPIN_ADDED@mx.google.com>
	<4AB6592E.7050704@gmail.com> <4AB689CD.4060501@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <4AB689CD.4060501@gmail.com>
User-Agent: Mutt/1.5.18 (2008-05-17)
X-Originating-Smarthost03-IP: [82.69.40.219]
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: Current Grub2 & problem with /boot on different drive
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
X-List-Received-Date: Mon, 21 Sep 2009 14:17:01 -0000

On Sun, Sep 20, 2009 at 10:00:13PM +0200, Vladimir 'phcoder' Serbinenko wrote:
> As a workaround for time being you can use one or more of the following:
> 1) Increase cache size. Can this be done in 1.97?
> Change include/grub/disk.h and replace
> #define GRUB_DISK_CACHE_NUM     1021
> with a bigger number

I'm a little baffled. Why does the disk cache size make a difference
here? He has four disks - I'd have thought that 1021 would be plenty.

-- 
Colin Watson                                       [cjwatson@ubuntu.com]


