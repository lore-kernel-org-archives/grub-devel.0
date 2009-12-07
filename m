Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NHhL3-0003Jt-Fh
	for mharc-grub-devel@gnu.org; Mon, 07 Dec 2009 12:25:33 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NHhL0-0003G8-BQ
	for grub-devel@gnu.org; Mon, 07 Dec 2009 12:25:30 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NHhKv-0003AI-7r
	for grub-devel@gnu.org; Mon, 07 Dec 2009 12:25:29 -0500
Received: from [199.232.76.173] (port=51114 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NHhKu-0003A1-Vy
	for grub-devel@gnu.org; Mon, 07 Dec 2009 12:25:25 -0500
Received: from smarthost03.mail.zen.net.uk ([212.23.3.142]:35402)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <cjwatson@ubuntu.com>) id 1NHhKv-0005ID-9N
	for grub-devel@gnu.org; Mon, 07 Dec 2009 12:25:25 -0500
Received: from [82.69.40.219] (helo=riva.pelham.vpn.ucam.org)
	by smarthost03.mail.zen.net.uk with esmtp (Exim 4.63)
	(envelope-from <cjwatson@ubuntu.com>) id 1NHhKt-0005Av-Gu
	for grub-devel@gnu.org; Mon, 07 Dec 2009 17:25:23 +0000
Received: from cjwatson by riva.pelham.vpn.ucam.org with local (Exim 3.36 #1
	(Debian)) for grub-devel@gnu.org
	id 1NHhKs-0008Bs-00; Mon, 07 Dec 2009 17:25:22 +0000
Date: Mon, 7 Dec 2009 17:25:22 +0000
From: Colin Watson <cjwatson@ubuntu.com>
To: grub-devel@gnu.org
Message-ID: <20091207172522.GA31361@riva.ucam.org>
References: <20091207142806.GB6439@riva.ucam.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20091207142806.GB6439@riva.ucam.org>
User-Agent: Mutt/1.5.18 (2008-05-17)
X-Originating-Smarthost03-IP: [82.69.40.219]
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: [RFC] Dynamic device.map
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
X-List-Received-Date: Mon, 07 Dec 2009 17:25:31 -0000

On Mon, Dec 07, 2009 at 02:28:06PM +0000, Colin Watson wrote:
> As Robert said recently, we're trying to get rid of our reliance on
> device.map. Right now, it is still necessary to at least have entries in
> device.map for any disks you wish to use with GRUB, although they don't
> have to be particularly sensible; any bidirectional mapping will do (at
> least as long as the 'search' command works).
> 
> I'd like to make it possible to run with no device.map at all, since
> that makes it possible to plug in new disks without having to
> reconfigure GRUB. Here's a draft patch to do this. I haven't supplied a
> ChangeLog entry yet since it isn't suitable for commit yet, as noted in
> TODO comments, but I'd welcome comments on the approach here.

Ah, I hadn't noticed r1870, sorry. Am I right in believing that my patch
is obsolete, then?

-- 
Colin Watson                                       [cjwatson@ubuntu.com]


