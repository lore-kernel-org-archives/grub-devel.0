Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mb5UJ-0000J6-12
	for mharc-grub-devel@gnu.org; Thu, 14 Oct 2021 14:29:55 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:33752)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1mb5UH-0000Il-3p
 for grub-devel@gnu.org; Thu, 14 Oct 2021 14:29:53 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:39883)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1mb5UF-0008Kj-5b
 for grub-devel@gnu.org; Thu, 14 Oct 2021 14:29:52 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:36530 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2098892AbhJNS3s (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 14 Oct 2021 20:29:48 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 14 Oct 2021 20:29:43 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Kees Cook <kees@outflux.net>
Cc: Kees Cook <kees@ubuntu.com>, Petr Vorel <pvorel@suse.cz>,
 grub-devel@gnu.org
Subject: Re: [PATCH v2] osdep/linux: Fix md array device enumeration
Message-ID: <20211014182943.dlcyotn6hof36hd3@tomti.i.net-space.pl>
References: <20211007233316.2320903-1-kees@ubuntu.com>
 <20211011150218.szbttrqnevxeulzu@tomti.i.net-space.pl>
 <EE9CF214-2356-4B7A-87C4-5CC86887FDD9@outflux.net>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <EE9CF214-2356-4B7A-87C4-5CC86887FDD9@outflux.net>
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
X-List-Received-Date: Thu, 14 Oct 2021 18:29:53 -0000

On Wed, Oct 13, 2021 at 06:21:26PM -0700, Kees Cook wrote:
> On October 11, 2021 8:02:18 AM PDT, Daniel Kiper <dkiper@net-space.pl> wrote:
> >On Thu, Oct 07, 2021 at 04:33:16PM -0700, Kees Cook wrote:
> >> GET_ARRAY_INFO's info.nr_disks does not map to GET_DISK_INFO's
> >> disk.number, which is an internal kernel index. If an array has had drives
> >> added, removed, etc, there may be gaps in GET_DISK_INFO's results. But
> >> since the consumer of devicelist cannot tolerate gaps (it expects to walk
> >> a NULL-terminated list of device name strings), the devicelist index (j)
> >> must be tracked separately from the disk.number index (i).
> >>
> >> As part of this, since grub wants to only examine active (i.e. present
> >> and non-failed) disks, the count of remaining disks (remaining) must be
> >> tracked separately from the devicelist index (j).
> >>
> >> Fixes: 49de079bbe1c ("... (grub_util_raid_getmembers): Handle "removed" disks")
> >> Fixes: 2b00217369ac ("... Added support for RAID and LVM")
> >> Fixes: https://bugs.launchpad.net/ubuntu/+source/grub2/+bug/1912043
> >> Fixes: https://savannah.gnu.org/bugs/index.php?59887
> >>
> >> Signed-off-by: Kees Cook <kees@ubuntu.com>
> >> Reviewed-by: Petr Vorel <pvorel@suse.cz>
> >
> >You forgot to add a word about empty line change. I will do it for you.
>
> Ah! Sorry, I had misunderstood what you'd asked for there.
>
> >So, Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>...
>
> Thanks!
>
> >Thanks for fixing this.
>
> You're welcome. :) Who can commit this? (I don't have access.)

I have just committed this together with the other patches...

Daniel

