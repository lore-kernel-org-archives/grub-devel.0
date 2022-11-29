Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1p01Z1-0001j7-Kn
	for mharc-grub-devel@gnu.org; Tue, 29 Nov 2022 09:26:23 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1p01Z0-0001iJ-25
 for grub-devel@gnu.org; Tue, 29 Nov 2022 09:26:22 -0500
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1p01Yx-0006xo-4x
 for grub-devel@gnu.org; Tue, 29 Nov 2022 09:26:21 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:45302 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2164094AbiK2O0L (ORCPT <rfc822;grub-devel@gnu.org>);
 Tue, 29 Nov 2022 15:26:11 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Tue, 29 Nov 2022 15:26:07 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Thomas Schmitt <scdbackup@gmx.net>, fengtao40@huawei.com
Cc: grub-devel@gnu.org, yanan@huawei.com
Subject: Re: Possible memory fault in fs/iso9660 (correction)
Message-ID: <20221129142607.h3pz24b2rxuyooss@tomti.i.net-space.pl>
References: <20221124131740.mioaqoewv6gnag5i@tomti.i.net-space.pl>
 <29109400204265589390@scdbackup.webframe.org>
 <3ad04de3-aece-fa0a-278f-cf30210722b4@huawei.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <3ad04de3-aece-fa0a-278f-cf30210722b4@huawei.com>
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
X-List-Received-Date: Tue, 29 Nov 2022 14:26:22 -0000

On Tue, Nov 29, 2022 at 05:32:56PM +0800, Fengtao (fengtao, Euler) via Grub-devel wrote:
> Hi, Thomas
> Sorry for the delay, I am also not familiar with ISO format.
> But, i have check the cdrkit src-code[1] and syslinux src-code[2]
>
> I think:
> 	(char *) entry < (char *) sua + sua_size - 3 && entry->len > 0
> is ok, or:
> 	(char *) entry <= (char *) sua + sua_size - 4 && entry->len > 0
>
> [1]:https://github.com/Distrotech/cdrkit/blob/distrortech-cdrkit/genisoimage/diag/isoinfo.c#L373
> [2]:https://github.com/geneC/syslinux/blob/master/core/fs/iso9660/susp_rr.c#L145

I think you are right...

> On 2022/11/24 23:16, Thomas Schmitt wrote:
> > Hi,
> >
> > (Again i Cc t.feng in the hope that the review is not finished yet. :))
> >
> > Daniel Kiper wrote:
> >> I am not an ISO format expert but your thinking LGTM.
> >
> > So you agree that "3" is really the right number if any remaining bytes
> > fewer than 4 shall be ignored ?
> > (I don't trust myself, although i made an example with finger counting.)
> >
> >
> >> could you send a patch fixing this issue?
> >
> > This should be possible. But how to test ?
> >
> > Normal ISOs made with GNU/Linux will cause (entry == sua + sua_size) at
> > the end of the SUSP data. So provoking the problem and checking whether
> > it is solved will need a hacked ISO.
> > I will think about creating such an ISO by help of xorriso and dd.

Yeah, that would be perfect...

> > While exploring the SUSP/RRIP entry types which are interpreted by GRUB,
> > i got to more credulence towards the ISO producer.
> > E.g. in grub-core/fs/iso9660.c line 404 ff.
> >
> >       /* The 2nd data byte stored how many bytes are skipped every time
> > 	 to get to the SUA (System Usage Area).  */
> >       data->susp_skip = entry->data[2];
> >
> > This is a memory fault if (sua_size < 7). I see no check between
> >   sua = grub_malloc (sua_size);
> > and the read access to entry->data[2].
> >
> > Another example:
> > grub_iso9660_susp_iterate() calls its parameter hook() without checking
> > that the alleged entry size is within the range of sua_size. The hook()
> > function does not get sua_size to check on its own.

Huh! Could you fix these issues too?

> > In general:
> > How mistrusting should GRUB be towards the bytes in the filesystem ?

I think as little as possible. Especially if incorrect values may lead
to OOB writes...

Daniel

