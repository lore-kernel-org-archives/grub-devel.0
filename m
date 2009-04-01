Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Lp7nd-0003LP-Sk
	for mharc-grub-devel@gnu.org; Wed, 01 Apr 2009 17:16:41 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Lp7nb-0003KJ-VT
	for grub-devel@gnu.org; Wed, 01 Apr 2009 17:16:40 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Lp7nb-0003Jq-EN
	for grub-devel@gnu.org; Wed, 01 Apr 2009 17:16:39 -0400
Received: from [199.232.76.173] (port=35167 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Lp7nb-0003Jf-2b
	for grub-devel@gnu.org; Wed, 01 Apr 2009 17:16:39 -0400
Received: from [74.93.104.97] (port=59966 helo=sunset.davemloft.net)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <davem@davemloft.net>) id 1Lp7na-0006xq-NM
	for grub-devel@gnu.org; Wed, 01 Apr 2009 17:16:38 -0400
Received: from localhost (localhost [127.0.0.1])
	by sunset.davemloft.net (Postfix) with ESMTP id 4FDC9C8D938;
	Wed,  1 Apr 2009 14:16:28 -0700 (PDT)
Date: Wed, 01 Apr 2009 14:16:28 -0700 (PDT)
Message-Id: <20090401.141628.13691521.davem@davemloft.net>
To: grub-devel@gnu.org, rmh@aybabtu.com
From: David Miller <davem@davemloft.net>
In-Reply-To: <20090401130111.GB27958@thorin>
References: <200903282334.25339.okuji@enbug.org>
	<20090401.011740.248544906.davem@davemloft.net>
	<20090401130111.GB27958@thorin>
X-Mailer: Mew version 6.1 on Emacs 22.1 / Mule 5.0 (SAKAKI)
Mime-Version: 1.0
Content-Type: Text/Plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Cc: okuji@enbug.org
Subject: Re: [PATCH]: grub: Fix sparc64 setjmp implementation, update
 grub_setjmp() attributes.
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
X-List-Received-Date: Wed, 01 Apr 2009 21:16:40 -0000

From: Robert Millan <rmh@aybabtu.com>
Date: Wed, 1 Apr 2009 15:01:11 +0200

> On Wed, Apr 01, 2009 at 01:17:40AM -0700, David Miller wrote:
> > From: "Yoshinori K. Okuji" <okuji@enbug.org>
> > Date: Sat, 28 Mar 2009 23:34:25 +0900
> > 
> > > On Saturday 28 March 2009 22:39:48 Robert Millan wrote:
> > > > Unless there's someone else in the list who is knowledgeable about sparc
> > > > assembly and is going to review this part of David's patch, I'm going to
> > > > assume it's fine and check it in.
> > > >
> > > > This also goes for future patches sent by David.  So if you will speak,
> > > > do it now :-)
> > > 
> > > I know a bit, but not that much. So I vote for that we just trust him. ;)
> > 
> > Ping?
> 
> Committed.

Thank you.


