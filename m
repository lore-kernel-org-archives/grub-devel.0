Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OFSD8-0008AG-Ai
	for mharc-grub-devel@gnu.org; Fri, 21 May 2010 09:24:22 -0400
Received: from [140.186.70.92] (port=43985 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OFSD4-0007wt-PO
	for grub-devel@gnu.org; Fri, 21 May 2010 09:24:19 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <cjwatson@ubuntu.com>) id 1OFS5w-0001gP-7F
	for grub-devel@gnu.org; Fri, 21 May 2010 09:16:58 -0400
Received: from smarthost03.mail.zen.net.uk ([212.23.3.142]:54228)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <cjwatson@ubuntu.com>) id 1OFS5v-0001fW-UH
	for grub-devel@gnu.org; Fri, 21 May 2010 09:16:56 -0400
Received: from [82.69.40.219] (helo=riva.pelham.vpn.ucam.org)
	by smarthost03.mail.zen.net.uk with esmtp (Exim 4.63)
	(envelope-from <cjwatson@ubuntu.com>) id 1OFS5u-0001ua-Gf
	for grub-devel@gnu.org; Fri, 21 May 2010 13:16:54 +0000
Received: from cjwatson by riva.pelham.vpn.ucam.org with local (Exim 3.36 #1
	(Debian)) for grub-devel@gnu.org
	id 1OFS5t-00011T-00; Fri, 21 May 2010 14:16:53 +0100
Date: Fri, 21 May 2010 14:16:53 +0100
From: Colin Watson <cjwatson@ubuntu.com>
To: grub-devel@gnu.org
Message-ID: <20100521131653.GE21862@riva.ucam.org>
References: <4BF65BB0.6010303@gmail.com> <20100521105714.GD21862@riva.ucam.org>
	<4BF67A58.5070702@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <4BF67A58.5070702@gmail.com>
User-Agent: Mutt/1.5.18 (2008-05-17)
X-Originating-Smarthost03-IP: [82.69.40.219]
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: Option handling in grub-mkconfig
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
X-List-Received-Date: Fri, 21 May 2010 13:24:20 -0000

On Fri, May 21, 2010 at 02:19:36PM +0200, Grégoire Sutre wrote:
> Thanks for the patch, it works fine.  I'm just wondering: Is keeping
> `-o' worth the extra complication?

I think so.  It's probably stuck in a number of people's heads by now.

If we want to simplify things, we should use something like getopt(1) as
I think I proposed a while back, although that's not entirely without
its problems.  TBH I don't think the complication here is a big deal;
it's just one option and it doesn't change often.

-- 
Colin Watson                                       [cjwatson@ubuntu.com]

