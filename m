Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KKIwG-0007p2-Dy
	for mharc-grub-devel@gnu.org; Sat, 19 Jul 2008 16:21:56 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KKIwE-0007my-EE
	for grub-devel@gnu.org; Sat, 19 Jul 2008 16:21:54 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KKIwD-0007mN-RW
	for grub-devel@gnu.org; Sat, 19 Jul 2008 16:21:54 -0400
Received: from [199.232.76.173] (port=56265 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KKIwD-0007m5-JY
	for grub-devel@gnu.org; Sat, 19 Jul 2008 16:21:53 -0400
Received: from ns39764.ovh.net ([91.121.25.85]:54786 helo=nexedi.com)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <okuji@enbug.org>) id 1KKIwD-0003hC-BF
	for grub-devel@gnu.org; Sat, 19 Jul 2008 16:21:53 -0400
Received: from [10.8.0.46] (unknown [10.8.0.46])
	by nexedi.com (Postfix) with ESMTP id 9EC3F3D991
	for <grub-devel@gnu.org>; Sat, 19 Jul 2008 22:27:46 +0200 (CEST)
From: "Yoshinori K. Okuji" <okuji@enbug.org>
Organization: enbug.org
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Sat, 19 Jul 2008 22:21:49 +0200
User-Agent: KMail/1.9.9
References: <200807130354.44386.okuji@enbug.org>
	<20080716215929.1423e9e0@gibibit.com> <1216321811.2285.14.camel@dv>
In-Reply-To: <1216321811.2285.14.camel@dv>
MIME-Version: 1.0
Content-Type: text/plain;
  charset="utf-8"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
Message-Id: <200807192221.49410.okuji@enbug.org>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 3)
Subject: Re: subversion repository structure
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
X-List-Received-Date: Sat, 19 Jul 2008 20:21:54 -0000

On Thursday 17 July 2008 21:10:11 Pavel Roskin wrote:
> On Wed, 2008-07-16 at 21:59 -0700, Colin D Bennett wrote:
> > > If we're using branches, I suggest the following layout:
> > >
> > > branches
> > >    grub-legacy
> > > trunk
> > > tags
> > >   grub-0.97
> > >   grub-1.96
> > >   ...
> > >
> > > trunk is grub2, the current develop branch, and grub-legacy is under
> > > branches.
> >
> > This layout makes perfect sense if we are treating GRUB legacy and GRUB
> > 2 as the same project, but where GRUB 2 is now the development mainline
> > and GRUB legacy is a past release codeline.
> >
> > On the other hand, if GRUB legacy and GRUB 2 are considered separate
> > projects, then having completely separate sub-trees like:
>
> GRUB 2 and GRUB Legacy have consistent version numbering.  They are
> developed by the same people.  They serve the same purpose.  Users
> checking out GRUB trunk don't expect to get GRUB Legacy.
>
> Let's take another project and look at it as outsiders to get some
> perspective.  Suppose gcc 5 is rewritten in Haskell.  Do we expect it to
> be in a separate repository?

Yes, I do, if it is so different. If something is rewritten from scratch, it 
is not continuous development but continual one. For example, just like 
libxml and libxml2.

Regards,
Okuji


