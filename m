Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NMWQc-00009x-5N
	for mharc-grub-devel@gnu.org; Sun, 20 Dec 2009 19:47:14 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NMWQZ-00009G-7J
	for grub-devel@gnu.org; Sun, 20 Dec 2009 19:47:11 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NMWQT-00008K-W6
	for grub-devel@gnu.org; Sun, 20 Dec 2009 19:47:10 -0500
Received: from [199.232.76.173] (port=35455 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NMWQT-00008H-QM
	for grub-devel@gnu.org; Sun, 20 Dec 2009 19:47:05 -0500
Received: from 197.red-80-32-81.staticip.rima-tde.net ([80.32.81.197]:36715
	helo=mail.pina.cat) by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <carles@pina.cat>) id 1NMWQT-0005SF-3X
	for grub-devel@gnu.org; Sun, 20 Dec 2009 19:47:05 -0500
Received: from pinux (82-45-164-87.cable.ubr06.hari.blueyonder.co.uk
	[82.45.164.87])
	by mail.pina.cat (Postfix) with ESMTP id 07E26288F3096
	for <grub-devel@gnu.org>; Mon, 21 Dec 2009 01:47:04 +0100 (CET)
Received: by pinux (Postfix, from userid 1000)
	id 9E3898F36; Mon, 21 Dec 2009 00:47:22 +0000 (GMT)
Date: Mon, 21 Dec 2009 00:47:22 +0000
From: Carles Pina i Estany <carles@pina.cat>
To: The development of GNU GRUB <grub-devel@gnu.org>
Message-ID: <20091221004722.GA12703@pina.cat>
References: <20091206182228.GA15091@pina.cat> <4B1D8E54.5010702@gmail.com>
	<20091221002140.GA8691@pina.cat>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20091221002140.GA8691@pina.cat>
User-Agent: Mutt/1.5.20 (2009-06-14)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: gettext: commands/*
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
X-List-Received-Date: Mon, 21 Dec 2009 00:47:11 -0000


Hi,

On Dec/21/2009, Carles Pina i Estany wrote:

> Because gettextizze and fix old strings is a bit confusing (for review
> and tracking the changes, etc.) I've prepared a patch that should fix

better writing:
"Because gettextize and fix old strings at the same time and in the same
patch can be a bit confusing"...

Personally I would commit all changes in two commits: one that fixes the
strings (clearify, capitalization, full stops, etc.) and when this one
is done another one with gettext support.
If you prefer to have everything in one tell me, else I will assume that
two is fine.

-- 
Carles Pina i Estany
	http://pinux.info


