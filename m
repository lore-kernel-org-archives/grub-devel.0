Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mhvAQ-0003hH-Lb
	for mharc-grub-devel@gnu.org; Tue, 02 Nov 2021 10:53:38 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:56856)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1mhvAO-0003ae-Sy
 for grub-devel@gnu.org; Tue, 02 Nov 2021 10:53:36 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:35842)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1mhvAN-0002aV-Ad
 for grub-devel@gnu.org; Tue, 02 Nov 2021 10:53:36 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:55158 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2119692AbhKBOxM (ORCPT <rfc822;grub-devel@gnu.org>);
 Tue, 2 Nov 2021 15:53:12 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Tue, 2 Nov 2021 15:53:07 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: dsterba@suse.cz, Qu Wenruo <wqu@suse.com>, grub-devel@gnu.org,
 linux-btrfs@vger.kernel.org
Subject: Re: [PATCH] fs/btrfs: Make extent item iteration to handle gaps
Message-ID: <20211102145307.ozgcgijs65wef63v@tomti.i.net-space.pl>
References: <20211016014049.201556-1-wqu@suse.com>
 <3845c0be-6ed8-171e-67c2-92a6f80a60cd@suse.com>
 <20211029125229.GY20319@twin.jikos.cz>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20211029125229.GY20319@twin.jikos.cz>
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
X-List-Received-Date: Tue, 02 Nov 2021 14:53:37 -0000

On Fri, Oct 29, 2021 at 02:52:29PM +0200, David Sterba wrote:
> On Thu, Oct 28, 2021 at 03:36:10PM +0800, Qu Wenruo wrote:
> > Gentle ping?
> >
> > Without this patch, the new mkfs.btrfs NO_HOLES feature would break any
> > kernel/initramfs with hole in it.
>
> Just to clarify, it's not a new feature, it's been out for a long time
> (since 3.14).  The new thing is that it's going to be enabled by default
> so the potential impact would be higher.

I will take a look at this patch probably next week.

Daniel

