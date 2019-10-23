Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1iNCib-00059x-DK
	for mharc-grub-devel@gnu.org; Wed, 23 Oct 2019 05:14:13 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:54594)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <dkiper@net-space.pl>) id 1iNCiX-00056W-TV
 for grub-devel@gnu.org; Wed, 23 Oct 2019 05:14:11 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <dkiper@net-space.pl>) id 1iNCiS-0006fc-AO
 for grub-devel@gnu.org; Wed, 23 Oct 2019 05:14:07 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:56159)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
 (Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1iNCiO-0006e6-NY
 for grub-devel@gnu.org; Wed, 23 Oct 2019 05:14:02 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:33632 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S1910957AbfJWJN5 (ORCPT <rfc822;grub-devel@gnu.org>);
 Wed, 23 Oct 2019 11:13:57 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Wed, 23 Oct 2019 11:13:55 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Nicholas Vinson <nvinson234@gmail.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH] Enable pager by default
Message-ID: <20191023091355.jwojcerqrfgtwlta@tomti.i.net-space.pl>
References: <20191018124318.16361-1-javierm@redhat.com>
 <20191021145619.gewxm5eys4qu2ahp@tomti.i.net-space.pl>
 <6569e1ee-36e9-b774-0332-b746d591843b@redhat.com>
 <20191022140428.ignbsxgngmq4bm6x@tomti.i.net-space.pl>
 <736b99b7-0b90-c820-227f-e86ce440c509@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <736b99b7-0b90-c820-227f-e86ce440c509@gmail.com>
User-Agent: NeoMutt/20170113 (1.7.2)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
 [fuzzy]
X-Received-From: 84.10.22.86
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.23
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 23 Oct 2019 09:14:12 -0000

On Tue, Oct 22, 2019 at 09:50:10PM -0400, Nicholas Vinson wrote:
> On 10/22/19 10:04, Daniel Kiper wrote:
> > On Tue, Oct 22, 2019 at 10:30:20AM +0200, Javier Martinez Canillas wrote:
> > > Hello Daniel,
> > >
> > > On 10/21/19 4:56 PM, Daniel Kiper wrote:
> > > > On Fri, Oct 18, 2019 at 02:43:18PM +0200, Javier Martinez Canillas wrote:
> > > > > From: Peter Jones <pjones@redhat.com>
> > > > >
> > > > > When user enters into the GRUB shell and tries to use help command, lot of
> > > > > information is scrolled out of screen and the user doesn't have chance to
> > > > > read it. Also, there isn't any information about 'set pager=1' at the end
> > > > > of the help output, to tell the user how scrolling could be enabled.
> > > > >
> > > > > So just enable pager by default which leads to a much better experience.
> > > >
> > > > Hmmm... What will happen if a command produce tons of output during boot
> > > > process? I am afraid that it will hang indefinitely waiting for an user
> > > > input. This should not happen. So, I tend to agree that current help
> > > > command behavior is annoying but I do not like the solution.
> > >
> > > Ok. I'll then explore having a paginated output only for the help command
> > > instead of globally enabling it by default.
> >
> > Great! Though I would think about something which can be used also in
> > other commands producing a lot of output. Maybe we should introduce "-p"
> > (pause) command line option for such commands. And I am not against
> > using existing code to do a pause. We just have to do it carefully.
>
> I think default paging behavior could be handled by an environment variable
> with paging disabled by default. GRUB's console could then print a very

Well, it is handled in that way. So?

> short message instructing people to set the variable to enable command
> paging.  I believe this would handle both concerns.

This is an option too. Though I am not convinced to change the global
variable to change the behavior of one command.

Daniel

