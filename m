Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NMqan-00079A-P2
	for mharc-grub-devel@gnu.org; Mon, 21 Dec 2009 17:19:05 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NMqal-00078b-J0
	for grub-devel@gnu.org; Mon, 21 Dec 2009 17:19:03 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NMqag-00077S-IK
	for grub-devel@gnu.org; Mon, 21 Dec 2009 17:19:03 -0500
Received: from [199.232.76.173] (port=37079 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NMqag-00077P-Bq
	for grub-devel@gnu.org; Mon, 21 Dec 2009 17:18:58 -0500
Received: from 197.red-80-32-81.staticip.rima-tde.net ([80.32.81.197]:43468
	helo=mail.pina.cat) by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <carles@pina.cat>) id 1NMqaf-0006dD-Uu
	for grub-devel@gnu.org; Mon, 21 Dec 2009 17:18:58 -0500
Received: from pinux (82-45-164-87.cable.ubr06.hari.blueyonder.co.uk
	[82.45.164.87])
	by mail.pina.cat (Postfix) with ESMTP id A254F2890654F
	for <grub-devel@gnu.org>; Mon, 21 Dec 2009 23:18:56 +0100 (CET)
Received: by pinux (Postfix, from userid 1000)
	id A6652CB573; Mon, 21 Dec 2009 22:19:16 +0000 (GMT)
Date: Mon, 21 Dec 2009 22:19:16 +0000
From: Carles Pina i Estany <carles@pina.cat>
To: grub-devel@gnu.org
Message-ID: <20091221221916.GA26517@pina.cat>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/1.5.20 (2009-06-14)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: grub_error messages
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
X-List-Received-Date: Mon, 21 Dec 2009 22:19:04 -0000


Hi,

This comes from "gettext: commands/*" thread, but I feel that it's
already far from gettext :-)

Doing, in Grub:
grep grub_error commands/*

I would say that there are more strings without capitalization and
without full stop than with.

Then, two questions:
a) How we want these strings? I'll do a patch, but I prefer to agree
before

b) At beginning I thought that we would not gettext error messages, but
I see that lot of these messages appears to the end user. Do we gettext
using N_(" ") and then where it's printed I use _(" ") ? I would say
yes.

Thanks,

-- 
Carles Pina i Estany
	http://pinux.info


