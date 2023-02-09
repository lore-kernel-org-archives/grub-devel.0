Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1pQ7gW-0002q8-Ov
	for mharc-grub-devel@gnu.org; Thu, 09 Feb 2023 09:14:00 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1pQ7gV-0002np-7B
 for grub-devel@gnu.org; Thu, 09 Feb 2023 09:13:59 -0500
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1pQ7gT-0000z1-Dn
 for grub-devel@gnu.org; Thu, 09 Feb 2023 09:13:58 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:34954 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2174556AbjBIONx (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 9 Feb 2023 15:13:53 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 9 Feb 2023 15:13:51 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Mihai Moldovan <ionic@ionic.de>, benh@kernel.crashing.org
Cc: grub-devel@gnu.org
Subject: Re: Incorrect comment in disk.h (and bigger cache) ?
Message-ID: <20230209141351.z7jvxqb5uv44usdk@tomti.i.net-space.pl>
References: <37de5ef449072815c134b7bbb6349d6e225eb058.camel@kernel.crashing.org>
 <52405c34-46b7-40fb-6725-9270109cadac@ionic.de>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <52405c34-46b7-40fb-6725-9270109cadac@ionic.de>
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
X-List-Received-Date: Thu, 09 Feb 2023 14:13:59 -0000

On Thu, Feb 09, 2023 at 01:24:52AM +0100, Mihai Moldovan wrote:
> * On 2/9/23 01:05, Benjamin Herrenschmidt wrote:
> > Stumbled upon this:
> >
> > /* The size of a disk cache in 512B units. Must be at least as big as the
> >    largest supported sector size, currently 16K.  */
> > #define GRUB_DISK_CACHE_BITS	6
> > #define GRUB_DISK_CACHE_SIZE	(1 << GRUB_DISK_CACHE_BITS)
> >
> > It's me or somebody had a bad day with math ? :-) It's 32K no ?
>
> I believe that you merely misinterpreted the comment, though it would be good to
> clarify it. The largest currently supported sector size seems to be 16 KByte,
> not the cache size. This said, the comment might also be out of date, not sure
> if the sector size is actually still limited any longer. biosdisk for instance
> should give hints to that (although, naturally, that is not the only place where
> this is used).

After looking at this once again I agree with Mihai. Though I am not
native speaker. So, you have to take it with a grain of salt... :-)
Anyway, I think the comment should be clarified...

> > I'm tempted to increase this to speed things up on UEFI especially, either
> > that or maybe changing grub_fshelp_read_file() so that get_block can
> > optionally return a count of contiguous blocks so we can issue larger
> > requests ?
>
> Is that really necessary? Note that this is also used for legacy MBR/BIOS
> systems and I faintly remember places using that, which may do so in a fixed
> way, so I advise to check it well if you really intend to change it.

I concur. I think I would do this only for UEFI systems first. If at all
we need to increase this value. How often the GRUB reads the same files
from the disk? Did you notice faster loads/boots when you increase the
disk cache size?

Daniel

