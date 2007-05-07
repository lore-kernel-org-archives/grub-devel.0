Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Hl8qY-0005AB-PI
	for mharc-grub-devel@gnu.org; Mon, 07 May 2007 15:26:10 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Hl8qW-00057z-TW
	for grub-devel@gnu.org; Mon, 07 May 2007 15:26:08 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Hl8qW-00056c-AJ
	for grub-devel@gnu.org; Mon, 07 May 2007 15:26:08 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Hl8qW-00055k-5g
	for grub-devel@gnu.org; Mon, 07 May 2007 15:26:08 -0400
Received: from [212.85.152.101] (helo=kotoba.storever.com)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <okuji@enbug.org>) id 1Hl8jV-0004AP-EY
	for grub-devel@gnu.org; Mon, 07 May 2007 15:18:53 -0400
Received: from kotoba.oasis.nexedi.com (kotoba.oasis.nexedi.com
	[212.85.152.101])
	by kotoba.storever.com (Postfix) with ESMTP id 5A7D93D155F2D
	for <grub-devel@gnu.org>; Tue,  8 May 2007 01:19:05 +0200 (CEST)
Received: from [??1] (localhost [127.0.0.1])
	by kotoba.storever.com (Postfix) with ESMTP id 256A53D155F2C
	for <grub-devel@gnu.org>; Tue,  8 May 2007 01:19:05 +0200 (CEST)
From: "Yoshinori K. Okuji" <okuji@enbug.org>
Organization: enbug.org
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Mon, 7 May 2007 21:18:51 +0200
User-Agent: KMail/1.9.4
References: <20070505163013.GA13246@aragorn> <87bqgzns7g.fsf@xs4all.nl>
	<20070505164902.GA13762@aragorn>
In-Reply-To: <20070505164902.GA13762@aragorn>
MIME-Version: 1.0
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
Message-Id: <200705072118.51664.okuji@enbug.org>
X-Bogosity: No, tests=bogofilter, spamicity=0.000000, version=0.17.2
X-detected-kernel: Linux 2.6, seldom 2.4 (older, 4)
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
X-List-Received-Date: Mon, 07 May 2007 19:26:09 -0000

On Saturday 05 May 2007 18:49, Robert Millan wrote:
> > You could implement a color command, which does the same as the color
> > command in GRUB Legacy.  All terminals have support for the color
> > command.  Although I am not really sure if it is completely compatible
> > with what you are used to.
>
> Can you give some pointer to that?

Basically, you only need to call setcolor on a terminal. It should just work 
fine.

> > Although, it would be better to implement what Okuji proposed a while
> > ago.  Are you willing to work on this?  It might be fun to do so :-).
>
> Willing yes, capable not.  Lacking time and skill.  Skill can still
> improve, but time.... :-/

I don't have much time, either, but I will refactor the menu code sooner or 
later. Once this is done, it wouldn't be too difficult to implement new 
intefaces for the menu.

> > If having a color command means that GRUB 2 will be used more, I am
> > willing to add such command.  Okuji, do you object?
>
> Yes, I think so.  But as said on IRC, I don't think the interface has to be
> a color command.  As long as we can display something that is not uglier
> than "color cyan/blue white/blue" (and we don't have to wait ages untill
> the new fancy menu is ready), that's ok.

It is strange to me that you think white/black is ugly. For me, this looks so 
good. :p

Okuji


