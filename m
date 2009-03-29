Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Lo1YT-0000Oi-7i
	for mharc-grub-devel@gnu.org; Sun, 29 Mar 2009 16:24:29 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Lo1YS-0000OO-Cg
	for grub-devel@gnu.org; Sun, 29 Mar 2009 16:24:28 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Lo1YR-0000O4-VL
	for grub-devel@gnu.org; Sun, 29 Mar 2009 16:24:28 -0400
Received: from [199.232.76.173] (port=41547 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Lo1YR-0000Nx-NL
	for grub-devel@gnu.org; Sun, 29 Mar 2009 16:24:27 -0400
Received: from [74.93.104.97] (port=54636 helo=sunset.davemloft.net)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <davem@davemloft.net>) id 1Lo1YR-0000R8-5F
	for grub-devel@gnu.org; Sun, 29 Mar 2009 16:24:27 -0400
Received: from localhost (localhost [127.0.0.1])
	by sunset.davemloft.net (Postfix) with ESMTP id 33FE4C8C0DD;
	Sun, 29 Mar 2009 13:24:16 -0700 (PDT)
Date: Sun, 29 Mar 2009 13:24:16 -0700 (PDT)
Message-Id: <20090329.132416.79693875.davem@davemloft.net>
To: grub-devel@gnu.org, okuji@enbug.org
From: David Miller <davem@davemloft.net>
In-Reply-To: <200903292155.34578.okuji@enbug.org>
References: <200903292029.26967.okuji@enbug.org>
	<20090329.044017.240977477.davem@davemloft.net>
	<200903292155.34578.okuji@enbug.org>
X-Mailer: Mew version 6.1 on Emacs 22.1 / Mule 5.0 (SAKAKI)
Mime-Version: 1.0
Content-Type: Text/Plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Cc: 
Subject: Re: [PATCH] Split of the normal mode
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
X-List-Received-Date: Sun, 29 Mar 2009 20:24:28 -0000

From: "Yoshinori K. Okuji" <okuji@enbug.org>
Date: Sun, 29 Mar 2009 21:55:34 +0900

> On Sunday 29 March 2009 20:40:17 David Miller wrote:
> > From: "Yoshinori K. Okuji" <okuji@enbug.org>
> > Date: Sun, 29 Mar 2009 20:29:26 +0900
> >
> > > So if nobody else can, I would like to get it straight again myself,
> > > although I am pretty busy (as I have a startup company, can you
> > > imagine how tough it is?).
> >
> > Everybody is too busy to give this project the attention and time it
> > deserves to be maintained properly.
> >
> > I honestly do not think the situation will change significantly until
> > someone is able to devote real time as a maintainer and process all of
> > the patches that get submitted each day.
> 
> This is ideal but not absolutely required. If you look at some popular 
> projects, such as Linux and Firefox, you can find out that not all (actually, 
> very few) patches are handled so quickly, but those projects are functioning 
> so well.

As a top-level maintainer in one of those projects, I beg to differ.

The only reason I have so many people underneath me actively working
on the Linux networking stack is the simple fact that I process all
new patches processed each and every day.  I sometimes apply 100 or
more patches in a day, and that's critical for keeping the project
healthy.

And I do it using email because that is what's easiest for developers.
It is so easy to track patches automatically, using email instead of
some bug system, using a facility such as patchwork.

Otherwise I'd have the situation you guys have here, frustrated
developers and slow progress.

You can keep denying that this matters, but my practical experience
of over 15 years disagrees with your's.


