Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1ntqZO-0007Hz-EU
	for mharc-grub-devel@gnu.org; Wed, 25 May 2022 08:56:58 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:46240)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1ntqZJ-0007G4-9j; Wed, 25 May 2022 08:56:53 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:40553)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1ntqZG-0002nD-LV; Wed, 25 May 2022 08:56:52 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:60596 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S1902113AbiEYM4k (ORCPT <rfc822;bug-hurd@gnu.org> + 1 other);
 Wed, 25 May 2022 14:56:40 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Wed, 25 May 2022 14:56:38 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: samuel.thibault@ens-lyon.org
Cc: grub-devel@gnu.org, bug-hurd@gnu.org
Subject: Re: [PATCH] hurd: Use part: qualifier
Message-ID: <20220525125638.es6qupxojtpy2yv6@tomti.i.net-space.pl>
References: <20220226115118.ndxy6wbjs35vfx32@begin>
 <20220517144345.svtim7s7ldnxane4@tomti.i.net-space.pl>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20220517144345.svtim7s7ldnxane4@tomti.i.net-space.pl>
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
X-List-Received-Date: Wed, 25 May 2022 12:56:53 -0000

On Tue, May 17, 2022 at 04:43:45PM +0200, Daniel Kiper wrote:
> On Sat, Feb 26, 2022 at 12:51:18PM +0100, Samuel Thibault wrote:
> > When using userland drivers such as rumpdisk, we'd rather make ext2fs use
> > parted-based libstore partitioning support. That can be used for kernelland
> > drivers as well, so we can just make grub always use the part: qualifier to
> > switch ext2fs to it.
> >
> > grub_util_find_hurd_root_device then has to understand this syntax and translate
> > it into the /dev/ entry name.
> >
> > Signed-off-by: Samuel Thibault <samuel.thibault@ens-lyon.org>
>
> Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Sadly this patch does not apply. I suppose it conflicts with "hurd:
Support device entries with @/dev/disk: qualifier" patch which I pushed
into master. If you want me to get this patch please rebase it on the
latest master and post on the grub-devel again.

Daniel

