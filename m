Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Ef3OE-0006uM-Sq
	for mharc-grub-devel@gnu.org; Wed, 23 Nov 2005 17:46:59 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Ef3OD-0006tL-Pe
	for grub-devel@gnu.org; Wed, 23 Nov 2005 17:46:57 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Ef3OC-0006rg-6g
	for grub-devel@gnu.org; Wed, 23 Nov 2005 17:46:57 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Ef3OC-0006rT-2a
	for grub-devel@gnu.org; Wed, 23 Nov 2005 17:46:56 -0500
Received: from [209.86.89.66] (helo=smtpauth06.mail.atl.earthlink.net)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1Ef3OC-0007kD-27
	for grub-devel@gnu.org; Wed, 23 Nov 2005 17:46:56 -0500
Received: from [63.246.184.80] (helo=[192.168.0.101])
	by smtpauth06.mail.atl.earthlink.net with asmtp (Exim 4.34)
	id 1Ef3OA-0001p4-Ts
	for grub-devel@gnu.org; Wed, 23 Nov 2005 17:46:55 -0500
Mime-Version: 1.0 (Apple Message framework v623)
In-Reply-To: <87acfv1r2l.fsf@student.han.nl>
References: <4bf7a326c787c00b52f64b301ebfacdd@penguinppc.org>
	<87acfv1r2l.fsf@student.han.nl>
Content-Type: text/plain; charset=US-ASCII; format=flowed
Message-Id: <9eb572492c718bfc89029063bbd082b5@penguinppc.org>
Content-Transfer-Encoding: 7bit
From: Hollis Blanchard <hollis@penguinppc.org>
Date: Wed, 23 Nov 2005 16:46:53 -0600
To: The development of GRUB 2 <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.623)
X-ELNK-Trace: 77a46389d001b1f223bcf3e39c2f8b5f1aa676d7e74259b7b3291a7d08dfec79583073c235c89e859b735ab8d1e42b55350badd9bab72f9c350badd9bab72f9c
X-Originating-IP: 63.246.184.80
Subject: Re: module references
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
X-List-Received-Date: Wed, 23 Nov 2005 22:46:58 -0000

On Nov 23, 2005, at 6:33 AM, Marco Gerards wrote:
>
>> Are modules ever automatically unloaded? When? If so, we need a lot
>> more reference counting. If not, we've got some unnecessary complexity
>> we should remove.
>
> It's done so you can not remove a module that is in use by GRUB or
> another module.  For example when you open a file for a long time.

Please describe for me how I can trigger this bug. In other words, what 
commands can I run to unload a filesystem module while a file is open?

-Hollis



