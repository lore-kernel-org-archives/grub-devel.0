Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Nu7Eb-00085Q-Li
	for mharc-grub-devel@gnu.org; Tue, 23 Mar 2010 12:45:41 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Nu7Ea-00083L-Ah
	for grub-devel@gnu.org; Tue, 23 Mar 2010 12:45:40 -0400
Received: from [140.186.70.92] (port=50819 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Nu7EZ-000817-1o
	for grub-devel@gnu.org; Tue, 23 Mar 2010 12:45:40 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <glaubitz@physik.fu-berlin.de>) id 1Nu7EX-00068u-HG
	for grub-devel@gnu.org; Tue, 23 Mar 2010 12:45:38 -0400
Received: from outpost1.zedat.fu-berlin.de ([130.133.4.66]:54656)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <glaubitz@physik.fu-berlin.de>) id 1Nu7EX-00068h-C4
	for grub-devel@gnu.org; Tue, 23 Mar 2010 12:45:37 -0400
Received: from relay1.zedat.fu-berlin.de ([130.133.4.67])
	by outpost1.zedat.fu-berlin.de (Exim 4.69)
	for grub-devel@gnu.org with esmtp
	(envelope-from <glaubitz@physik.fu-berlin.de>)
	id <1Nu7EW-0001nb-02>; Tue, 23 Mar 2010 17:45:36 +0100
Received: from mx.physik.fu-berlin.de ([160.45.64.218])
	by relay1.zedat.fu-berlin.de (Exim 4.69)
	for grub-devel@gnu.org with esmtp
	(envelope-from <glaubitz@physik.fu-berlin.de>)
	id <1Nu7EV-0002I0-Tq>; Tue, 23 Mar 2010 17:45:35 +0100
Received: from z6.physik.fu-berlin.de ([160.45.66.66])
	by mx.physik.fu-berlin.de with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.69) (envelope-from <glaubitz@physik.fu-berlin.de>)
	id 1Nu7EV-000221-Of
	for grub-devel@gnu.org; Tue, 23 Mar 2010 17:45:35 +0100
Received: from glaubitz by z6.physik.fu-berlin.de with local (Exim 4.71 #1
	(Debian)) id 1Nu7EV-0003d5-NM
	for <grub-devel@gnu.org>; Tue, 23 Mar 2010 17:45:35 +0100
Date: Tue, 23 Mar 2010 17:45:35 +0100
To: grub-devel@gnu.org
Message-ID: <20100323164535.GC27981@physik.fu-berlin.de>
MIME-Version: 1.0
Content-Type: multipart/mixed; boundary="eJnRUKwClWJh1Khz"
Content-Disposition: inline
User-Agent: Mutt/1.5.20 (2009-06-14)
From: Adrian Glaubitz <glaubitz@physik.fu-berlin.de>
X-Originating-IP: 160.45.64.218
X-ZEDAT-Hint: A
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: [PATCH] Grammar fix for loadable module support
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
X-List-Received-Date: Tue, 23 Mar 2010 16:45:40 -0000


--eJnRUKwClWJh1Khz
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Hi,

my machine just stopped at boot because of a GRUB error with the error
message:

"error: the symbol 'grub_env_find' not found."

The grammar of that error message is a bit weird so I changed the
sentence into a more common grammar for error messages:

"error: symbol not found: 'grub_env_find'."

Please find the attached mini patch ;).

Adrian

--eJnRUKwClWJh1Khz
Content-Type: text/x-diff; charset=us-ascii
Content-Disposition: attachment; filename="0001_loadable_module_support_grammar_fix.patch"

--- kern/dl.c	2010-03-23 17:10:21.000000000 +0100
+++ kern/dl.c.new2	2010-03-23 17:13:56.000000000 +0100
@@ -348,7 +348,7 @@
 	      sym->st_value = (Elf_Addr) grub_dl_resolve_symbol (name);
 	      if (! sym->st_value)
 		return grub_error (GRUB_ERR_BAD_MODULE,
-				   "the symbol `%s' not found", name);
+				   "symbol not found: `%s'", name);
 	    }
 	  else
 	    {

--eJnRUKwClWJh1Khz--


