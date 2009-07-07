Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MO0yB-0005l0-Oy
	for mharc-grub-devel@gnu.org; Mon, 06 Jul 2009 23:03:47 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MO0y9-0005ji-W2
	for grub-devel@gnu.org; Mon, 06 Jul 2009 23:03:46 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MO0y4-0005e4-Ej
	for grub-devel@gnu.org; Mon, 06 Jul 2009 23:03:44 -0400
Received: from [199.232.76.173] (port=38608 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MO0y4-0005dp-8n
	for grub-devel@gnu.org; Mon, 06 Jul 2009 23:03:40 -0400
Received: from main.gmane.org ([80.91.229.2]:60687 helo=ciao.gmane.org)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <gcbgd-grub-devel@m.gmane.org>)
	id 1MO0y3-0003Uy-Nm
	for grub-devel@gnu.org; Mon, 06 Jul 2009 23:03:39 -0400
Received: from list by ciao.gmane.org with local (Exim 4.43)
	id 1MO0y1-0002Q8-2U
	for grub-devel@gnu.org; Tue, 07 Jul 2009 03:03:37 +0000
Received: from ppp121-45-187-234.lns11.adl2.internode.on.net ([121.45.187.234])
	by main.gmane.org with esmtp (Gmexim 0.1 (Debian))
	id 1AlnuQ-0007hv-00
	for <grub-devel@gnu.org>; Tue, 07 Jul 2009 03:03:37 +0000
Received: from arthur.marsh by ppp121-45-187-234.lns11.adl2.internode.on.net
	with local (Gmexim 0.1 (Debian)) id 1AlnuQ-0007hv-00
	for <grub-devel@gnu.org>; Tue, 07 Jul 2009 03:03:37 +0000
X-Injected-Via-Gmane: http://gmane.org/
To: grub-devel@gnu.org
From: Arthur Marsh <arthur.marsh@internode.on.net>
Date: Tue, 07 Jul 2009 12:30:07 +0930
Message-ID: <naqai6-mud.ln1@ppp121-45-136-118.lns11.adl6.internode.on.net>
References: <20090706211303.23809.9322.stgit@mj.roinet.com>	<4hjai6-uo6.ln1@ppp121-45-136-118.lns11.adl6.internode.on.net>	<f1mai6-i35.ln1@ppp121-45-136-118.lns11.adl6.internode.on.net>
	<1246932816.2549.27.camel@mj>
Mime-Version: 1.0
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Complaints-To: usenet@ger.gmane.org
X-Gmane-NNTP-Posting-Host: ppp121-45-187-234.lns11.adl2.internode.on.net
User-Agent: Mozilla-Thunderbird 2.0.0.22 (X11/20090701)
In-Reply-To: <1246932816.2549.27.camel@mj>
Sender: news <news@ger.gmane.org>
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6,
	seldom 2.4 (older, 4)
Subject: Re: [PATCH] Refactor commands/search.c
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
X-List-Received-Date: Tue, 07 Jul 2009 03:03:46 -0000

Pavel Roskin wrote, on 07/07/09 11:43:
> On Tue, 2009-07-07 at 11:16 +0930, Arthur Marsh wrote:
> 
>> at the grub command prompt when I do ls I get:
>>
>> (hd0) (hd0,1) (hd1) (hd2) (fd0)
>> error: no such device
>>
>> It would be good to know *what* is leading to the "error: no such device".
> 
> Me too.  There are two occurrences of "no such device" in the sources.
> One is in the search command since you are using my patch.  The other is
> in disk/efi/efidisk.c.  But it's not even compiled on the i386-pc
> platform.
> 
> Could you please double check that it's the message that comes from the
> "ls" command?
> 

ok, checking my notes... "error: no such device" does not seem to come 
from the "ls" command. Sorry for any confusion.

when I did the "ls" command from real grub, I received:

error: no such disk

Arthur.



