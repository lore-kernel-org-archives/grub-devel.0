Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Lovdx-00033y-O3
	for mharc-grub-devel@gnu.org; Wed, 01 Apr 2009 04:17:53 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Lovdw-00033t-SR
	for grub-devel@gnu.org; Wed, 01 Apr 2009 04:17:52 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Lovdv-00033h-VH
	for grub-devel@gnu.org; Wed, 01 Apr 2009 04:17:52 -0400
Received: from [199.232.76.173] (port=56392 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Lovdv-00033e-S8
	for grub-devel@gnu.org; Wed, 01 Apr 2009 04:17:51 -0400
Received: from [74.93.104.97] (port=42864 helo=sunset.davemloft.net)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <davem@davemloft.net>) id 1Lovdv-0005To-5j
	for grub-devel@gnu.org; Wed, 01 Apr 2009 04:17:51 -0400
Received: from localhost (localhost [127.0.0.1])
	by sunset.davemloft.net (Postfix) with ESMTP id 3645BC8C0DE;
	Wed,  1 Apr 2009 01:17:40 -0700 (PDT)
Date: Wed, 01 Apr 2009 01:17:40 -0700 (PDT)
Message-Id: <20090401.011740.248544906.davem@davemloft.net>
To: grub-devel@gnu.org, okuji@enbug.org
From: David Miller <davem@davemloft.net>
In-Reply-To: <200903282334.25339.okuji@enbug.org>
References: <20090325.211352.91562933.davem@davemloft.net>
	<20090328133948.GE8493@thorin> <200903282334.25339.okuji@enbug.org>
X-Mailer: Mew version 6.1 on Emacs 22.1 / Mule 5.0 (SAKAKI)
Mime-Version: 1.0
Content-Type: Text/Plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Cc: 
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
X-List-Received-Date: Wed, 01 Apr 2009 08:17:53 -0000

From: "Yoshinori K. Okuji" <okuji@enbug.org>
Date: Sat, 28 Mar 2009 23:34:25 +0900

> On Saturday 28 March 2009 22:39:48 Robert Millan wrote:
> > Unless there's someone else in the list who is knowledgeable about sparc
> > assembly and is going to review this part of David's patch, I'm going to
> > assume it's fine and check it in.
> >
> > This also goes for future patches sent by David.  So if you will speak,
> > do it now :-)
> 
> I know a bit, but not that much. So I vote for that we just trust him. ;)

Ping?


