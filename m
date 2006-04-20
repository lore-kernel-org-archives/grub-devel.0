Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1FWPI0-0006iX-Sa
	for mharc-grub-devel@gnu.org; Wed, 19 Apr 2006 22:53:04 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1FWPHy-0006iH-Kn
	for grub-devel@gnu.org; Wed, 19 Apr 2006 22:53:02 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1FWPHw-0006hx-JG
	for grub-devel@gnu.org; Wed, 19 Apr 2006 22:53:01 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1FWPHw-0006hu-Eu
	for grub-devel@gnu.org; Wed, 19 Apr 2006 22:53:00 -0400
Received: from [209.86.89.63] (helo=elasmtp-junco.atl.sa.earthlink.net)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1FWPJB-0004f6-3H
	for grub-devel@gnu.org; Wed, 19 Apr 2006 22:54:17 -0400
Received: from [63.246.184.80] (helo=[192.168.0.101])
	by elasmtp-junco.atl.sa.earthlink.net with asmtp (Exim 4.34)
	id 1FWPHu-0005hJ-He
	for grub-devel@gnu.org; Wed, 19 Apr 2006 22:52:58 -0400
Mime-Version: 1.0 (Apple Message framework v623)
In-Reply-To: <200604200436.04740.okuji@enbug.org>
References: <Pine.LNX.4.64.0604021349320.1262@indiana.corp.fedex.com>
	<1145464245.9435.3.camel@basalt.austin.ibm.com>
	<877j5lbk13.fsf@xs4all.nl> <200604200436.04740.okuji@enbug.org>
Content-Type: text/plain; charset=US-ASCII; format=flowed
Message-Id: <ecf57e24f2d166b365552ed40a75bdde@penguinppc.org>
Content-Transfer-Encoding: 7bit
From: Hollis Blanchard <hollis@penguinppc.org>
Date: Wed, 19 Apr 2006 21:53:15 -0500
To: The development of GRUB 2 <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.623)
X-ELNK-Trace: 77a46389d001b1f223bcf3e39c2f8b5f1aa676d7e74259b7b3291a7d08dfec790e1dd313ea10faa65304ded11112df6d350badd9bab72f9c350badd9bab72f9c
X-Originating-IP: 63.246.184.80
Subject: Re: grub cvs ... configfile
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
X-List-Received-Date: Thu, 20 Apr 2006 02:53:02 -0000

On Apr 19, 2006, at 9:36 PM, Yoshinori K. Okuji wrote:

> On Wednesday 19 April 2006 18:35, Marco Gerards wrote:
>> Hollis Blanchard <hollis@penguinppc.org> writes:
>>>> I think the menuentry were much better and more descriptive. I don't
>>>> think there is a need to have both and it only confuses people. So I
>>>> would propose to remove @-version.
>>>
>>> I agree. The "@" is a very odd syntax. Since "menuentry" works as 
>>> well,
>>> I think "@" should be removed.
>>
>> It was added because Okuji wanted something short for this.  I do not
>> care as long as there is a long command.
>
> Marco is right. This was my request. @ is just a command aliased for
> menuentry, and I like it. Since you are not obligated to use @, please 
> do not
> remove it.

Offering multiple commands that do the same thing is not a good design 
philosphy, and from the other comments on this subject I know I'm not 
alone in that belief. No offense, but I don't think one developer 
liking it is a good enough reason.

I still would like to see it removed.

-Hollis



