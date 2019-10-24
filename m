Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1iNeGo-0006ft-GQ
	for mharc-grub-devel@gnu.org; Thu, 24 Oct 2019 10:39:22 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:40745)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <dkiper@net-space.pl>) id 1iNeGk-0006Wp-Ho
 for grub-devel@gnu.org; Thu, 24 Oct 2019 10:39:19 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <dkiper@net-space.pl>) id 1iNeGj-0004u5-FH
 for grub-devel@gnu.org; Thu, 24 Oct 2019 10:39:18 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:59387)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
 (Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1iNeGj-0004r3-3j
 for grub-devel@gnu.org; Thu, 24 Oct 2019 10:39:17 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:35574 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S1925440AbfJXOjM (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 24 Oct 2019 16:39:12 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 24 Oct 2019 16:39:09 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Michael Chang <MChang@suse.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>,
 Javier Martinez Canillas <javierm@redhat.com>,
 Peter Jones <pjones@redhat.com>
Subject: Re: [PATCH] Enable pager by default
Message-ID: <20191024143909.ebhal3kbt2nt43qg@tomti.i.net-space.pl>
References: <20191018124318.16361-1-javierm@redhat.com>
 <20191021145619.gewxm5eys4qu2ahp@tomti.i.net-space.pl>
 <6569e1ee-36e9-b774-0332-b746d591843b@redhat.com>
 <20191022140428.ignbsxgngmq4bm6x@tomti.i.net-space.pl>
 <20191024065440.GB8270@mazu>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20191024065440.GB8270@mazu>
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
X-List-Received-Date: Thu, 24 Oct 2019 14:39:21 -0000

On Thu, Oct 24, 2019 at 06:54:53AM +0000, Michael Chang wrote:
> On Tue, Oct 22, 2019 at 04:04:28PM +0200, Daniel Kiper wrote:
> > On Tue, Oct 22, 2019 at 10:30:20AM +0200, Javier Martinez Canillas wrote:
> > > Hello Daniel,
> > >
> > > On 10/21/19 4:56 PM, Daniel Kiper wrote:
> > > > On Fri, Oct 18, 2019 at 02:43:18PM +0200, Javier Martinez Canillas wrote:
> > > >> From: Peter Jones <pjones@redhat.com>
> > > >>
> > > >> When user enters into the GRUB shell and tries to use help command, lot of
> > > >> information is scrolled out of screen and the user doesn't have chance to
> > > >> read it. Also, there isn't any information about 'set pager=1' at the end
> > > >> of the help output, to tell the user how scrolling could be enabled.
> > > >>
> > > >> So just enable pager by default which leads to a much better experience.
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
> I'd like to add option to the list, which is grub could provide the
> information to have the commands able to tell they are executed in
> shell's interactive (aka command-line) or batch mode. After they could
> turn on/off paginated output according to the shell mode they are with.

Sounds interesting. However, I would go further. If pager == 1 and we are
in batch mode then paging is inactive. If pager == 2 and we are in batch
mode then paging is active. If we are in interactive mode then if
pager != 0 then paging is active.

Daniel

