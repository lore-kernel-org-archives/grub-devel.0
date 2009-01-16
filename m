Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LNwEl-0005gq-N2
	for mharc-grub-devel@gnu.org; Fri, 16 Jan 2009 16:28:19 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LNwEj-0005fc-W1
	for grub-devel@gnu.org; Fri, 16 Jan 2009 16:28:18 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LNwEi-0005ee-Be
	for grub-devel@gnu.org; Fri, 16 Jan 2009 16:28:17 -0500
Received: from [199.232.76.173] (port=39106 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LNwEi-0005eX-2i
	for grub-devel@gnu.org; Fri, 16 Jan 2009 16:28:16 -0500
Received: from 197.red-80-32-81.staticip.rima-tde.net ([80.32.81.197]:57109
	helo=mail.pina.cat) by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <carles@pina.cat>) id 1LNwEh-0007Ut-Gj
	for grub-devel@gnu.org; Fri, 16 Jan 2009 16:28:15 -0500
Received: from pinux (unknown [192.168.0.78])
	by mail.pina.cat (Postfix) with ESMTP id A1AF6288FBA35
	for <grub-devel@gnu.org>; Fri, 16 Jan 2009 22:28:12 +0100 (CET)
Received: by pinux (Postfix, from userid 1000)
	id 4C384710; Fri, 16 Jan 2009 22:28:12 +0100 (CET)
Date: Fri, 16 Jan 2009 22:28:12 +0100
From: Carles Pina i Estany <carles@pina.cat>
To: grub-devel@gnu.org
Message-ID: <20090116212812.GA14507@pina.cat>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: changing a function pointer in a module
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
X-List-Received-Date: Fri, 16 Jan 2009 21:28:18 -0000


Hello,

I'm doing some more gettext stuff. Right now I have (relevant code for
the problem):

(briefly: the problem is that I'm changing a function pointer inside
gettext module code and it's not changed in other parts in Grub, even
when it's defined in include/grub/misc.h and only there)

include/grub/misc.h:
char* EXPORT_FUNC(grub_gettext_dummy) (const char *s);
char* EXPORT_FUNC((*grub_gettext)) (const char *s);

(I've done tests without EXPORT_FUNC and with EXPORT_VAR for
grub_gettext)

In normal/main.c, GRUB_MOD_INIT(normal) I have:
  grub_gettext = grub_gettext_dummy;

In normal/cmdline.c, in grub_cmdline_run and after "ESC at any time
exits":
grub_printf("grub_gettext: %d\n",grub_gettext);

In gettext/gettext.c, GRUB_MOD_INIT(gettext):
  grub_gettext = grub_gettext_translate;
  grub_printf("grub_gettext: %d\n",grub_gettext);

First time that I type "C" in Grub menu, I read grub_gettext: XXXX.

Then I insmod my module and it prints grub_printf("grub_gettext:
%d\n",grub_gettext);  (different value, of course).

I press ESC (to go to Grub menu) and C (to go to the command line) and I
get the first grub_gettext value, not the one that I changed.

How so? I don't declare grub_gettext again, how I can change (and check
that it's changed) but not changed back?

I even tried to not assign in normal/main.c (just in case that code part
is executed two times) but still it didn't work (again, value has not
been changed).

Thanks,

-- 
Carles Pina i Estany		GPG id: 0x17756391
	http://pinux.info


