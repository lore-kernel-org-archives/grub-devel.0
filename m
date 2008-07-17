Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KJLau-0007UP-NK
	for mharc-grub-devel@gnu.org; Thu, 17 Jul 2008 00:59:56 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KJLat-0007U9-Cv
	for grub-devel@gnu.org; Thu, 17 Jul 2008 00:59:55 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KJLar-0007Tm-1R
	for grub-devel@gnu.org; Thu, 17 Jul 2008 00:59:54 -0400
Received: from [199.232.76.173] (port=34252 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KJLaq-0007Tj-OU
	for grub-devel@gnu.org; Thu, 17 Jul 2008 00:59:52 -0400
Received: from gateway03.websitewelcome.com ([69.93.155.28]:35903)
	by monty-python.gnu.org with smtp (Exim 4.60)
	(envelope-from <colin@gibibit.com>) id 1KJLaq-00007K-Ag
	for grub-devel@gnu.org; Thu, 17 Jul 2008 00:59:52 -0400
Received: (qmail 30566 invoked from network); 17 Jul 2008 05:10:17 -0000
Received: from gator297.hostgator.com (74.53.228.114)
	by gateway03.websitewelcome.com with SMTP; 17 Jul 2008 05:10:17 -0000
Received: from c-67-185-142-228.hsd1.wa.comcast.net ([67.185.142.228]:60120
	helo=localhost)
	by gator297.hostgator.com with esmtpsa (TLSv1:AES128-SHA:128)
	(Exim 4.68) (envelope-from <colin@gibibit.com>)
	id 1KJLak-0006if-Nu; Wed, 16 Jul 2008 23:59:46 -0500
Date: Wed, 16 Jul 2008 21:59:29 -0700
From: Colin D Bennett <colin@gibibit.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080716215929.1423e9e0@gibibit.com>
In-Reply-To: <ca0f59980807162020w49de165fhfcbdce99736d76c@mail.gmail.com>
References: <200807130354.44386.okuji@enbug.org> <1216039065.9995.28.camel@dv>
	<200807152302.44888.okuji@enbug.org> <1216160633.8266.19.camel@dv>
	<ca0f59980807162020w49de165fhfcbdce99736d76c@mail.gmail.com>
X-Mailer: Claws Mail 3.5.0 (GTK+ 2.12.10; i686-pc-linux-gnu)
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-AntiAbuse: This header was added to track abuse,
	please include it with any abuse report
X-AntiAbuse: Primary Hostname - gator297.hostgator.com
X-AntiAbuse: Original Domain - gnu.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - gibibit.com
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 3)
Cc: bean123ch@gmail.com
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
X-List-Received-Date: Thu, 17 Jul 2008 04:59:55 -0000

On Thu, 17 Jul 2008 11:20:47 +0800
Bean <bean123ch@gmail.com> wrote:

> On Wed, Jul 16, 2008 at 6:23 AM, Pavel Roskin <proski@gnu.org> wrote:
> > On Tue, 2008-07-15 at 23:02 +0200, Yoshinori K. Okuji wrote:
> >
> >> I don't agree on this. GRUB Legacy and GRUB 2 are developed fully
> >> independently (if any). If we follow your way, the repository
> >> would look like this:
> >>
> >> branches/
> >>   grub-legacy/
> >>   prepare_0_97/
> >>   prepare_0_98/
> >>   prepare_1_98/
> >>   prepare_1_99/
> >>   ...
> >>
> >> I feel that this has no logical structure. When we make a branch
> >> for GRUB 2, we put it under branches, when we modify the "trunk"
> >> of GRUB Legacy, we do under branches, when we make a branch for
> >> GRUB Legacy, we use branches...
> >
> > Yes, that's my suggestion.  I understand that you may feel uneasy
> > about it, but I don't think we are going to do many releases from
> > the legacy branch, maybe one or none at all.
> >
> > It's OK to have stable and development branches.  grub-legacy is
> > essentially our stable branch, even though it didn't start as a
> > branch.
> >
> > CVS is inherently asymmetric.  Certain things just don't work on
> > branches the way they work on trunk.  That's why it was reasonable
> > to avoid branches with CVS for anything but release preparation.
> >
> > Subversion is (more) symmetric.  It's possible to develop on any
> > branch, check the entire history of files, merge changes from other
> > branches. Separating trunk from other branches in the standard
> > Subversion repository layout is primarily to give comfort to CVS
> > users, who are used to having one trunk with a special status.
> >
> > We could have GRUB 2 under branches too and have no trunk.  But
> > having GRUB 2 as the trunk gives us the standard layout, which is a
> > good thing. In any case, I think it's better than any of the
> > "two-headed" solutions.
> 
> Hi,
> 
> If we're using branches, I suggest the following layout:
> 
> branches
>    grub-legacy
> trunk
> tags
>   grub-0.97
>   grub-1.96
>   ...
> 
> trunk is grub2, the current develop branch, and grub-legacy is under
> branches.

This layout makes perfect sense if we are treating GRUB legacy and GRUB
2 as the same project, but where GRUB 2 is now the development mainline
and GRUB legacy is a past release codeline.

On the other hand, if GRUB legacy and GRUB 2 are considered separate
projects, then having completely separate sub-trees like:

grub-legacy/
  trunk/         - 0.9x mainline
  tags/
    grub-0.97    - tagged release
  branches/
grub/
  trunk/         - GRUB 2 mainline
  tags/
    grub-1.96    - GRUB v1.96 release
  branches/
  
makes more sense.  I think we could actually go either way.  It's not
as if there is going to be much activity on grub-legacy anyway, right?

Regards,
Colin


