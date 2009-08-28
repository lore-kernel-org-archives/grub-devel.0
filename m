Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Mh1SL-0004hg-BX
	for mharc-grub-devel@gnu.org; Fri, 28 Aug 2009 09:25:29 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Mh1SJ-0004gS-U9
	for grub-devel@gnu.org; Fri, 28 Aug 2009 09:25:28 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Mh1SF-0004ap-6g
	for grub-devel@gnu.org; Fri, 28 Aug 2009 09:25:27 -0400
Received: from [199.232.76.173] (port=37896 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Mh1SF-0004aa-2E
	for grub-devel@gnu.org; Fri, 28 Aug 2009 09:25:23 -0400
Received: from smarthost01.mail.zen.net.uk ([212.23.3.140]:46880)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <cjwatson@ubuntu.com>) id 1Mh1SE-0002kZ-L5
	for grub-devel@gnu.org; Fri, 28 Aug 2009 09:25:22 -0400
Received: from [82.69.40.219] (helo=riva.pelham.vpn.ucam.org)
	by smarthost01.mail.zen.net.uk with esmtp (Exim 4.63)
	(envelope-from <cjwatson@ubuntu.com>) id 1Mh1SB-0005FI-Mq
	for grub-devel@gnu.org; Fri, 28 Aug 2009 13:25:19 +0000
Received: from cjwatson by riva.pelham.vpn.ucam.org with local (Exim 3.36 #1
	(Debian)) for grub-devel@gnu.org
	id 1Mh1SB-0000Jj-00; Fri, 28 Aug 2009 14:25:19 +0100
Date: Fri, 28 Aug 2009 14:25:19 +0100
From: Colin Watson <cjwatson@ubuntu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20090828132518.GG13423@riva.ucam.org>
References: <20090826235518.GV11691@riva.ucam.org>
	<20090828124845.GD15030@thorin>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20090828124845.GD15030@thorin>
User-Agent: Mutt/1.5.18 (2008-05-17)
X-Originating-Smarthost01-IP: [82.69.40.219]
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: [PATCH] Compiler warning in grub_cmdline_get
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
X-List-Received-Date: Fri, 28 Aug 2009 13:25:28 -0000

On Fri, Aug 28, 2009 at 02:48:45PM +0200, Robert Millan wrote:
> On Thu, Aug 27, 2009 at 12:55:18AM +0100, Colin Watson wrote:
> > 2009-08-27  Colin Watson  <cjwatson@ubuntu.com>
> > 
> > 	* normal/cmdline.c (grub_cmdline_get): Supply a format string as
> > 	the first argument to grub_printf.
> 
> Thanks Colin.  For obvious fixes like this one, feel free to commit them
> right away.

OK, done.

-- 
Colin Watson                                       [cjwatson@ubuntu.com]


