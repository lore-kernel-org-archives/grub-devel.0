Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1pSJCI-0004iK-7P
	for mharc-grub-devel@gnu.org; Wed, 15 Feb 2023 09:55:50 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1pSJC9-0004hl-Uq
 for grub-devel@gnu.org; Wed, 15 Feb 2023 09:55:41 -0500
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1pSJC8-0006gC-8G
 for grub-devel@gnu.org; Wed, 15 Feb 2023 09:55:41 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:42214 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2176743AbjBOOza (ORCPT <rfc822;grub-devel@gnu.org>);
 Wed, 15 Feb 2023 15:55:30 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Wed, 15 Feb 2023 15:55:28 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Benjamin Herrenschmidt <benh@kernel.crashing.org>
Cc: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: Incorrect comment in disk.h (and bigger cache) ?
Message-ID: <20230215145528.f5n6pdkxj3aps34z@tomti.i.net-space.pl>
References: <37de5ef449072815c134b7bbb6349d6e225eb058.camel@kernel.crashing.org>
 <52405c34-46b7-40fb-6725-9270109cadac@ionic.de>
 <e875bd3b616dea562bf0bf44f77ccb4d0f983754.camel@kernel.crashing.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <e875bd3b616dea562bf0bf44f77ccb4d0f983754.camel@kernel.crashing.org>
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
X-List-Received-Date: Wed, 15 Feb 2023 14:55:45 -0000

On Tue, Feb 14, 2023 at 11:09:48AM +1100, Benjamin Herrenschmidt wrote:
> On Thu, 2023-02-09 at 01:24 +0100, Mihai Moldovan wrote:
> > > I'm tempted to increase this to speed things up on UEFI especially,
> > > either
> > > that or maybe changing grub_fshelp_read_file() so that get_block
> > > can
> > > optionally return a count of contiguous blocks so we can issue
> > > larger
> > > requests ?
> >
> > Is that really necessary? Note that this is also used for legacy
> > MBR/BIOS
> > systems and I faintly remember places using that, which may do so in
> > a fixed
> > way, so I advise to check it well if you really intend to change it.
> >
> That's ok as the MBS/BIOS bits will impose limits at other levels.
>
> The reason I want larger IOs is that it will help with cloud setups
> where the EFI "disk" is actually  some kind of networked storage. We
> are chasing milliseconds in instance launch times :-)
>
> Anyways, I think the "right" approach is to make get_blocks() called
> by grub_fshelp_read_file() optionally return the number of contiguous
> blocks, so we can chose to do larger chunks.

It seems to me that this approach or something similar will be better
than just increasing disk cache size.

> I'll look into it if/when I have time.

Cool! Thanks!

Daniel

