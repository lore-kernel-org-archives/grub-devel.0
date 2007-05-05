Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1HkNX7-0003Wa-Ku
	for mharc-grub-devel@gnu.org; Sat, 05 May 2007 12:54:57 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1HkNX5-0003SF-Oq
	for grub-devel@gnu.org; Sat, 05 May 2007 12:54:55 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1HkNX5-0003RY-AN
	for grub-devel@gnu.org; Sat, 05 May 2007 12:54:55 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1HkNX5-0003RK-6W
	for grub-devel@gnu.org; Sat, 05 May 2007 12:54:55 -0400
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1HkNQJ-000853-73
	for grub-devel@gnu.org; Sat, 05 May 2007 12:47:55 -0400
Received: from [192.168.10.6] (helo=aragorn)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1HkNQH-0005AD-VA
	for grub-devel@gnu.org; Sat, 05 May 2007 18:47:54 +0200
Received: from rmh by aragorn with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1HkNRO-0003cc-Ny
	for grub-devel@gnu.org; Sat, 05 May 2007 18:49:02 +0200
Date: Sat, 5 May 2007 18:49:02 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20070505164902.GA13762@aragorn>
References: <20070505163013.GA13246@aragorn> <87bqgzns7g.fsf@xs4all.nl>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <87bqgzns7g.fsf@xs4all.nl>
Organization: free as in freedom
X-Message-Flag: Microsoft discourages use of Outlook.
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: Genre and OS details not recognized.
Subject: Re: pretty colors in gfxterm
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
X-List-Received-Date: Sat, 05 May 2007 16:54:55 -0000

On Sat, May 05, 2007 at 06:36:03PM +0200, Marco Gerards wrote:
> Robert Millan <rmh@aybabtu.com> writes:
> 
> Hi Robert,
> 
> > Is it possible to archieve a similar effect to what "color cyan/blue white/blue"
> > does in grub legacy, but with grub2 gfxterm?
> 
> You could implement a color command, which does the same as the color
> command in GRUB Legacy.  All terminals have support for the color
> command.  Although I am not really sure if it is completely compatible
> with what you are used to.

Can you give some pointer to that?

> Although, it would be better to implement what Okuji proposed a while
> ago.  Are you willing to work on this?  It might be fun to do so :-).

Willing yes, capable not.  Lacking time and skill.  Skill can still improve,
but time.... :-/

> If having a color command means that GRUB 2 will be used more, I am
> willing to add such command.  Okuji, do you object?

Yes, I think so.  But as said on IRC, I don't think the interface has to be
a color command.  As long as we can display something that is not uglier
than "color cyan/blue white/blue" (and we don't have to wait ages untill the
new fancy menu is ready), that's ok.

> But I am only
> willing to add this if the Debian people ensure me that they will
> switch to whatever fancy graphics system we implement in the future,
> when it is ready ;-).

I'm all for that, at least in desktops.

-- 
Robert Millan

My spam trap is honeypot@aybabtu.com.  Note: this address is only intended
for spam harvesters.  Writing to it will get you added to my black list.


