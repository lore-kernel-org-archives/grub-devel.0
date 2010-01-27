Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NZvj8-0007HC-MQ
	for mharc-grub-devel@gnu.org; Tue, 26 Jan 2010 19:25:46 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NZvj7-0007G8-4q
	for grub-devel@gnu.org; Tue, 26 Jan 2010 19:25:45 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NZvj2-0007CS-3E
	for grub-devel@gnu.org; Tue, 26 Jan 2010 19:25:44 -0500
Received: from [199.232.76.173] (port=36051 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NZvj1-0007CI-V2
	for grub-devel@gnu.org; Tue, 26 Jan 2010 19:25:40 -0500
Received: from 197.red-80-32-81.staticip.rima-tde.net ([80.32.81.197]:47417
	helo=mail.pina.cat) by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <carles@pina.cat>) id 1NZvj1-0007nJ-LQ
	for grub-devel@gnu.org; Tue, 26 Jan 2010 19:25:39 -0500
Received: from pinux (unknown [82.45.164.87])
	by mail.pina.cat (Postfix) with ESMTPA id E4D93288F2FEE
	for <grub-devel@gnu.org>; Wed, 27 Jan 2010 01:25:36 +0100 (CET)
Received: by pinux (Postfix, from userid 1000)
	id 56500F7A1D; Wed, 27 Jan 2010 00:25:35 +0000 (GMT)
Date: Wed, 27 Jan 2010 00:25:35 +0000
From: Carles Pina i Estany <carles@pina.cat>
To: grub-devel@gnu.org
Message-ID: <20100127002535.GA28844@pina.cat>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/1.5.20 (2009-06-14)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: gettext util/*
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
X-List-Received-Date: Wed, 27 Jan 2010 00:25:45 -0000


Hi,

Here is the first patch to gettextizze strings in util/* (well, before
some things has been done).

Vladimir suggested to not gettext:
+      printf (_("\nGlyph #%d, U+%04x\n"), num, glyph->char_code);
+      printf (_("Width %d, Height %d, X offset %d, Y offset %d, Device
width %d\n"),

I'm fine to leave it out.

It gettexts mainly everything but not grub_util_error / grub_util_info
calls, waiting how we handle it (to be discussed later in another
thread).

Any feedback?

Thanks,

-- 
Carles Pina i Estany
	http://pinux.info


