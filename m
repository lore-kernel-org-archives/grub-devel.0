Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NHjbR-0005Mf-PI
	for mharc-grub-devel@gnu.org; Mon, 07 Dec 2009 14:50:37 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NHjbQ-0005K6-Az
	for grub-devel@gnu.org; Mon, 07 Dec 2009 14:50:36 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NHjbP-0005J3-Mb
	for grub-devel@gnu.org; Mon, 07 Dec 2009 14:50:35 -0500
Received: from [199.232.76.173] (port=45746 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NHjbP-0005Il-9d
	for grub-devel@gnu.org; Mon, 07 Dec 2009 14:50:35 -0500
Received: from 74-93-104-97-washington.hfc.comcastbusiness.net
	([74.93.104.97]:35490 helo=sunset.davemloft.net)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <davem@davemloft.net>) id 1NHjbO-0004K1-Sk
	for grub-devel@gnu.org; Mon, 07 Dec 2009 14:50:35 -0500
Received: from localhost (localhost [127.0.0.1])
	by sunset.davemloft.net (Postfix) with ESMTP id DD74B24C6E2;
	Mon,  7 Dec 2009 11:50:33 -0800 (PST)
Date: Mon, 07 Dec 2009 11:50:33 -0800 (PST)
Message-Id: <20091207.115033.240951842.davem@davemloft.net>
To: rmh@aybabtu.com
From: David Miller <davem@davemloft.net>
In-Reply-To: <20091207140516.GE5895@thorin>
References: <20091206131026.GA24598@thorin>
	<20091206.172252.144134315.davem@davemloft.net>
	<20091207140516.GE5895@thorin>
X-Mailer: Mew version 6.2 on Emacs 23.1 / Mule 6.0 (HANACHIRUSATO)
Mime-Version: 1.0
Content-Type: Text/Plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Cc: grub-devel@gnu.org
Subject: Re: Broken common.rmk change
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
X-List-Received-Date: Mon, 07 Dec 2009 19:50:36 -0000

From: Robert Millan <rmh@aybabtu.com>
Date: Mon, 7 Dec 2009 15:05:16 +0100

> On Sun, Dec 06, 2009 at 05:22:52PM -0800, David Miller wrote:
>> From: Robert Millan <rmh@aybabtu.com>
>> Date: Sun, 6 Dec 2009 14:10:26 +0100
>> 
>> > grub-mkconfig generates a grub.cfg that relies on UUIDs instead
>> > of hardcoding, etc.
>> 
>> Well, for one thing I don't use initrd's for my Linux kernels,
>> therefore specifying root devices via UUIDs isn't going to work.
> 
> I was referring to use of UUIDs internally by GRUB (e.g. the search command
> instances grub-mkconfig generates).

Ok, but as noted in another thread this can make grub
very slow on ieee1275 systems as we are going to look
for the UUID on every ieee1275 device alias present and
there can be tons of those.


