Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Mn9oB-0004YR-7y
	for mharc-grub-devel@gnu.org; Mon, 14 Sep 2009 07:33:23 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Mn9o9-0004XV-Oz
	for grub-devel@gnu.org; Mon, 14 Sep 2009 07:33:21 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Mn9o4-0004WE-6D
	for grub-devel@gnu.org; Mon, 14 Sep 2009 07:33:20 -0400
Received: from [199.232.76.173] (port=59059 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Mn9o4-0004WB-16
	for grub-devel@gnu.org; Mon, 14 Sep 2009 07:33:16 -0400
Received: from smarthost02.mail.zen.net.uk ([212.23.3.141]:53767)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <cjwatson@ubuntu.com>) id 1Mn9o3-0003GP-My
	for grub-devel@gnu.org; Mon, 14 Sep 2009 07:33:15 -0400
Received: from [82.69.40.219] (helo=riva.pelham.vpn.ucam.org)
	by smarthost02.mail.zen.net.uk with esmtp (Exim 4.63)
	(envelope-from <cjwatson@ubuntu.com>) id 1Mn9o2-0001ud-R8
	for grub-devel@gnu.org; Mon, 14 Sep 2009 11:33:14 +0000
Received: from cjwatson by riva.pelham.vpn.ucam.org with local (Exim 3.36 #1
	(Debian)) for grub-devel@gnu.org
	id 1Mn9o2-0001ca-00; Mon, 14 Sep 2009 12:33:14 +0100
Date: Mon, 14 Sep 2009 12:33:14 +0100
From: Colin Watson <cjwatson@ubuntu.com>
To: grub-devel@gnu.org
Message-ID: <20090914113314.GM13423@riva.ucam.org>
References: <20090914112706.GL13423@riva.ucam.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20090914112706.GL13423@riva.ucam.org>
User-Agent: Mutt/1.5.18 (2008-05-17)
X-Originating-Smarthost02-IP: [82.69.40.219]
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: [PATCH] Cope with Windows 7 in os-prober output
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
X-List-Received-Date: Mon, 14 Sep 2009 11:33:21 -0000

On Mon, Sep 14, 2009 at 12:27:06PM +0100, Colin Watson wrote:
> I recently fixed
> https://bugs.launchpad.net/ubuntu/+source/os-prober/+bug/393565 in
> os-prober svn. GRUB needs this patch to handle the new output correctly.

Felix OKed this on #debian-boot so I went ahead and committed.

-- 
Colin Watson                                       [cjwatson@ubuntu.com]


