Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1D4aM2-0000D9-FL
	for mharc-grub-devel@gnu.org; Fri, 25 Feb 2005 02:57:42 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1D4aM1-0000Ca-F7
	for grub-devel@gnu.org; Fri, 25 Feb 2005 02:57:41 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1D4aLz-0000Bu-Kv
	for grub-devel@gnu.org; Fri, 25 Feb 2005 02:57:41 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1D4aIc-0007tI-Rc
	for grub-devel@gnu.org; Fri, 25 Feb 2005 02:54:12 -0500
Received: from [193.65.45.232] (helo=youzen.ext.b2.fi)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1D4Zg1-0006J7-KK
	for grub-devel@gnu.org; Fri, 25 Feb 2005 02:14:17 -0500
Received: from cmouse (helo=localhost)
	by youzen.ext.b2.fi with local-esmtp (Exim 3.35 #1 (Debian))
	id 1D4Zg0-00030v-00
	for <grub-devel@gnu.org>; Fri, 25 Feb 2005 09:14:16 +0200
Date: Fri, 25 Feb 2005 09:14:16 +0200 (EET)
From: Aki Tossavainen <cmouse@desteem.org>
X-X-Sender: cmouse@youzen.ext.b2.fi
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <04d445527a7c6174a4040ca0c217751b@penguinppc.org>
Message-ID: <Pine.LNX.4.58.0502250913020.11536@youzen.ext.b2.fi>
References: <421A4CEA.5030603@yahoo.fr>
	<4ecefea8af9852b4ed0a0b046d73e9ee@penguinppc.org>
	<421D89FF.9010508@yahoo.fr> <200502242030.04298.okuji@enbug.org>
	<04d445527a7c6174a4040ca0c217751b@penguinppc.org>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; charset=US-ASCII
Sender: Aki Tossavainen <cmouse@youzen.ext.b2.fi>
Subject: Re: [PATCH] dprintf implementation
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
X-List-Received-Date: Fri, 25 Feb 2005 07:57:41 -0000

On Thu, 24 Feb 2005, Hollis Blanchard wrote:

> On Feb 24, 2005, at 1:30 PM, Yoshinori K. Okuji wrote:
>
> > On Thursday 24 February 2005 09:02, Vincent Pelletier wrote:
> >> Iirc there were differences of point of view on that matter.
> >> Okuji, what do you think about that idea ?
> >
> > What I said was that you should use strings instead of bit fields.
> > [...]
> > Here you don't have to use bit fields (such as DEBUG_MODE_FS_BIT) at
> > all. When dprintf is called, dprintf simply check if a specified
> > category is included in the variable "debug". Like this:
>
> Ah ok, so the call would look like this:
> 	grub_dprintf("disk", "reading block %i", blockno);
>
> Although that could lend itself to difficult-to-detect typos. Perhaps a
> #define would be useful after all:
> 	#define GRUB_DBG_DISK "disk"
> 	grub_dprintf(GRUB_DBG_DISK, "reading block %i", blockno);
>
> Ah, I see Vincent's patch already does what's needed with the
> grub_dprintf macro, so it's just the conditional output he's working on
> in grub_real_dprintf. Sounds good. :)
>
> -Hollis
>
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>

Why do you use strings instead of numbers? Use of bitmask would allow
pretty simple config file entry like debug=1231. Just a thought.

Aki Tossavainen


