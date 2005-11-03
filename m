Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1EXXZC-0003UI-1B
	for mharc-grub-devel@gnu.org; Thu, 03 Nov 2005 00:23:14 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1EXXZA-0003U8-IJ
	for grub-devel@gnu.org; Thu, 03 Nov 2005 00:23:12 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1EXXZ9-0003Tq-PX
	for grub-devel@gnu.org; Thu, 03 Nov 2005 00:23:12 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1EXXZ9-0003Tm-LM
	for grub-devel@gnu.org; Thu, 03 Nov 2005 00:23:11 -0500
Received: from [209.86.89.68] (helo=smtpauth08.mail.atl.earthlink.net)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1EXXZ9-0003Uv-P7
	for grub-devel@gnu.org; Thu, 03 Nov 2005 00:23:11 -0500
Received: from [63.246.184.80] (helo=[192.168.0.101])
	by smtpauth08.mail.atl.earthlink.net with asmtp (Exim 4.34)
	id 1EXXZ9-0004bP-2E
	for grub-devel@gnu.org; Thu, 03 Nov 2005 00:23:11 -0500
Mime-Version: 1.0 (Apple Message framework v623)
In-Reply-To: <87u0evge7r.fsf@student.han.nl>
References: <a6265da20511020701g2aead913h3ac719ddf03dcf32@mail.gmail.com>
	<87acgnhwpn.fsf@student.han.nl>
	<a6265da20511020851o996121bm118db2625840cb05@mail.gmail.com>
	<87u0evge7r.fsf@student.han.nl>
Content-Type: text/plain; charset=US-ASCII; format=flowed
Message-Id: <eef21ec870c3f0a0a7a72c12df86220b@penguinppc.org>
Content-Transfer-Encoding: 7bit
From: Hollis Blanchard <hollis@penguinppc.org>
Date: Wed, 2 Nov 2005 23:23:08 -0600
To: The development of GRUB 2 <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.623)
X-ELNK-Trace: 77a46389d001b1f223bcf3e39c2f8b5f1aa676d7e74259b7b3291a7d08dfec792bc4b9fc900fc2df5b411384f6bee1fd350badd9bab72f9c350badd9bab72f9c
X-Originating-IP: 63.246.184.80
Subject: Re: Fix for strange characters in GRUB 1.91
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
X-List-Received-Date: Thu, 03 Nov 2005 05:23:12 -0000

On Nov 2, 2005, at 11:19 AM, Marco Gerards wrote:
>
> On the pegasos the firmware does not support a framebuffer.  But I
> think if we add an ATI driver, most pegasos users will have a
> framebuffer.  If there is a framebuffer the menu borders will always
> look nice.

Pegasos firmware doesn't provide a framebuffer? That is very ungood.

Writing and maintaining our own ATI driver does not sound like fun. We 
would also need a PCI driver (how will you access config space?) and 
infrastructure that is otherwise unneeded, such as memory barriers. And 
*then* we get to talk about initializing and running the video driver 
itself, which as far as I've seen is not a simple task with modern 
graphics hardware...

-Hollis



