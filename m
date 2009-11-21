Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NBxaV-0003xd-0v
	for mharc-grub-devel@gnu.org; Sat, 21 Nov 2009 16:33:47 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NBxaS-0003wP-5e
	for grub-devel@gnu.org; Sat, 21 Nov 2009 16:33:44 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NBxaN-0003vE-NG
	for grub-devel@gnu.org; Sat, 21 Nov 2009 16:33:43 -0500
Received: from [199.232.76.173] (port=58147 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NBxaN-0003v8-Bu
	for grub-devel@gnu.org; Sat, 21 Nov 2009 16:33:39 -0500
Received: from 197.red-80-32-81.staticip.rima-tde.net ([80.32.81.197]:50805
	helo=mail.pina.cat) by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <carles@pina.cat>) id 1NBxaM-0006A6-M8
	for grub-devel@gnu.org; Sat, 21 Nov 2009 16:33:39 -0500
Received: from pinux (82-45-164-87.cable.ubr06.hari.blueyonder.co.uk
	[82.45.164.87])
	by mail.pina.cat (Postfix) with ESMTP id A58712890654F
	for <grub-devel@gnu.org>; Sat, 21 Nov 2009 22:33:37 +0100 (CET)
Received: by pinux (Postfix, from userid 1000)
	id CAD02E169C; Sat, 21 Nov 2009 21:33:42 +0000 (GMT)
Date: Sat, 21 Nov 2009 21:33:42 +0000
From: Carles Pina i Estany <carles@pina.cat>
To: grub-devel@gnu.org
Message-ID: <20091121213342.GA25774@pina.cat>
References: <20091121212712.GA25254@pina.cat>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20091121212712.GA25254@pina.cat>
User-Agent: Mutt/1.5.20 (2009-06-14)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: merging of gettext branch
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
X-List-Received-Date: Sat, 21 Nov 2009 21:33:44 -0000


Hi,

On Nov/21/2009, Carles Pina i Estany wrote:

> My gettext branch:
> bzr.savannah.gnu.org/srv/bzr/grub/people/cpina/gettext/

If the branch wants to be merged I suggest to use this ChangeLog:
--------
YYYY-MM-DD  Carles Pina i Estany <carles@pina.cat>

        * conf/common.rmk: Add grub-gettext_lib target, dependency and
          SOURCES, CFLAGS, LDFLAGS
        * gettext/gettext.c: New file with gettext implementation
        * include/grub/i18n_grub.h: New file with grub_gettext macros
        * include/grub/misc.h: Define macro _(char *s). Declare
          grub_gettext_dummy and grub_gettext
        * kern/misc.c: Define grub_gettext symbol implementation of the
          grub_gettext_dummy function
        * normal/menu_text.c: Gettextize one message in print_message
        * po/POTFILES: Adds normal/menu_text.c
        * po/ca.po: Adds the new string
        * util/grub.d/00_header.in: defines gettext variables and loads
          the module
--------

Since the commits of the branch doesn't follow the rules correctly

-- 
Carles Pina i Estany
	http://pinux.info


