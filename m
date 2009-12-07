Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NHbXF-0006SZ-5k
	for mharc-grub-devel@gnu.org; Mon, 07 Dec 2009 06:13:45 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NHbXC-0006PT-Qv
	for grub-devel@gnu.org; Mon, 07 Dec 2009 06:13:42 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NHbXB-0006ON-Ui
	for grub-devel@gnu.org; Mon, 07 Dec 2009 06:13:42 -0500
Received: from [199.232.76.173] (port=59554 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NHbXB-0006O0-Kq
	for grub-devel@gnu.org; Mon, 07 Dec 2009 06:13:41 -0500
Received: from 74-93-104-97-washington.hfc.comcastbusiness.net
	([74.93.104.97]:35363 helo=sunset.davemloft.net)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <davem@davemloft.net>) id 1NHbXB-0000bl-6l
	for grub-devel@gnu.org; Mon, 07 Dec 2009 06:13:41 -0500
Received: from localhost (localhost [127.0.0.1])
	by sunset.davemloft.net (Postfix) with ESMTP id AC6DB24C6E2;
	Mon,  7 Dec 2009 03:13:38 -0800 (PST)
Date: Mon, 07 Dec 2009 03:13:38 -0800 (PST)
Message-Id: <20091207.031338.91411405.davem@davemloft.net>
To: grub-devel@gnu.org, cjwatson@ubuntu.com
From: David Miller <davem@davemloft.net>
In-Reply-To: <20091207102016.GW6439@riva.ucam.org>
References: <20091206131026.GA24598@thorin>
	<20091206.172252.144134315.davem@davemloft.net>
	<20091207102016.GW6439@riva.ucam.org>
X-Mailer: Mew version 6.2 on Emacs 23.1 / Mule 6.0 (HANACHIRUSATO)
Mime-Version: 1.0
Content-Type: Text/Plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Cc: 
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
X-List-Received-Date: Mon, 07 Dec 2009 11:13:43 -0000

From: Colin Watson <cjwatson@ubuntu.com>
Date: Mon, 7 Dec 2009 10:20:16 +0000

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
> Then don't use that feature of grub-mkconfig (i.e. set
> GRUB_DISABLE_LINUX_UUID=false in /etc/default/grub). That's independent
> of device.map handling, though.

grub-mkconfig actually seems to do this automatically for me.


