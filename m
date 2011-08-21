Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1QvFbE-0005kY-96
	for mharc-grub-devel@gnu.org; Sun, 21 Aug 2011 17:30:32 -0400
Received: from eggs.gnu.org ([140.186.70.92]:41228)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <josh@joshtriplett.org>) id 1QvFbC-0005jo-LS
	for grub-devel@gnu.org; Sun, 21 Aug 2011 17:30:31 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <josh@joshtriplett.org>) id 1QvFbB-0003eL-1V
	for grub-devel@gnu.org; Sun, 21 Aug 2011 17:30:30 -0400
Received: from relay3-d.mail.gandi.net ([217.70.183.195]:33438)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <josh@joshtriplett.org>) id 1QvFbA-0003eF-QT
	for grub-devel@gnu.org; Sun, 21 Aug 2011 17:30:28 -0400
X-Originating-IP: 217.70.178.134
Received: from mfilter4-d.gandi.net (mfilter4-d.gandi.net [217.70.178.134])
	by relay3-d.mail.gandi.net (Postfix) with ESMTP id 81373A804B;
	Sun, 21 Aug 2011 23:30:26 +0200 (CEST)
X-Virus-Scanned: Debian amavisd-new at mfilter4-d.gandi.net
Received: from relay3-d.mail.gandi.net ([217.70.183.195])
	by mfilter4-d.gandi.net (mfilter4-d.gandi.net [10.0.15.180])
	(amavisd-new, port 10024)
	with ESMTP id osEN+Wgi5gz2; Sun, 21 Aug 2011 23:30:25 +0200 (CEST)
X-Originating-IP: 50.43.15.19
Received: from leaf (static-50-43-15-19.bvtn.or.frontiernet.net [50.43.15.19])
	(Authenticated sender: josh@joshtriplett.org)
	by relay3-d.mail.gandi.net (Postfix) with ESMTPSA id DE195A806E;
	Sun, 21 Aug 2011 23:30:23 +0200 (CEST)
Date: Sun, 21 Aug 2011 14:30:21 -0700
From: Josh Triplett <josh@joshtriplett.org>
To: grub-devel@gnu.org
Subject: Request for review of attached patches for hybrid GPT/MBR
Message-ID: <20110821213019.GA17168@leaf>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/1.5.21 (2010-09-15)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
X-Received-From: 217.70.183.195
Cc: bianca.uranus@gmail.com
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sun, 21 Aug 2011 21:30:31 -0000

Very impressive work!

Do you know if the approach you use for hybrid images could also work
(with adaptation) for the existing hybrid images bootable via USB or CD
.iso?  I'd love to create combination images which can work via all the
methods you mention and also work as a CD .iso.

You might also find http://mjg59.dreamwidth.org/4957.html useful.

Thanks,
Josh Triplett

