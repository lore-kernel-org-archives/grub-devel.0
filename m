Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OeAoA-0007PE-6Y
	for mharc-grub-devel@gnu.org; Wed, 28 Jul 2010 13:52:46 -0400
Received: from [140.186.70.92] (port=33579 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OeAo8-0007OR-1l
	for grub-devel@gnu.org; Wed, 28 Jul 2010 13:52:45 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1OeAo4-0002Q1-DH
	for grub-devel@gnu.org; Wed, 28 Jul 2010 13:52:43 -0400
Received: from caffeine.csclub.uwaterloo.ca ([129.97.134.17]:52384)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1OeAo4-0002Px-B3
	for grub-devel@gnu.org; Wed, 28 Jul 2010 13:52:40 -0400
Received: from caffeine.csclub.uwaterloo.ca (localhost [127.0.0.1])
	by caffeine.csclub.uwaterloo.ca (Postfix) with ESMTP id 8A3966218
	for <grub-devel@gnu.org>; Wed, 28 Jul 2010 13:52:39 -0400 (EDT)
Received: by caffeine.csclub.uwaterloo.ca (Postfix, from userid 20367)
	id A5FF49422; Wed, 28 Jul 2010 13:52:38 -0400 (EDT)
Date: Wed, 28 Jul 2010 13:52:37 -0400
To: The development of GNU GRUB <grub-devel@gnu.org>
Message-ID: <20100728175237.GJ2632@caffeine.csclub.uwaterloo.ca>
References: <4C4E2FC5.10607@gmail.com>
	<20100727152625.GX2632@caffeine.csclub.uwaterloo.ca>
	<4C4FEF8C.5060200@gmail.com>
	<20100728150037.GC2632@caffeine.csclub.uwaterloo.ca>
	<20100728155158.GE2632@caffeine.csclub.uwaterloo.ca>
	<4C505B37.2020009@gmail.com>
	<20100728170155.GG2632@caffeine.csclub.uwaterloo.ca>
	<4C5064F0.6000501@gmail.com>
	<20100728174219.GI2632@caffeine.csclub.uwaterloo.ca>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20100728174219.GI2632@caffeine.csclub.uwaterloo.ca>
User-Agent: Mutt/1.5.18 (2008-05-17)
From: lsorense@csclub.uwaterloo.ca (Lennart Sorensen)
X-Virus-Scanned: ClamAV using ClamSMTP
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: Big Endian fix patch
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 28 Jul 2010 17:52:45 -0000

On Wed, Jul 28, 2010 at 01:42:19PM -0400, Lennart Sorensen wrote:
> On Wed, Jul 28, 2010 at 01:12:16PM -0400, Doug Nazar wrote:
> >  On 2010-07-28 1:01 PM, Lennart Sorensen wrote:
> >> Well I don't think that helped (unless I messed up the compile).
> >>
> >
> > The following works for me. Just finished testing it. Damn these 15  
> > minute boot times.
> >
> > Doug
> >
> 
> > === modified file 'normal/completion.c'
> > --- normal/completion.c	2010-06-11 20:31:16 +0000
> > +++ normal/completion.c	2010-07-28 17:02:42 +0000
> > @@ -247,7 +247,7 @@
> >        goto fail;
> >      }
> >  
> > -  dir = grub_strchr (current_word, '/');
> > +  dir = grub_strchr (current_word + grub_strlen(device) + 2, '/');
> >    last_dir = grub_strrchr (current_word, '/');
> >    if (dir)
> >      {
> > 
> 
> I wish the completion would realize that an md device without partitions
> (so no partition table) should not complete with a ','.  Not sure how
> doable that is.

Another thing that puzzles me is that when I boot linux, I always get
a message that says the state is wrong with the superblock on the sda
partitions, but the sdb partitions have the right state.  I have no idea
if grub messes with this, or if the system isn't shutting down the raid
properly on reboots.  It manages to assemble the raid and fix it
automatically, but the error is strange since I have never seen that
before.  Of course I haven't really used 1.x raid before either, so
maybe that's part of it.

-- 
Len Sorensen

