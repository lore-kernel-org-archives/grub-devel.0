Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LekF2-0006PW-Ea
	for mharc-grub-devel@gnu.org; Wed, 04 Mar 2009 01:06:04 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LekEz-0006OA-U6
	for grub-devel@gnu.org; Wed, 04 Mar 2009 01:06:02 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LekEy-0006N0-0M
	for grub-devel@gnu.org; Wed, 04 Mar 2009 01:06:01 -0500
Received: from [199.232.76.173] (port=45916 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LekEx-0006Mb-Gg
	for grub-devel@gnu.org; Wed, 04 Mar 2009 01:05:59 -0500
Received: from [74.93.104.97] (port=58742 helo=sunset.davemloft.net)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <davem@davemloft.net>) id 1LekEw-0007Zh-SW
	for grub-devel@gnu.org; Wed, 04 Mar 2009 01:05:59 -0500
Received: from localhost (localhost [127.0.0.1])
	by sunset.davemloft.net (Postfix) with ESMTP id B3EC335C04E;
	Tue,  3 Mar 2009 22:05:43 -0800 (PST)
Date: Tue, 03 Mar 2009 22:05:43 -0800 (PST)
Message-Id: <20090303.220543.177797396.davem@davemloft.net>
To: grub-devel@gnu.org, bean123ch@gmail.com
From: David Miller <davem@davemloft.net>
In-Reply-To: <ca0f59980903032158ie80d040uf8922dadca05cbef@mail.gmail.com>
References: <20090303.181524.199126354.davem@davemloft.net>
	<ca0f59980903032158ie80d040uf8922dadca05cbef@mail.gmail.com>
X-Mailer: Mew version 6.1 on Emacs 22.1 / Mule 5.0 (SAKAKI)
Mime-Version: 1.0
Content-Type: Text/Plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Cc: 
Subject: Re: [PATCH 4/7]: Don't try to use -mcmodel=large on sparc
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
X-List-Received-Date: Wed, 04 Mar 2009 06:06:02 -0000

From: Bean <bean123ch@gmail.com>
Date: Wed, 4 Mar 2009 13:58:50 +0800

> On Wed, Mar 4, 2009 at 10:15 AM, David Miller <davem@davemloft.net> wrote:
> >
> > We don't have that code model, and such a code model is unnecessary
> > on sparc64.
> 
> Hi,
> 
> Oh, thanks for pointing out. In fact, mcmodel=large is only needed in
> x86_64-efi. I move the test to its own section, it would not interfere
> with sparc64 now.

Thanks.


