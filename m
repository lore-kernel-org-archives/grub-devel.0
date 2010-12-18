Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1PU0je-0003BQ-CJ
	for mharc-grub-devel@gnu.org; Sat, 18 Dec 2010 12:38:22 -0500
Received: from [140.186.70.92] (port=33778 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1PU0jb-0003BF-OK
	for grub-devel@gnu.org; Sat, 18 Dec 2010 12:38:20 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>) id 1PU0ja-0005dM-HW
	for grub-devel@gnu.org; Sat, 18 Dec 2010 12:38:19 -0500
Received: from smarthost01.mail.zen.net.uk ([212.23.3.140]:50750)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>) id 1PU0ja-0005cr-9B
	for grub-devel@gnu.org; Sat, 18 Dec 2010 12:38:18 -0500
Received: from [82.69.40.219] (helo=riva.pelham.vpn.ucam.org)
	by smarthost01.mail.zen.net.uk with esmtps
	(TLS-1.0:RSA_AES_256_CBC_SHA1:32) (Exim 4.63)
	(envelope-from <cjwatson@ubuntu.com>) id 1PU0jY-0007x5-30
	for grub-devel@gnu.org; Sat, 18 Dec 2010 17:38:16 +0000
Received: from cjwatson by riva.pelham.vpn.ucam.org with local (Exim 4.69)
	(envelope-from <cjwatson@ubuntu.com>) id 1PU0jX-0001A4-0g
	for grub-devel@gnu.org; Sat, 18 Dec 2010 17:38:15 +0000
Date: Sat, 18 Dec 2010 17:38:14 +0000
From: Colin Watson <cjwatson@ubuntu.com>
To: grub-devel@gnu.org
Message-ID: <20101218173814.GA4451@riva.ucam.org>
References: <20101123133002.GE21862@riva.ucam.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20101123133002.GE21862@riva.ucam.org>
User-Agent: Mutt/1.5.18 (2008-05-17)
X-Originating-Smarthost01-IP: [82.69.40.219]
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: Pager weirdness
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
X-List-Received-Date: Sat, 18 Dec 2010 17:38:20 -0000

On Tue, Nov 23, 2010 at 01:30:02PM +0000, Colin Watson wrote:
> 2010-11-23  Colin Watson  <cjwatson@ubuntu.com>
> 
> 	* grub-core/normal/term.c (print_more): Make \r or \n scroll one
> 	line, and other keys scroll an entire page (previous handling was
> 	for \r and \n to scroll a page and other keys to scroll two lines).

Applied to trunk following an ack from Vladimir on IRC.

-- 
Colin Watson                                       [cjwatson@ubuntu.com]

