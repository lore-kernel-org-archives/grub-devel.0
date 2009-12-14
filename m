Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NKKe1-0007RY-Nj
	for mharc-grub-devel@gnu.org; Mon, 14 Dec 2009 18:48:01 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NKKe0-0007RN-3R
	for grub-devel@gnu.org; Mon, 14 Dec 2009 18:48:00 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NKKdv-0007PA-AS
	for grub-devel@gnu.org; Mon, 14 Dec 2009 18:47:59 -0500
Received: from [199.232.76.173] (port=52304 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NKKdv-0007P5-7t
	for grub-devel@gnu.org; Mon, 14 Dec 2009 18:47:55 -0500
Received: from 197.red-80-32-81.staticip.rima-tde.net ([80.32.81.197]:53011
	helo=mail.pina.cat) by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <carles@pina.cat>) id 1NKKdu-0001UQ-QW
	for grub-devel@gnu.org; Mon, 14 Dec 2009 18:47:55 -0500
Received: from pinux (82-45-164-87.cable.ubr06.hari.blueyonder.co.uk
	[82.45.164.87])
	by mail.pina.cat (Postfix) with ESMTP id EC25428415525
	for <grub-devel@gnu.org>; Tue, 15 Dec 2009 00:47:51 +0100 (CET)
Received: by pinux (Postfix, from userid 1000)
	id 9894DD16C; Mon, 14 Dec 2009 23:48:08 +0000 (GMT)
Date: Mon, 14 Dec 2009 23:48:08 +0000
From: Carles Pina i Estany <carles@pina.cat>
To: grub-devel@gnu.org
Message-ID: <20091214234808.GC29506@pina.cat>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/1.5.20 (2009-06-14)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Unittests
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
X-List-Received-Date: Mon, 14 Dec 2009 23:48:00 -0000


Hello,

I remember that BVK was interested to add some unit tests in Grub2.

Soon, when gettext will be a bit more far I' could write a unit test for
gettext module (habit from work :-) -actually I wanted to do even if I
don't publish it).

Writing a unittest for gettext it's very easy: it just needs a couple of
.mo and a script executing gettext "string" and checking that the result
is "string translated". Will get more interesting when ngettext will
come too :-)

So, BVK, once you have the infrastructure if you ping me gettext could
be your guinea pig.

Cheers,

-- 
Carles Pina i Estany
	http://pinux.info


