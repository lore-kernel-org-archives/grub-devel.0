Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NGIpV-0000ae-1n
	for mharc-grub-devel@gnu.org; Thu, 03 Dec 2009 16:03:13 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NGIpT-0000Yw-KJ
	for grub-devel@gnu.org; Thu, 03 Dec 2009 16:03:11 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NGIpS-0000Xj-L9
	for grub-devel@gnu.org; Thu, 03 Dec 2009 16:03:11 -0500
Received: from [199.232.76.173] (port=43213 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NGIpS-0000XY-Hx
	for grub-devel@gnu.org; Thu, 03 Dec 2009 16:03:10 -0500
Received: from 74-93-104-97-washington.hfc.comcastbusiness.net
	([74.93.104.97]:36255 helo=sunset.davemloft.net)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <davem@davemloft.net>) id 1NGIpR-00039R-Ve
	for grub-devel@gnu.org; Thu, 03 Dec 2009 16:03:10 -0500
Received: from localhost (localhost [127.0.0.1])
	by sunset.davemloft.net (Postfix) with ESMTP id 7943C24C5DC;
	Thu,  3 Dec 2009 13:03:09 -0800 (PST)
Date: Thu, 03 Dec 2009 13:03:09 -0800 (PST)
Message-Id: <20091203.130309.159359980.davem@davemloft.net>
To: phcoder@gmail.com
From: David Miller <davem@davemloft.net>
In-Reply-To: <4B181E03.4080600@gmail.com>
References: <4B17A04D.20505@gmail.com>
	<20091203.110218.244112962.davem@davemloft.net>
	<4B181E03.4080600@gmail.com>
X-Mailer: Mew version 6.2 on Emacs 23.1 / Mule 6.0 (HANACHIRUSATO)
Mime-Version: 1.0
Content-Type: Text/Plain; charset=iso-2022-jp-2
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Cc: grub-devel@gnu.org
Subject: Re: [PATCH]: Fix sparc64 build...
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
X-List-Received-Date: Thu, 03 Dec 2009 21:03:12 -0000

From: Vladimir 'φ-coder/phcoder' Serbinenko <phcoder@gmail.com>
Date: Thu, 03 Dec 2009 21:22:27 +0100

> David Miller wrote:
>>> Committed.
>>>     
>>
>> Thanks.
>>
>>   
> You can commit to bzr yourself actually. And unless Robert objects I
> guess your permission to tangle with sparc parts as you see fit is still
> valid

Thanks, but I don't feel comfortable enough with bzr yet.

I had to struggle just to get things checked out, as the bzr
package in Debian stable is too old to use to access to repo.

(For the record I disagree with the source control system choosen,
 and the fact that a common current Linux distribution doesn't even
 provide a version of the tool necessary to access the repo really
 convinces me further of that.)


