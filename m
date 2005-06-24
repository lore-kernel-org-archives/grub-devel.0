Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Dldde-0000gB-3c
	for mharc-grub-devel@gnu.org; Thu, 23 Jun 2005 22:09:50 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1DlddZ-0000en-P4
	for grub-devel@gnu.org; Thu, 23 Jun 2005 22:09:46 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1DlddX-0000dZ-Bw
	for grub-devel@gnu.org; Thu, 23 Jun 2005 22:09:44 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1DldXr-0007Dr-O1
	for grub-devel@gnu.org; Thu, 23 Jun 2005 22:03:51 -0400
Received: from [209.86.89.64] (helo=smtpauth04.mail.atl.earthlink.net)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1DldKi-0002z1-2J
	for grub-devel@gnu.org; Thu, 23 Jun 2005 21:50:16 -0400
Received: from [63.246.184.80] (helo=[192.168.0.101])
	by smtpauth04.mail.atl.earthlink.net with asmtp (Exim 4.34)
	id 1DldHH-0005Bb-NG
	for grub-devel@gnu.org; Thu, 23 Jun 2005 21:46:43 -0400
Mime-Version: 1.0 (Apple Message framework v622)
In-Reply-To: <874qbrg1bl.fsf@student.han.nl>
References: <2d5a560e06481e7a00c3495609cc49c9@penguinppc.org>
	<1119355494.3293.23.camel@enki.eridu>
	<874qbrg1bl.fsf@student.han.nl>
Content-Type: text/plain; charset=US-ASCII; format=flowed
Message-Id: <92ba99fdb9609a75ebcff6b6ed96d50b@penguinppc.org>
Content-Transfer-Encoding: 7bit
From: Hollis Blanchard <hollis@penguinppc.org>
Date: Thu, 23 Jun 2005 20:46:45 -0500
To: The development of GRUB 2 <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.622)
X-ELNK-Trace: 77a46389d001b1f223bcf3e39c2f8b5f1aa676d7e74259b7b3291a7d08dfec791c144f2e1844bdbb85495a3574039b54350badd9bab72f9c350badd9bab72f9c
X-Originating-IP: 63.246.184.80
Subject: Re: Apple partition map bug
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
X-List-Received-Date: Fri, 24 Jun 2005 02:09:46 -0000

On Jun 21, 2005, at 10:46 AM, Marco Gerards wrote:
>
> You can always use the raw disk, in which case it will be detected as
> iso9660.  So in this case:
>
> foo (cd)/
> instead of:
> foo (cd,0)/

I assume you're implying tab-completion here. I just want a command to 
list all partitions on the CD. It seems there is no such command? 
Tab-completion feels awkward for this...

-Hollis



