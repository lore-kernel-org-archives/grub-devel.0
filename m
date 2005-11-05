Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1EYW4W-0002mo-Hy
	for mharc-grub-devel@gnu.org; Sat, 05 Nov 2005 16:59:36 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1EYW4U-0002mb-VU
	for grub-devel@gnu.org; Sat, 05 Nov 2005 16:59:35 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1EYW4T-0002mO-Fh
	for grub-devel@gnu.org; Sat, 05 Nov 2005 16:59:34 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1EYW4T-0002mL-D7
	for grub-devel@gnu.org; Sat, 05 Nov 2005 16:59:33 -0500
Received: from [209.86.89.67] (helo=smtpauth07.mail.atl.earthlink.net)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1EYW4T-0006I3-N7
	for grub-devel@gnu.org; Sat, 05 Nov 2005 16:59:33 -0500
Received: from [63.246.184.80] (helo=[192.168.0.101])
	by smtpauth07.mail.atl.earthlink.net with asmtp (Exim 4.34)
	id 1EYW4S-0005lS-O7
	for grub-devel@gnu.org; Sat, 05 Nov 2005 16:59:32 -0500
Mime-Version: 1.0 (Apple Message framework v623)
In-Reply-To: <a6265da20511051325v3d435827s6f0374c033def2d0@mail.gmail.com>
References: <436CBF00.1060304@yahoo.fr>
	<a6265da20511051248j15c52422pb172ec76ffd1a7d8@mail.gmail.com>
	<8d3e4fe8a4a23a5b220acab6fbca2bc2@penguinppc.org>
	<200511052219.26167.okuji@enbug.org>
	<a6265da20511051325v3d435827s6f0374c033def2d0@mail.gmail.com>
Content-Type: text/plain; charset=US-ASCII; format=flowed
Message-Id: <2ff10ea3da1d05018871e867c8e7f1f3@penguinppc.org>
Content-Transfer-Encoding: 7bit
From: Hollis Blanchard <hollis@penguinppc.org>
Date: Sat, 5 Nov 2005 15:59:30 -0600
To: The development of GRUB 2 <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.623)
X-ELNK-Trace: 77a46389d001b1f223bcf3e39c2f8b5f1aa676d7e74259b7b3291a7d08dfec79ffb01a2cd5e9e1212f383d0e753830d6350badd9bab72f9c350badd9bab72f9c
X-Originating-IP: 63.246.184.80
Subject: Re: play.c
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
X-List-Received-Date: Sat, 05 Nov 2005 21:59:35 -0000

On Nov 5, 2005, at 3:25 PM, Dennis Clarke wrote:

> I was sitting on some changes and was thinking about how to submit
> them and then thought, oh great, I have no idea what style is needed
> or wanted.  So then after seeing this, an inside joke or something
> like that, I then felt "why bother".

Formatting code acceptably for any new project is indeed a barrier to 
entry. You can see my frustration with the ChangeLog in particular in 
the mailing list archives. :) I still think ChangeLog is stupid, but it 
doesn't get in my way much now, so I live with it.

The Linux kernel has other (non-code-related) quirks, such as the 
"Signed-off-by" line, and figuring out the appropriate person to send a 
particular patch to. All these things take some adjusting for new 
contributors.

Btw, if you haven't seen it already, http://grub.enbug.org/CodingStyle 
offers some formatting guidance.

> Hollis was probably dead on the mark.  Open source works just fine and
> constructive criticism is a good thing.  I guess thats the whole
> point.  On that note I'm going to pull the latest CVS and then have
> another look at a few things.

Glad to hear it! :) By the way, have you arranged to assign your 
copyright to the FSF? This is a legal barrier to entry...

-Hollis



