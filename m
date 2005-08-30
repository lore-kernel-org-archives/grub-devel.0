Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1EAFua-0003sb-Oh
	for mharc-grub-devel@gnu.org; Tue, 30 Aug 2005 19:53:05 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1EAFuV-0003qS-Pm
	for grub-devel@gnu.org; Tue, 30 Aug 2005 19:53:00 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1EAFuS-0003oi-95
	for grub-devel@gnu.org; Tue, 30 Aug 2005 19:52:57 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1EAFuR-0003Zt-SX
	for grub-devel@gnu.org; Tue, 30 Aug 2005 19:52:56 -0400
Received: from [209.86.89.69] (helo=smtpauth09.mail.atl.earthlink.net)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1EAFfr-0000p5-Jd
	for grub-devel@gnu.org; Tue, 30 Aug 2005 19:37:51 -0400
Received: from [63.246.184.80] (helo=[192.168.0.101])
	by smtpauth09.mail.atl.earthlink.net with asmtp (Exim 4.34)
	id 1EAFdM-0003l9-BT
	for grub-devel@gnu.org; Tue, 30 Aug 2005 19:35:16 -0400
Mime-Version: 1.0 (Apple Message framework v622)
In-Reply-To: <C0AF5979-96CD-4B46-B88E-5B78EB9D9839@charter.net>
References: <C0AF5979-96CD-4B46-B88E-5B78EB9D9839@charter.net>
Content-Type: text/plain; charset=US-ASCII; format=flowed
Message-Id: <7a75840e7c61058ac62e6ac08de1bddf@penguinppc.org>
Content-Transfer-Encoding: 7bit
From: Hollis Blanchard <hollis@penguinppc.org>
Date: Tue, 30 Aug 2005 18:35:03 -0500
To: The development of GRUB 2 <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.622)
X-ELNK-Trace: 77a46389d001b1f223bcf3e39c2f8b5f1aa676d7e74259b7b3291a7d08dfec7916023552c286c234297823b9b28f02c7350badd9bab72f9c350badd9bab72f9c
X-Originating-IP: 63.246.184.80
Subject: Re: Creating serial output without losing keyboard control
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
X-List-Received-Date: Tue, 30 Aug 2005 23:53:01 -0000

On Aug 25, 2005, at 3:17 PM, Cheryl Homiak wrote:

> When I used lilo, I could use the serial command in the configuration 
> to allow me to at least see when the boot occurred and to add ctrl-G 
> to a message file so I also got an auditory beep. I can do this in 
> grub with the pause command, but if I do that I can never allow the 
> computer to boot unattended say, after a power failure, because it 
> will wait for a keypress before continuing. It just occurs to me as I 
> write this that maybe there is a way to use a timeout variable to 
> avoid this problem, but I haven't checked that.

What happens if you put a ^G into one of the "titles"? Does it beep 
when the menu appears?
>
> Is there any possibility of providing an option to separate the output 
> from the input. I need to be able to receive the output via my braille 
> or speech equipment through the serial port but maintain input control 
> at the keyboard so I can respond to that output. Of course to some 
> extent I can estimate when loading of grub takes place and to some 
> extent I can just memorize my kernel choices and arrow down with no 
> feedback, but there are times when these really aren't the best 
> practices to have to follow.

After having a quick look at the code, splitting the input and output 
doesn't seem difficult.

Actually, why shouldn't we just send output to all registered 
terminals, and accept input from any of them? That doesn't look 
difficult either.

> Since it's my understanding that grub legacy is not being actively 
> developed, it made more sense to me to request this feature in grub2.

Yes, thanks for asking here.

Let me ask you though: is splitting input and output the ideal 
solution, or just something you can live with? If you could have any 
solution you can imagine, what would be the best? For example, a 
different tone playing as you select each title in the menu? I suppose 
built-in speech synthesis would be the best... and I guess that's not 
really possible without actual sound drivers?

-Hollis



