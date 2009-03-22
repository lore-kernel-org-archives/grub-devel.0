Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LlCwn-0002k5-1n
	for mharc-grub-devel@gnu.org; Sat, 21 Mar 2009 21:57:57 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LlCwk-0002k0-OY
	for grub-devel@gnu.org; Sat, 21 Mar 2009 21:57:54 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LlCwj-0002jo-A0
	for grub-devel@gnu.org; Sat, 21 Mar 2009 21:57:53 -0400
Received: from [199.232.76.173] (port=38648 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LlCwj-0002jl-0e
	for grub-devel@gnu.org; Sat, 21 Mar 2009 21:57:53 -0400
Received: from [74.93.104.97] (port=60667 helo=sunset.davemloft.net)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <davem@davemloft.net>) id 1LlCwi-0006Mi-EC
	for grub-devel@gnu.org; Sat, 21 Mar 2009 21:57:52 -0400
Received: from localhost (localhost [127.0.0.1])
	by sunset.davemloft.net (Postfix) with ESMTP id AD504C8D940;
	Sat, 21 Mar 2009 18:57:40 -0700 (PDT)
Date: Sat, 21 Mar 2009 18:57:40 -0700 (PDT)
Message-Id: <20090321.185740.172886061.davem@davemloft.net>
To: grub-devel@gnu.org, phcoder@gmail.com
From: David Miller <davem@davemloft.net>
In-Reply-To: <49C58ACE.6020309@gmail.com>
References: <20090318.140153.206376672.davem@davemloft.net>
	<49C58950.90104@gmail.com> <49C58ACE.6020309@gmail.com>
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
X-List-Received-Date: Sun, 22 Mar 2009 01:57:55 -0000

From: phcoder <phcoder@gmail.com>
Date: Sun, 22 Mar 2009 01:48:14 +0100

> phcoder wrote:
> > Device name in boot block will anyway be written in it's complete raw OFW form, no matter how the rest of the grub2 accessing the disks. Using UUIDs in this place would be nice. On IRC you said that we have 120 bytes for the name. UUID is 16 or 32 bytes depending on FS. Is it possible to fit something like <read first sector> of every disk, <compare data at given offset>?
> Could we use label checksum for finding right disk?

And if I reconfigure or add a partition I have to rerun grub-install ?

I don't think that's a friendly usage model.


