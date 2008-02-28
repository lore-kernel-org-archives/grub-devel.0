Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JUr7z-0007Pv-0v
	for mharc-grub-devel@gnu.org; Thu, 28 Feb 2008 17:21:23 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JUr7w-0007Pj-Gg
	for grub-devel@gnu.org; Thu, 28 Feb 2008 17:21:20 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JUr7u-0007PT-Cd
	for grub-devel@gnu.org; Thu, 28 Feb 2008 17:21:19 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JUr7u-0007PQ-6q
	for grub-devel@gnu.org; Thu, 28 Feb 2008 17:21:18 -0500
Received: from ns39764.ovh.net ([91.121.25.85] helo=nexedi.com)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <okuji@enbug.org>) id 1JUr7t-0007gA-FP
	for grub-devel@gnu.org; Thu, 28 Feb 2008 17:21:18 -0500
Received: from [10.8.0.46] (unknown [10.8.0.46])
	by nexedi.com (Postfix) with ESMTP id F31733D930;
	Thu, 28 Feb 2008 23:29:44 +0100 (CET)
From: "Yoshinori K. Okuji" <okuji@enbug.org>
Organization: enbug.org
To: grub-devel@gnu.org
Date: Thu, 28 Feb 2008 23:21:14 +0100
User-Agent: KMail/1.9.4
References: <511f47f50802272300l143d3d4cw1c33acb4bd4710f6@mail.gmail.com>
	<20080228021018.ufh0qbr20wc8coww@webmail.spamcop.net>
	<20080228104114.GI350@thorin>
In-Reply-To: <20080228104114.GI350@thorin>
MIME-Version: 1.0
Content-Type: text/plain;
  charset="utf-8"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
Message-Id: <200802282321.14466.okuji@enbug.org>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 3)
Cc: shirish <shirishag75@gmail.com>, Robert Millan <rmh@aybabtu.com>
Subject: Re: Latest kernel shown at last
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
X-List-Received-Date: Thu, 28 Feb 2008 22:21:21 -0000

On Thursday 28 February 2008 11:41, Robert Millan wrote:
> On Thu, Feb 28, 2008 at 02:10:18AM -0500, Pavel Roskin wrote:
> > >This is on grub2 (1.96+20080203-1ubuntu1) dunno whether its a bug
> > >which should be filed in grub2 here or something which got messed up
> > >while packaging it for ubuntu. Any help/guidance would be nice.
> >
> > Please note that 1 is less than 5.  The Debian revision is compared as
> > string, not as number.
> >
> > Correct comparing of Linux versions is very hard.  At very least, all
> > sequences of digits should be compared numerically.  I don't think GNU
> > sort can do that.  And then there is an issue with comparing "-pre",
> > "-rc", "-test", "-mm" and other suffixes.  And the separators have
> > different meanings - think of comparing 2.6.24-10 and 2.6.24.2-1.
> >
> > I was thinking of fixing it, but I'm not sure it can even be done in
> > shell script.  We may need to write a helper in C just for that, or
> > resort to bashisms.
>
> Okuji doesn't like bash scripts, but I really don't see what's the problem
> with requiring bash just like you could require perl or python.  Okuji,
> would you reconsider about this?

What feature of bash do you need to use?

Okuji


