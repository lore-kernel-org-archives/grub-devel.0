Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Liipr-0004zM-Cz
	for mharc-grub-devel@gnu.org; Sun, 15 Mar 2009 01:24:31 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Liipo-0004x7-2Y
	for grub-devel@gnu.org; Sun, 15 Mar 2009 01:24:28 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Liipn-0004wP-1s
	for grub-devel@gnu.org; Sun, 15 Mar 2009 01:24:27 -0400
Received: from [199.232.76.173] (port=51220 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Liipm-0004w9-Pz
	for grub-devel@gnu.org; Sun, 15 Mar 2009 01:24:26 -0400
Received: from [74.93.104.97] (port=49565 helo=sunset.davemloft.net)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <davem@davemloft.net>) id 1Liipl-00071o-RW
	for grub-devel@gnu.org; Sun, 15 Mar 2009 01:24:26 -0400
Received: from localhost (localhost [127.0.0.1])
	by sunset.davemloft.net (Postfix) with ESMTP id 03638C8D974;
	Sat, 14 Mar 2009 22:24:12 -0700 (PDT)
Date: Sat, 14 Mar 2009 22:24:12 -0700 (PDT)
Message-Id: <20090314.222412.105441563.davem@davemloft.net>
To: grub-devel@gnu.org, phcoder@gmail.com
From: David Miller <davem@davemloft.net>
In-Reply-To: <49BC414F.1040601@gmail.com>
References: <20090314.151417.194555320.davem@davemloft.net>
	<49BC414F.1040601@gmail.com>
X-Mailer: Mew version 6.1 on Emacs 22.1 / Mule 5.0 (SAKAKI)
Mime-Version: 1.0
Content-Type: Text/Plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Cc: 
Subject: Re: GRUB device names wrt. ieee1275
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
X-List-Received-Date: Sun, 15 Mar 2009 05:24:28 -0000

From: phcoder <phcoder@gmail.com>
Date: Sun, 15 Mar 2009 00:44:15 +0100

> For me it looks like it's disk driver-specific (ofdisk) and not
> platform-specific. Perhaps quoting or escaping could offer a better
> solution?

Specifying partitions using "/path/to/device:partition" syntax is an
attribute of openfirmware.


