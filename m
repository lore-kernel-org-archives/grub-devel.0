Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OVl58-0003N6-O2
	for mharc-grub-devel@gnu.org; Mon, 05 Jul 2010 08:47:30 -0400
Received: from [140.186.70.92] (port=42158 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OVl55-0003Kc-8w
	for grub-devel@gnu.org; Mon, 05 Jul 2010 08:47:28 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <cjwatson@ubuntu.com>) id 1OVl54-00036V-7h
	for grub-devel@gnu.org; Mon, 05 Jul 2010 08:47:27 -0400
Received: from smarthost03.mail.zen.net.uk ([212.23.3.142]:51910)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <cjwatson@ubuntu.com>) id 1OVl54-00036E-2M
	for grub-devel@gnu.org; Mon, 05 Jul 2010 08:47:26 -0400
Received: from [82.69.40.219] (helo=riva.pelham.vpn.ucam.org)
	by smarthost03.mail.zen.net.uk with esmtp (Exim 4.63)
	(envelope-from <cjwatson@ubuntu.com>) id 1OVl52-00011R-2k
	for grub-devel@gnu.org; Mon, 05 Jul 2010 12:47:24 +0000
Received: from cjwatson by riva.pelham.vpn.ucam.org with local (Exim 3.36 #1
	(Debian)) for grub-devel@gnu.org
	id 1OVl51-0006xI-00; Mon, 05 Jul 2010 13:47:23 +0100
Date: Mon, 5 Jul 2010 13:47:23 +0100
From: Colin Watson <cjwatson@ubuntu.com>
To: grub-devel@gnu.org
Message-ID: <20100705124723.GD21862@riva.ucam.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/1.5.18 (2008-05-17)
X-Originating-Smarthost03-IP: [82.69.40.219]
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: gfxterm/pager regression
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
X-List-Received-Date: Mon, 05 Jul 2010 12:47:29 -0000

gfxterm is behaving very oddly for me with 'set pager=1' right now; the
--MORE-- prompt appears after only a few lines of text have been output.
It looks rather as if it is counting the number of output characters as
if they were the number of output lines.  This doesn't happen when the
terminal output is an ordinary VGA console.

Looking at normal/term.c:put_glyphs_terminal, it seems that it
increments state->num_lines after every glyph.  This seems pretty odd.
Doesn't it need to do something a bit smarter than that?  Vladimir, is
this a regression from your bidi branch merge?

Thanks,

-- 
Colin Watson                                       [cjwatson@ubuntu.com]

