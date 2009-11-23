Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NCN2T-0001ty-NA
	for mharc-grub-devel@gnu.org; Sun, 22 Nov 2009 19:44:21 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NCN2S-0001td-Eg
	for grub-devel@gnu.org; Sun, 22 Nov 2009 19:44:20 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NCN2N-0001sx-Ez
	for grub-devel@gnu.org; Sun, 22 Nov 2009 19:44:19 -0500
Received: from [199.232.76.173] (port=41887 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NCN2N-0001sm-8u
	for grub-devel@gnu.org; Sun, 22 Nov 2009 19:44:15 -0500
Received: from 197.red-80-32-81.staticip.rima-tde.net ([80.32.81.197]:36701
	helo=mail.pina.cat) by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <carles@pina.cat>) id 1NCN2M-0002S0-MI
	for grub-devel@gnu.org; Sun, 22 Nov 2009 19:44:14 -0500
Received: from pinux (82-45-164-87.cable.ubr06.hari.blueyonder.co.uk
	[82.45.164.87])
	by mail.pina.cat (Postfix) with ESMTP id 30492288FBA2F
	for <grub-devel@gnu.org>; Mon, 23 Nov 2009 01:44:13 +0100 (CET)
Received: by pinux (Postfix, from userid 1000)
	id 8E119CB2; Mon, 23 Nov 2009 00:44:18 +0000 (GMT)
Date: Mon, 23 Nov 2009 00:44:18 +0000
From: Carles Pina i Estany <carles@pina.cat>
To: grub-devel@gnu.org
Message-ID: <20091123004418.GA14340@pina.cat>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/1.5.20 (2009-06-14)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: bazaar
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
X-List-Received-Date: Mon, 23 Nov 2009 00:44:20 -0000


Hello,

I have to go to sleep now, but I've realized about a mistake or at least
unexpected behaviour.

After merging trunk with people/carles/gettext as Robert said I have been
committing and pushing a couple of things to people/carles/gettext. But I think
that after I merged it trunk now is always merged with carles/gettext .

revno 1848 and 1849 in trunk are pushes to my branch (or at least this
was my intention). After a clean checkout from trunk, doing bzr log:

------------------------------------------------------------
revno: 1849
committer: Carles Pina i Estany <carles@pina.cat>
branch nick: carlesgettext
timestamp: Sun 2009-11-22 23:41:06 +0000
message:
  2009-11-22  Carles Pina i Estany <carles@pina.cat>
  
        * normal/menu_text.c (get_spaces): New function.
        (print_timeout): Gettextize, add spaces to the localized string.
------------------------------------------------------------
revno: 1848
committer: Carles Pina i Estany <carles@pina.cat>
branch nick: carlesgettext
timestamp: Sun 2009-11-22 22:24:54 +0000
message:
  2009-11-22  Carles Pina i Estany <carles@pina.cat>
  
        * normal/menu_text.c: Gettexttize but not print_timeout function.
        * normal/main.c: Gettexttize.
        * normal/menu_entry.c: Likewise.
------------------------------------------------------------

1848 should be fine but I sent some hours ago a mail to discuss and
confirm it. So we should check, etc. 1849 is a file to track my changes
but not in trunk

How we proceed? Should I stop working with people/gettext ?
Should we "unmerge" and merge?

Thank and apologizes for the bazaar messes ups, 

-- 
Carles Pina i Estany
	http://pinux.info


