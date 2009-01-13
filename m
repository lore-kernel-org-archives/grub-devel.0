Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LMrUS-0000aS-La
	for mharc-grub-devel@gnu.org; Tue, 13 Jan 2009 17:12:04 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LMrUR-0000X3-5q
	for grub-devel@gnu.org; Tue, 13 Jan 2009 17:12:03 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LMrUP-0000TI-IZ
	for grub-devel@gnu.org; Tue, 13 Jan 2009 17:12:02 -0500
Received: from [199.232.76.173] (port=34890 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LMrUP-0000Sz-Co
	for grub-devel@gnu.org; Tue, 13 Jan 2009 17:12:01 -0500
Received: from 197.red-80-32-81.staticip.rima-tde.net ([80.32.81.197]:45835
	helo=mail.pina.cat) by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <carles@pina.cat>) id 1LMrUO-00086o-NS
	for grub-devel@gnu.org; Tue, 13 Jan 2009 17:12:01 -0500
Received: from pinux (107.60.221.87.dynamic.jazztel.es [87.221.60.107])
	by mail.pina.cat (Postfix) with ESMTP id A582D28904CA1
	for <grub-devel@gnu.org>; Tue, 13 Jan 2009 23:11:57 +0100 (CET)
Received: by pinux (Postfix, from userid 1000)
	id 7A9E02A3C; Tue, 13 Jan 2009 23:11:56 +0100 (CET)
Date: Tue, 13 Jan 2009 23:11:56 +0100
From: Carles Pina i Estany <carles@pina.cat>
To: grub-devel@gnu.org
Message-ID: <20090113221156.GA23534@pina.cat>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: gettext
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
X-List-Received-Date: Tue, 13 Jan 2009 22:12:03 -0000


Hello,

I was thinking to implement some kind of internalization in Grub2. We
discussed some months ago, but now I have been playing with something
and thinking a bit more how to do it.

I have done a "draft" program (working, not shareable -needs some
clenaup-, in standalone C) that getting a .mo file and string translates
the string.

I've based my implementation on:
http://www.gnu.org/software/autoconf/manual/gettext/MO-Files.html
(the basic one is about 200 lines)

I'm not using the gettext hash table so I safe some space (in the .mo
files and code), and Grub doesn't have so much strings to need the hash.
Also, I'm using bisection to search a bit faster. I'm using msgmft
--no-hash to not include the hash in the .mo file.

* SCRIPTS (userland)
We could add gettext support using external gettext program like I
commented here:
http://lists.gnu.org/archive/html/grub-devel/2008-12/msg00030.html

or we could use the Grub2 "gettext mo reader" program (already
implemented the basic version): so we would be testing our mo reader
even in userland, and have one less dependency: gettext binary (in
Debian it comes with gettext-base package).

Which are your thoughts for it?

* GRUB2
My idea is to create in Grub2 a function called _("..."). This function
will exist in standard Grub2 and return the same string that it's
passed.

Then I would implement a module that overwrites this function and does
something like:
a) get Grub2 language variable (to decide the language)
b) open the language file and search for the string that the function
received
c) return the translation (or same string if could not be find)

Thing to maybe improve:
not open the .mo file everytime and read a couple of headers (just a few
fseek and fread, actually) and do it only when the variable is changed.
So I would need a hook to reopen the .mo file and load some .mo file
information when the user changes the variable or perhaps check the
previous variable value with the current one and reopen the file if it's
different.

Would someone do it in a different way? Which way?

Thanks,

-- 
Carles Pina i Estany		GPG id: 0x17756391
	http://pinux.info


