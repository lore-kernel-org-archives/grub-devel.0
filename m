Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LQm6r-0007hz-0Y
	for mharc-grub-devel@gnu.org; Sat, 24 Jan 2009 12:15:53 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LQm6o-0007gi-Ex
	for grub-devel@gnu.org; Sat, 24 Jan 2009 12:15:50 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LQm6n-0007gW-L8
	for grub-devel@gnu.org; Sat, 24 Jan 2009 12:15:49 -0500
Received: from [199.232.76.173] (port=54372 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LQm6n-0007gT-GV
	for grub-devel@gnu.org; Sat, 24 Jan 2009 12:15:49 -0500
Received: from 197.red-80-32-81.staticip.rima-tde.net ([80.32.81.197]:48284
	helo=mail.pina.cat) by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <carles@pina.cat>) id 1LQm6n-0000l0-5g
	for grub-devel@gnu.org; Sat, 24 Jan 2009 12:15:49 -0500
Received: from pinux (unknown [192.168.0.78])
	by mail.pina.cat (Postfix) with ESMTP id EBA3A28904CA0
	for <grub-devel@gnu.org>; Sat, 24 Jan 2009 18:15:47 +0100 (CET)
Received: by pinux (Postfix, from userid 1000)
	id E57B8C6069; Sat, 24 Jan 2009 18:15:46 +0100 (CET)
Date: Sat, 24 Jan 2009 18:15:46 +0100
From: Carles Pina i Estany <carles@pina.cat>
To: grub-devel@gnu.org
Message-ID: <20090124171546.GA31988@pina.cat>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: multiple keyboard layous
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
X-List-Received-Date: Sat, 24 Jan 2009 17:15:51 -0000


Hello,

I've started working on multiple keyboard layouts. It will be long until
I send any patch (and I prefer to finish gettext before). I only warn
you just in case someone has the idea to work on it.

The general idea:
Create a module that reads /usr/share/keymaps and then fills a new
static char keyboard_map, keyboard_map_shift and probably
keyboard_map_alt (not available in Grub now).

Like gettext, when this module is charged it will change the
keyboard_map to the new ones, the layout will be based on some
variables, etc.

Cheers,

-- 
Carles Pina i Estany		GPG id: 0x17756391
	http://pinux.info


