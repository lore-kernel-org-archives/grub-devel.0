Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NEogM-00041o-IE
	for mharc-grub-devel@gnu.org; Sun, 29 Nov 2009 13:39:38 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NEogL-0003zb-54
	for grub-devel@gnu.org; Sun, 29 Nov 2009 13:39:37 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NEogG-0003vf-HG
	for grub-devel@gnu.org; Sun, 29 Nov 2009 13:39:36 -0500
Received: from [199.232.76.173] (port=43433 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NEogG-0003vc-Ak
	for grub-devel@gnu.org; Sun, 29 Nov 2009 13:39:32 -0500
Received: from 197.red-80-32-81.staticip.rima-tde.net ([80.32.81.197]:44337
	helo=mail.pina.cat) by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <carles@pina.cat>) id 1NEogF-0002TC-Sr
	for grub-devel@gnu.org; Sun, 29 Nov 2009 13:39:32 -0500
Received: from pinux (82-45-164-87.cable.ubr06.hari.blueyonder.co.uk
	[82.45.164.87])
	by mail.pina.cat (Postfix) with ESMTP id D347D288FBA3F
	for <grub-devel@gnu.org>; Sun, 29 Nov 2009 19:39:30 +0100 (CET)
Received: by pinux (Postfix, from userid 1000)
	id 33633A769F; Sun, 29 Nov 2009 18:39:36 +0000 (GMT)
Date: Sun, 29 Nov 2009 18:39:36 +0000
From: Carles Pina i Estany <carles@pina.cat>
To: grub-devel@gnu.org
Message-ID: <20091129183936.GB19323@pina.cat>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/1.5.20 (2009-06-14)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: var=foo should be valid?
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
X-List-Received-Date: Sun, 29 Nov 2009 18:39:37 -0000


Hello,

Right now in Grub2 a user could do:
name=john
set name=john

both are valid.

(first one has a bug but very easy to fix, even thought I would maybe
refactor this code to implement in other way)

Question that arised in IRC: should be support the first one or not? Two
interfaces for the same thing?

-- 
Carles Pina i Estany
	http://pinux.info


