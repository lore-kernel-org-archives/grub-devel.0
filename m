Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LtStV-0004Fw-I5
	for mharc-grub-devel@gnu.org; Mon, 13 Apr 2009 16:36:41 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LtStT-0004Dw-Kl
	for grub-devel@gnu.org; Mon, 13 Apr 2009 16:36:39 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LtStT-0004DI-0A
	for grub-devel@gnu.org; Mon, 13 Apr 2009 16:36:39 -0400
Received: from [199.232.76.173] (port=54270 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LtStS-0004DA-S8
	for grub-devel@gnu.org; Mon, 13 Apr 2009 16:36:38 -0400
Received: from [74.93.104.97] (port=46060 helo=sunset.davemloft.net)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <davem@davemloft.net>)
	id 1LtStR-0005h4-1B; Mon, 13 Apr 2009 16:36:37 -0400
Received: from localhost (localhost [127.0.0.1])
	by sunset.davemloft.net (Postfix) with ESMTP id 27DA335C12A;
	Mon, 13 Apr 2009 13:36:28 -0700 (PDT)
Date: Mon, 13 Apr 2009 13:36:27 -0700 (PDT)
Message-Id: <20090413.133627.128989426.davem@davemloft.net>
To: grub-devel@gnu.org, proski@gnu.org
From: David Miller <davem@davemloft.net>
In-Reply-To: <1239627096.1593.0.camel@mj>
References: <20090412.235354.211857775.davem@davemloft.net>
	<1239627096.1593.0.camel@mj>
X-Mailer: Mew version 6.2.51 on Emacs 22.1 / Mule 5.0 (SAKAKI)
Mime-Version: 1.0
Content-Type: Text/Plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Cc: 
Subject: Re: [PATCH]: grub: Add Sun partition support to grub-probe and
 grub-fstest.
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
X-List-Received-Date: Mon, 13 Apr 2009 20:36:40 -0000

From: Pavel Roskin <proski@gnu.org>
Date: Mon, 13 Apr 2009 08:51:36 -0400

> On Sun, 2009-04-12 at 23:53 -0700, David Miller wrote:
>> Should be self-explanatory, these tools will be used on sparc64 just
>> like they are on i386-pc
> 
> Fine with me.

Thanks for reviewing, committed.


