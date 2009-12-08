Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NHtrM-0000kJ-8i
	for mharc-grub-devel@gnu.org; Tue, 08 Dec 2009 01:47:44 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NHtrK-0000jG-86
	for grub-devel@gnu.org; Tue, 08 Dec 2009 01:47:42 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NHtrI-0000iV-UQ
	for grub-devel@gnu.org; Tue, 08 Dec 2009 01:47:41 -0500
Received: from [199.232.76.173] (port=59313 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NHtrI-0000iI-PK
	for grub-devel@gnu.org; Tue, 08 Dec 2009 01:47:40 -0500
Received: from 74-93-104-97-washington.hfc.comcastbusiness.net
	([74.93.104.97]:53598 helo=sunset.davemloft.net)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <davem@davemloft.net>) id 1NHtrI-0006i7-LC
	for grub-devel@gnu.org; Tue, 08 Dec 2009 01:47:40 -0500
Received: from localhost (localhost [127.0.0.1])
	by sunset.davemloft.net (Postfix) with ESMTP id E98D824C6E2;
	Mon,  7 Dec 2009 22:47:38 -0800 (PST)
Date: Mon, 07 Dec 2009 22:47:38 -0800 (PST)
Message-Id: <20091207.224738.144386969.davem@davemloft.net>
To: rmh@aybabtu.com
From: David Miller <davem@davemloft.net>
In-Reply-To: <20091207140411.GD5895@thorin>
References: <20091206131026.GA24598@thorin>
	<20091206.162150.193719844.davem@davemloft.net>
	<20091207140411.GD5895@thorin>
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
X-List-Received-Date: Tue, 08 Dec 2009 06:47:42 -0000

From: Robert Millan <rmh@aybabtu.com>
Date: Mon, 7 Dec 2009 15:04:11 +0100

> On Sun, Dec 06, 2009 at 04:21:50PM -0800, David Miller wrote:
>> From: Robert Millan <rmh@aybabtu.com>
>> Date: Sun, 6 Dec 2009 14:10:26 +0100
>> 
>> > We're actually in the process of getting rid of device.map;
>> 
>> Meanwhile, please fix the regression you added to the tree. :-)
> 
> I think this should do it.  Please can you test?

This patch works fine for me, thanks!


