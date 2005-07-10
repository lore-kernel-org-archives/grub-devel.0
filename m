Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Drkhp-00068G-H4
	for mharc-grub-devel@gnu.org; Sun, 10 Jul 2005 18:55:25 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1DrkgM-0005vl-UG
	for grub-devel@gnu.org; Sun, 10 Jul 2005 18:53:55 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Drkg7-0005on-HA
	for grub-devel@gnu.org; Sun, 10 Jul 2005 18:53:41 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Drkg5-0005ie-Uv
	for grub-devel@gnu.org; Sun, 10 Jul 2005 18:53:38 -0400
Received: from [209.86.89.68] (helo=smtpauth08.mail.atl.earthlink.net)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1DrkOd-0006xV-Us
	for grub-devel@gnu.org; Sun, 10 Jul 2005 18:35:36 -0400
Received: from [63.246.184.80] (helo=[192.168.0.102])
	by smtpauth08.mail.atl.earthlink.net with asmtp (Exim 4.34)
	id 1DrkHO-0005Tc-9F
	for grub-devel@gnu.org; Sun, 10 Jul 2005 18:28:06 -0400
Mime-Version: 1.0 (Apple Message framework v622)
In-Reply-To: <42CF5E7B.6030808@CLLF.COM>
References: <42CE01B6.8050306@iinet.net.au>	<200507080739.45861.okuji@enbug.org>	<42CE23D4.2060202@iinet.net.au>
	<200507090449.24206.okuji@enbug.org> <42CF5E7B.6030808@CLLF.COM>
Content-Type: text/plain; charset=US-ASCII; format=flowed
Message-Id: <8bfe121001a94c78277f8818b9db8339@penguinppc.org>
Content-Transfer-Encoding: 7bit
From: Hollis Blanchard <hollis@penguinppc.org>
Date: Sun, 10 Jul 2005 17:28:06 -0500
To: The development of GRUB 2 <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.622)
X-ELNK-Trace: 77a46389d001b1f223bcf3e39c2f8b5f1aa676d7e74259b7b3291a7d08dfec79a28eb60e1348c18112ed2f92027a0930350badd9bab72f9c350badd9bab72f9c
X-Originating-IP: 63.246.184.80
Subject: Re: Update Multiboot spec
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
X-List-Received-Date: Sun, 10 Jul 2005 22:55:24 -0000

On Jul 9, 2005, at 12:19 AM, Cyril Plisko wrote:

> Yoshinori K. Okuji wrote:
>> On Friday 08 July 2005 08:57, James Buchanan wrote:
>>> I'd be glad to help if I can.  I'm working on some GRUB-2 code at the
>>> moment, studying it and trying to figure out some video card stuff.
>> I think we need to list up what information must be passed by a boot 
>> loader on every architecture and each architecture first. I made two 
>> new pages on the wiki:
>> http://www.autistici.org/grub/moin.cgi/MultibootRequirements
>> http://www.autistici.org/grub/moin.cgi/MultibootIdeas
>> Feel free to edit these pages.
>> I think some survey is required. It would be worth checking how 
>> existing systems deal with each architecture (such as Linux, NetBSD 
>> and L4KA).
>
> I am not sure how applicable it is here, but when I read about tags
> I immediately thought of IEEE1212 directory format. Anyone think
> that can be useful here ?

I haven't heard of IEEE 1212, and of course I can't read it without 
paying.

The tagged-structure approach is a very good idea here.

-Hollis



