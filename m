Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1m8hZt-000520-Qv
	for mharc-grub-devel@gnu.org; Wed, 28 Jul 2021 07:18:21 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:50094)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1m8hZs-00051q-K4
 for grub-devel@gnu.org; Wed, 28 Jul 2021 07:18:20 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:42359)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1m8hZq-0004yg-2K
 for grub-devel@gnu.org; Wed, 28 Jul 2021 07:18:20 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:45492 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2106472AbhG1LR6 (ORCPT <rfc822;grub-devel@gnu.org>);
 Wed, 28 Jul 2021 13:17:58 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Wed, 28 Jul 2021 13:17:56 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Patrick Steinhardt <ps@pks.im>
Cc: Daniel Axtens <dja@axtens.net>, grub-devel@gnu.org,
 rashmica.g@gmail.com, alastair@d-silva.org, nayna@linux.ibm.com,
 chris.coulson@canonical.com, hanson.char@gmail.com,
 hchar@amazon.com, javierm@redhat.com, leif@nuviainc.com,
 phcoder@gmail.com, pjones@redhat.com, pmenzel@molgen.mpg.de,
 stefanb@linux.ibm.com, xnox@ubuntu.com
Subject: Re: [PATCH v2 02/22] ieee1275: claim more memory
Message-ID: <20210728111756.i6x5sbopqxurimbp@tomti.i.net-space.pl>
References: <20210630084031.2663622-1-dja@axtens.net>
 <20210630084031.2663622-3-dja@axtens.net>
 <20210715215104.dgcfefezytxq6exe@tomti.i.net-space.pl>
 <YPEEGFjUJAFE4/tc@ncase>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <YPEEGFjUJAFE4/tc@ncase>
User-Agent: NeoMutt/20170113 (1.7.2)
Received-SPF: pass client-ip=84.10.22.86; envelope-from=dkiper@net-space.pl;
 helo=dibed.net-space.pl
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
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
X-List-Received-Date: Wed, 28 Jul 2021 11:18:20 -0000

On Fri, Jul 16, 2021 at 05:59:20AM +0200, Patrick Steinhardt wrote:
> On Thu, Jul 15, 2021 at 11:51:04PM +0200, Daniel Kiper wrote:
> > CC-in a few people who can be interested in this...
> >
> > On Wed, Jun 30, 2021 at 06:40:11PM +1000, Daniel Axtens wrote:
> > > On powerpc-ieee1275, we are running out of memory trying to verify
> > > anything. This is because:
> > >
> > >  - we have to load an entire file into memory to verify it. This is
> > >    extremely difficult to change with appended signatures.
> > >  - We only have 32MB of heap.
> > >  - Distro kernels are now often around 30MB.
> > >
> > > So we want to claim more memory from OpenFirmware for our heap.
> >
> > AFAICT it is common problem in the GRUB right now. Please take a look at
> > [1], [2]. It would be nice to find general solution for all. Of course
> > if possible. So, if somebody could take a look at memory management in
> > the GRUB and propose a solution for the problem that would be perfect.
> > Any volunteers?
> >
> > Daniel
> >
> > [1] https://lists.gnu.org/archive/html/grub-devel/2020-06/msg00009.html
> > [2] https://lists.gnu.org/archive/html/grub-devel/2021-01/msg00031.html
>
> I think that my [1] should solve the issue generically. Instead of
> bumping any of the static limits we have in place, we just drop them
> altogether in favor of dynamically requesting additional EFI regions
> whenever we realize that the currently mapped regions cannot satisfy our
> needs. Like this, we can lower the initially requested regions, but
> scale them to the specific needs if need be.
>
> I had planned to revisit this patch series much earlier, but somehow I
> didn't yet find the time. Any comments on my approach would be welcome
> though, and if we agree that this may be a viable route to go down then
> I'd be happy to further pursue it.

Patrick, I went quickly through the patches and I like the idea. I found
some minor issues there but they are not important at this point. If you
could rebase your patch set on current master that would be nice. Though
please remember that the interface should be sufficiently generic to
make use of it on the other architectures and platforms.

When you send new patch set please CC all people who are CC-ed in this email.

Daniel

