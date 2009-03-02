Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LeDjh-0007AU-O7
	for mharc-grub-devel@gnu.org; Mon, 02 Mar 2009 14:23:33 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LeDjg-0007AP-Tv
	for grub-devel@gnu.org; Mon, 02 Mar 2009 14:23:32 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LeDjd-0007AD-FN
	for grub-devel@gnu.org; Mon, 02 Mar 2009 14:23:31 -0500
Received: from [199.232.76.173] (port=41568 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LeDjd-0007AA-8q
	for grub-devel@gnu.org; Mon, 02 Mar 2009 14:23:29 -0500
Received: from barmail1.idig.net ([64.34.111.254]:43628)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <kevin@lacqui.com>) id 1LeDjc-0002L4-V6
	for grub-devel@gnu.org; Mon, 02 Mar 2009 14:23:29 -0500
Received: from nweb1.idig.net (nweb1.idig.net [216.187.70.70])
	by barmail1.idig.net (Spam Firewall) with ESMTP id 776B71F6850A
	for <grub-devel@gnu.org>; Mon,  2 Mar 2009 11:23:22 -0800 (PST)
Received: from nweb1.idig.net (nweb1.idig.net [216.187.70.70]) by
	barmail1.idig.net with ESMTP id wLmGKCgdy7EDvg2G for
	<grub-devel@gnu.org>; Mon, 02 Mar 2009 11:23:22 -0800 (PST)
Received: from s0106001c109f79db.gv.shawcable.net ([24.108.102.77]
	helo=[192.168.1.101]) by nweb1.idig.net with esmtpa (Exim 4.69)
	(envelope-from <kevin@lacqui.com>) id 1LeDjV-0004Nc-E7
	for grub-devel@gnu.org; Mon, 02 Mar 2009 11:23:21 -0800
Message-ID: <49AC31F1.6020806@lacqui.com>
Date: Mon, 02 Mar 2009 11:22:25 -0800
From: Kevin Lacquement <kevin@lacqui.com>
User-Agent: Thunderbird 2.0.0.19 (Windows/20081209)
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
X-Enigmail-Version: 0.95.7
OpenPGP: id=5282A213
Content-Type: text/plain; charset=ISO-8859-1
X-AntiAbuse: This header was added to track abuse,
	please include it with any abuse report
X-AntiAbuse: Primary Hostname - nweb1.idig.net
X-AntiAbuse: Original Domain - gnu.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - lacqui.com
X-Source: 
X-Source-Args: 
X-Source-Dir: 
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.4-2.6
Subject: Menus and Functions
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
X-List-Received-Date: Mon, 02 Mar 2009 19:23:33 -0000

-----BEGIN PGP SIGNED MESSAGE-----
Hash: SHA1

Greetings all,

I was browsing through the recent SVN head, and noticed that functions
and menu items are implemented separately.  I was wondering if there's
actually a reason for that.

It seems to me that a menu entry is nothing more than a function that,
instead of being referred to by a function name, is referred to by a
menu title.

Would it be difficult to re-implement menu entries to hold a function
pointer?  This should simplify the scripting engine, as it can all be
put into one place.

Cheers,
Kevin
- --
Sic non confunctus, non reficiat.
-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.9 (Cygwin)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org

iEYEARECAAYFAkmsMfEACgkQASQ0HFKCohNQYACfSs1SNshxsp/nD8S/yqZL3/f2
kVwAoIG4JEJIXp2Oqc4pTAHytfvdkusb
=3DANIt
-----END PGP SIGNATURE-----


