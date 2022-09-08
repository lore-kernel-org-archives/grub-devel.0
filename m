Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1oWMkr-00070i-Bm
	for mharc-grub-devel@gnu.org; Thu, 08 Sep 2022 15:00:01 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:58734)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1oWMkp-000701-Rq
 for grub-devel@gnu.org; Thu, 08 Sep 2022 14:59:59 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:39241)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1oWMkn-0008Dq-Qo
 for grub-devel@gnu.org; Thu, 08 Sep 2022 14:59:59 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:43094 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2135746AbiIHS7p (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 8 Sep 2022 20:59:45 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 8 Sep 2022 20:59:38 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Gary Lin <glin@suse.com>
Cc: grub-devel@gnu.org, Daniel Axtens <dja@axtens.net>,
 Luna Jernberg <droidbittin@gmail.com>,
 Heinrich Schuchardt <heinrich.schuchardt@canonical.com>,
 Marcel Langner <langner.marcel@myiq.de>, Hector Martin <marcan@marcan.st>,
 Patrick Steinhardt <ps@pks.im>
Subject: Re: Slow(er) loading of Grub starting after commit 887f98f0d
Message-ID: <20220908185938.7rhscsdcgkpqtdvm@tomti.i.net-space.pl>
References: <d423c383-50c0-6e20-bfd5-9e6df9d0e631@myiq.de>
 <20220902054528.uzdd4ite7ohncgtx@GaryLaptop>
 <20220907162107.zov2yixqtaswnxju@tomti.i.net-space.pl>
 <20220908074903.2pyzdjdi3uyxiim5@GaryLaptop>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20220908074903.2pyzdjdi3uyxiim5@GaryLaptop>
User-Agent: NeoMutt/20170113 (1.7.2)
Received-SPF: pass client-ip=84.10.22.86; envelope-from=dkiper@net-space.pl;
 helo=dibed.net-space.pl
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001, T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 08 Sep 2022 19:00:00 -0000

On Thu, Sep 08, 2022 at 03:49:03PM +0800, Gary Lin wrote:
> On Wed, Sep 07, 2022 at 06:21:07PM +0200, Daniel Kiper wrote:
> > Adding folks who may be interested in this...
> >
> > Sorry for delay but I was on vacation...
> >
> > Somehow related issue was reported here [1]...
> >
> > On Fri, Sep 02, 2022 at 01:45:28PM +0800, Gary Lin via Grub-devel wrote:
> > > On Thu, Sep 01, 2022 at 06:44:24PM +0200, Marcel Langner via Grub-devel wrote:
> > > > Hi,
> > > > just subscribed coming from arch forum
> > > > (https://bbs.archlinux.org/viewtopic.php?id=279006) to report slower loading
> > > > of grub after commit 887f98f0d.
> > > > The additional delay is around 20s and happens right after I get the message
> > > > Slot 0 opened (as I have a luks encrypted partition) and after selecting a
> > > > menu entry.
> > > I also encountered a similar delay when backporting
> > > 887f98f0db4..1df2934822df to openSUSE grub2. The loading of the grub2
> > > menu with openSUSE theme was delayed around 2~3 seconds after applying
> > > the patch set. Without the patch set, the menu showed right after the
> > > "Welcome to Grub" message.
> > >
> > > > From what I have figured out already a new way of allocating memory more
> > > > dynamically was introduced.
> > > > So I played a bit with the code and figured out, that increasing the newly
> > > > introduced DEFAULT_HEAP_SIZE speeds up the boot process again, until it has
> > > > reached no noticeable change from before. At 2MB it was already faster
> > > > loading, at 4MB I could not see any difference from before the change
> > > > anymore.
> > > >
> > > For my case, I have to increase the default heap size to 8MB to eliminate
> > > the delay totally.
> > >
> > > > My guess is that the now additional calls to get the needed memory slows
> > > > down the process. Not all users that reported in the arch forum seem to be
> > > > impacted. I guess it depends on what modules they use and how much memory
> > > > internally is used depending on what is individually configured and how
> > > > (e.g. encryption, type of root fs...).
> > > >
> > > > I understood the former logic of allocation in a way that (if needed) either
> > > > a maximum 1.6GB of memory is allocated or 1/4 of the installed memory. For
> > > > my system the new code now starts at 1MB (instead of over 1GB) and needs to
> > > > work its way up.
> > > > This new way of allocating seems to try to not simply cancel if a hard coded
> > > > allocation value fails but starts at a very low minimum and tries until the
> > > > available system memory is really exhausted. So basically tries to also
> > > > support lower memory situations better but assuming a minimum of 1MB.
> > > > So far my understanding.
> > > >
> > > > Assuming my findings can be supported by you, maybe an adjusted allocation
> > > > scheme where 1/4 of the available memory can be used as the default and if
> > > > this is not 1MB one could still cancel and throw errors?
> > > >
> > > It sounds feasible to bring back the old heap size setting since the setting
> > > already works for years, and the extra memory demands can be covered by the
> > > new dynamic allocation patches.
> >
> > IMO it is an overkill. I think we should increase DEFAULT_HEAP_SIZE to
> > 32 MiB first as it was suggested by Daniel A. in the [1] thread. Or more
> > if needed. I would revert old behavior if increasing DEFAULT_HEAP_SIZE
> > does not work well.
> >
> 32 MiB sounds a good start. Besides the default heap size, I'm thinking
> about setting a minimal size, say 1 MiB, for dynamic allocation. For
> example, when the default heap is used up and the verifier is loading
> several small files, allocating a large enough chunk beforehand may
> reduce the frequency to go through the memory allocation path.

Make sense for me.

I did a bit deeper investigation and found out that latest Debian
testing kernel size is 7.3 MiB and the initrd with all drivers size is
43 MiB. If we assume we will use 32 MiB as DEFAULT_HEAP_SIZE then the
GRUB will need to call EFI alloc functions at least once. Potentially we
could increase initial size to, e.g., 64 MiB. However, I think we should
stay with 32 MiB to reduce minimal memory requirements to bare minimum
which does not impact performance.

Daniel

