Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Lf2Rw-0004ku-J5
	for mharc-grub-devel@gnu.org; Wed, 04 Mar 2009 20:32:36 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Lf2Ru-0004k4-Md
	for grub-devel@gnu.org; Wed, 04 Mar 2009 20:32:34 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Lf2Rt-0004jI-Uu
	for grub-devel@gnu.org; Wed, 04 Mar 2009 20:32:34 -0500
Received: from [199.232.76.173] (port=33240 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Lf2Rt-0004j6-FO
	for grub-devel@gnu.org; Wed, 04 Mar 2009 20:32:33 -0500
Received: from [74.93.104.97] (port=34729 helo=sunset.davemloft.net)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <davem@davemloft.net>) id 1Lf2Rs-0006kv-UM
	for grub-devel@gnu.org; Wed, 04 Mar 2009 20:32:33 -0500
Received: from localhost (localhost [127.0.0.1])
	by sunset.davemloft.net (Postfix) with ESMTP id A627CC8D940
	for <grub-devel@gnu.org>; Wed,  4 Mar 2009 17:32:09 -0800 (PST)
Date: Wed, 04 Mar 2009 17:32:09 -0800 (PST)
Message-Id: <20090304.173209.205614276.davem@davemloft.net>
To: grub-devel@gnu.org
From: David Miller <davem@davemloft.net>
X-Mailer: Mew version 6.1 on Emacs 22.1 / Mule 5.0 (SAKAKI)
Mime-Version: 1.0
Content-Type: Text/Plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: [PATCH 0/10]: Respin of sparc patches.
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
X-List-Received-Date: Thu, 05 Mar 2009 01:32:35 -0000


This is a respin of the sparc64 grub patches I posted
with changes based upon feedback (whitespace, use common
code, type police, don't include generated files, etc.)

It's also made against current top of trunk (there were
some sparc64-ieee1275.rmk changes in the past 24 hours
so this was necessary).


