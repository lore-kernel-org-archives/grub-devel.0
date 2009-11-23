Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NCMaO-0006P2-9J
	for mharc-grub-devel@gnu.org; Sun, 22 Nov 2009 19:15:20 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NCMaN-0006On-2C
	for grub-devel@gnu.org; Sun, 22 Nov 2009 19:15:19 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NCMaI-0006Nr-Nm
	for grub-devel@gnu.org; Sun, 22 Nov 2009 19:15:18 -0500
Received: from [199.232.76.173] (port=41107 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NCMaI-0006No-Ge
	for grub-devel@gnu.org; Sun, 22 Nov 2009 19:15:14 -0500
Received: from 197.red-80-32-81.staticip.rima-tde.net ([80.32.81.197]:33385
	helo=mail.pina.cat) by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <carles@pina.cat>) id 1NCMaH-0007Bw-Ug
	for grub-devel@gnu.org; Sun, 22 Nov 2009 19:15:14 -0500
Received: from pinux (82-45-164-87.cable.ubr06.hari.blueyonder.co.uk
	[82.45.164.87])
	by mail.pina.cat (Postfix) with ESMTP id 23212288FBA2F
	for <grub-devel@gnu.org>; Mon, 23 Nov 2009 01:15:13 +0100 (CET)
Received: by pinux (Postfix, from userid 1000)
	id 91FAF69D; Mon, 23 Nov 2009 00:15:18 +0000 (GMT)
Date: Mon, 23 Nov 2009 00:15:18 +0000
From: Carles Pina i Estany <carles@pina.cat>
To: grub-devel@gnu.org
Message-ID: <20091123001518.GA13208@pina.cat>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/1.5.20 (2009-06-14)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: gettext order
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
X-List-Received-Date: Mon, 23 Nov 2009 00:15:19 -0000


Hello,

Tomorrow Monday I will probably gettextize the help of the all
grub_register_command.

Is it all right?

In general, I would translate mainly all grub_printf that has user
messages. I will do it in a different patch set than the
grub_register_command.

From the utilities, something that would be good to priorize?

-- 
Carles Pina i Estany
	http://pinux.info


