Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1FUlE5-0005LT-K5
	for mharc-grub-devel@gnu.org; Sat, 15 Apr 2006 09:54:13 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1FUlE3-0005Kh-Bn
	for grub-devel@gnu.org; Sat, 15 Apr 2006 09:54:11 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1FUlE1-0005K1-ET
	for grub-devel@gnu.org; Sat, 15 Apr 2006 09:54:10 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1FUlE1-0005Js-8w
	for grub-devel@gnu.org; Sat, 15 Apr 2006 09:54:09 -0400
Received: from [209.86.89.65] (helo=elasmtp-kukur.atl.sa.earthlink.net)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1FUlEE-0005S0-7m
	for grub-devel@gnu.org; Sat, 15 Apr 2006 09:54:22 -0400
Received: from [63.246.184.80] (helo=[192.168.0.101])
	by elasmtp-kukur.atl.sa.earthlink.net with asmtp (Exim 4.34)
	id 1FUlE0-0001xY-Dx
	for grub-devel@gnu.org; Sat, 15 Apr 2006 09:54:08 -0400
Mime-Version: 1.0 (Apple Message framework v623)
In-Reply-To: <87ejzzceht.fsf@xs4all.nl>
References: <3ee0a8f18ea58d3a5094266f8e7f8e42@penguinppc.org>
	<1fa98bd274eb1d8fffb77fe4de3f1363@penguinppc.org>
	<87ejzzceht.fsf@xs4all.nl>
Content-Type: text/plain; charset=US-ASCII; delsp=yes; format=flowed
Message-Id: <57f712e870e8b39976683ebb36ced63e@penguinppc.org>
Content-Transfer-Encoding: 7bit
From: Hollis Blanchard <hollis@penguinppc.org>
Date: Sat, 15 Apr 2006 08:54:22 -0500
To: The development of GRUB 2 <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.623)
X-ELNK-Trace: 77a46389d001b1f223bcf3e39c2f8b5f1aa676d7e74259b7b3291a7d08dfec792c2424e20a587a7bb756965d953f78c2350badd9bab72f9c350badd9bab72f9c
X-Originating-IP: 63.246.184.80
Subject: Re: [ppc patch] link with -m32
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
X-List-Received-Date: Sat, 15 Apr 2006 13:54:11 -0000

On Apr 15, 2006, at 5:36 AM, Marco Gerards wrote:

> I think LDFLAGS are really processed by cc, no?  So we do not use ld,
> but cc if I am not mistaken.

If I misunderstood your mail, and you mean LDFLAGS in general is  
supposed to be processed by $(CC), then I disagree: see for example  
http://www.gnu.org/software/make/manual/html_node/Implicit- 
Variables.html#Implicit-Variables .

-Hollis



