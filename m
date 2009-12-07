Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NHmqz-0001tj-Mk
	for mharc-grub-devel@gnu.org; Mon, 07 Dec 2009 18:18:53 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NHmqw-0001q7-CG
	for grub-devel@gnu.org; Mon, 07 Dec 2009 18:18:50 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NHmqu-0001nz-Pi
	for grub-devel@gnu.org; Mon, 07 Dec 2009 18:18:49 -0500
Received: from [199.232.76.173] (port=54898 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NHmqu-0001nX-IV
	for grub-devel@gnu.org; Mon, 07 Dec 2009 18:18:48 -0500
Received: from 74-93-104-97-washington.hfc.comcastbusiness.net
	([74.93.104.97]:60626 helo=sunset.davemloft.net)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <davem@davemloft.net>) id 1NHmqt-0002Cq-EY
	for grub-devel@gnu.org; Mon, 07 Dec 2009 18:18:47 -0500
Received: from localhost (localhost [127.0.0.1])
	by sunset.davemloft.net (Postfix) with ESMTP id DC2F824C6E2;
	Mon,  7 Dec 2009 15:18:45 -0800 (PST)
Date: Mon, 07 Dec 2009 15:18:45 -0800 (PST)
Message-Id: <20091207.151845.216943663.davem@davemloft.net>
To: grub-devel@gnu.org, fzielcke@z-51.de
From: David Miller <davem@davemloft.net>
In-Reply-To: <1260223606.2983.2.camel@fz.local>
References: <1260182362.2908.5.camel@fz.local>
	<20091207.032434.220077475.davem@davemloft.net>
	<1260223606.2983.2.camel@fz.local>
X-Mailer: Mew version 6.2 on Emacs 23.1 / Mule 6.0 (HANACHIRUSATO)
Mime-Version: 1.0
Content-Type: Text/Plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Cc: 
Subject: Re: mkrelpath doesn't do what it should...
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
X-List-Received-Date: Mon, 07 Dec 2009 23:18:50 -0000

From: Felix Zielcke <fzielcke@z-51.de>
Date: Mon, 07 Dec 2009 23:06:46 +0100

> Am Montag, den 07.12.2009, 03:24 -0800 schrieb David Miller:
>> In fact I don't see why these scripts don't do that, and relatively
>> resolve the /boot directory whatever seperately. 
> 
> Because it's faster to just call once for the directory
> make_system_path_relative_to_its_root() instead of once for every kernel
> you have.
> Colin even added caching for prepare_grub_to_access_device() because it
> can be slow if you have many many kernels.

Ok, makes sense, thanks for explaining.


