Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1D4ipE-0001bS-PQ
	for mharc-grub-devel@gnu.org; Fri, 25 Feb 2005 12:00:25 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1D4ip9-0001aN-J3
	for grub-devel@gnu.org; Fri, 25 Feb 2005 12:00:20 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1D4ip3-0001ZI-IL
	for grub-devel@gnu.org; Fri, 25 Feb 2005 12:00:16 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1D4ip1-0001TE-Qi
	for grub-devel@gnu.org; Fri, 25 Feb 2005 12:00:11 -0500
Received: from [209.86.89.65] (helo=smtpauth05.mail.atl.earthlink.net)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1D4iWS-0004Nd-7d
	for grub-devel@gnu.org; Fri, 25 Feb 2005 11:41:00 -0500
Received: from [63.246.184.80] (helo=[192.168.0.100])
	by smtpauth05.mail.atl.earthlink.net with asmtp (Exim 4.34)
	id 1D4iWR-0003IT-Tk
	for grub-devel@gnu.org; Fri, 25 Feb 2005 11:40:59 -0500
Mime-Version: 1.0 (Apple Message framework v619.2)
In-Reply-To: <Pine.LNX.4.58.0502251811380.21817@youzen.ext.b2.fi>
References: <421A4CEA.5030603@yahoo.fr>
	<4ecefea8af9852b4ed0a0b046d73e9ee@penguinppc.org>
	<421D89FF.9010508@yahoo.fr> <200502242030.04298.okuji@enbug.org>
	<04d445527a7c6174a4040ca0c217751b@penguinppc.org>
	<Pine.LNX.4.58.0502250913020.11536@youzen.ext.b2.fi>
	<421F118C.5000504@yahoo.fr>
	<5118c6fb99a015e564cf60860935ce8d@penguinppc.org>
	<Pine.LNX.4.58.0502251811380.21817@youzen.ext.b2.fi>
Content-Type: text/plain; charset=US-ASCII; format=flowed
Message-Id: <6421b8e8ce0e8e44dda292861caa5402@penguinppc.org>
Content-Transfer-Encoding: 7bit
From: Hollis Blanchard <hollis@penguinppc.org>
Date: Fri, 25 Feb 2005 10:41:00 -0600
To: The development of GRUB 2 <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.619.2)
X-ELNK-Trace: 77a46389d001b1f223bcf3e39c2f8b5f1aa676d7e74259b7b3291a7d08dfec79fcbeae70ded646955d6d30e3d092e01f350badd9bab72f9c350badd9bab72f9c
X-Originating-IP: 63.246.184.80
Subject: Re: [PATCHv2] dprintf implementation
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
X-List-Received-Date: Fri, 25 Feb 2005 17:00:22 -0000

On Feb 25, 2005, at 10:13 AM, Aki Tossavainen wrote:
> Um, well, it does a lot of unnecessary expensive strcmp's there...
>
> But if you add this, you can at least reduce them abit, since you are 
> only
> interested on the words.

Oops, yes, thanks. :)

-Hollis



