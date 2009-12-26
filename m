Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NOeK4-0003Ex-2X
	for mharc-grub-devel@gnu.org; Sat, 26 Dec 2009 16:37:16 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NOeK2-0003DG-8n
	for grub-devel@gnu.org; Sat, 26 Dec 2009 16:37:14 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NOeK1-0003CX-Ec
	for grub-devel@gnu.org; Sat, 26 Dec 2009 16:37:13 -0500
Received: from [199.232.76.173] (port=56291 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NOeK1-0003CC-3U
	for grub-devel@gnu.org; Sat, 26 Dec 2009 16:37:13 -0500
Received: from 74-93-104-97-washington.hfc.comcastbusiness.net
	([74.93.104.97]:52732 helo=sunset.davemloft.net)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <davem@davemloft.net>) id 1NOeK0-00067W-Ld
	for grub-devel@gnu.org; Sat, 26 Dec 2009 16:37:12 -0500
Received: from localhost (localhost [127.0.0.1])
	by sunset.davemloft.net (Postfix) with ESMTP id 2ACFB24C140;
	Sat, 26 Dec 2009 13:37:14 -0800 (PST)
Date: Sat, 26 Dec 2009 13:37:14 -0800 (PST)
Message-Id: <20091226.133714.179914453.davem@davemloft.net>
To: grub-devel@gnu.org, rmh@aybabtu.com
From: David Miller <davem@davemloft.net>
In-Reply-To: <20091226132551.GA20730@thorin>
References: <20091210081252.GI6439@riva.ucam.org>
	<20091224211827.GH12122@thorin> <20091226132551.GA20730@thorin>
X-Mailer: Mew version 6.3 on Emacs 23.1 / Mule 6.0 (HANACHIRUSATO)
Mime-Version: 1.0
Content-Type: Text/Plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Cc: 
Subject: Re: [RFC] Dynamic device.map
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
X-List-Received-Date: Sat, 26 Dec 2009 21:37:14 -0000

From: Robert Millan <rmh@aybabtu.com>
Date: Sat, 26 Dec 2009 14:25:51 +0100

> Then we rely only on UUIDs.

This is exactly what I suggested we should avoid.

On OpenFirmware we scan every device alias, %80 of them point to
non-existing devices.  The aliases are just an enumeration of
the set of devices that could be behind a controller, not what
has actually been detected by the firmware or anything like
that.

So every scan for a UUID can eat up an enormous amount of time,
poking devices that simply are not there.


