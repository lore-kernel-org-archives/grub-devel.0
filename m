Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NAUqS-00080M-Tp
	for mharc-grub-devel@gnu.org; Tue, 17 Nov 2009 15:40:12 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NAUqQ-0007ye-OF
	for grub-devel@gnu.org; Tue, 17 Nov 2009 15:40:10 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NAUqK-0007uh-U1
	for grub-devel@gnu.org; Tue, 17 Nov 2009 15:40:09 -0500
Received: from [199.232.76.173] (port=41164 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NAUqK-0007uU-Dv
	for grub-devel@gnu.org; Tue, 17 Nov 2009 15:40:04 -0500
Received: from xvm-190-8.ghst.net ([217.70.190.8]:43882 helo=aybabtu.com)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1NAUqJ-00014F-W0
	for grub-devel@gnu.org; Tue, 17 Nov 2009 15:40:04 -0500
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1NAUqG-0008Ig-1x
	for grub-devel@gnu.org; Tue, 17 Nov 2009 21:40:00 +0100
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1NAUqF-0004dO-CW
	for grub-devel@gnu.org; Tue, 17 Nov 2009 21:39:59 +0100
Date: Tue, 17 Nov 2009 21:39:59 +0100
From: Robert Millan <rmh@aybabtu.com>
To: grub-devel@gnu.org
Message-ID: <20091117203959.GA17636@thorin>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Gettext support merged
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
X-List-Received-Date: Tue, 17 Nov 2009 20:40:11 -0000


Hi,

I merged gettext support into trunk, with a proof-of-concept Catalan
translation of a single string.

Note to translators: Code needs to be prepared before we're ready to
accept new translations.  We'll need your help, but not yet!  :-)

Note to developers: Feel free to add gettext support to new GRUB
utilities.  It is desireable for everything (or almost everything) under
util/.  Existing C and shell gettextizations could be useful as examples:

  $ bzr diff -r 1840..1841 util/i386/pc/grub-mkimage.c \
      util/grub.d/10_kfreebsd.in

As a special exception (in order to avoid tedious, repetitive work),
wrapping strings with _() function can be summarized with a single
entry per file when documenting in ChangeLog, e.g.:

	* util/something.c: Include `<grub/i18n.h>'.
	(main): Gettext initialization.
	Wrap translatable strings with _().

As for files outside util/, these shouldn't be translated yet, even if
they're used by some of GRUB utilities.  When Carles Pina's gettext-in-grub
work is complete, we can discuss about which ones are important enough for
the wrap overhead to pay off (at the least, this would include the ones shown
in main menu screen).

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


