Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lFjAK-00005K-39
	for mharc-grub-devel@gnu.org; Fri, 26 Feb 2021 14:52:45 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:43430)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1lFjAH-000054-Lo
 for grub-devel@gnu.org; Fri, 26 Feb 2021 14:52:41 -0500
Received: from dibed.net-space.pl ([84.10.22.86]:43136)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1lFjAF-00049U-4z
 for grub-devel@gnu.org; Fri, 26 Feb 2021 14:52:41 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:58980 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2088966AbhBZTwc (ORCPT <rfc822;grub-devel@gnu.org>);
 Fri, 26 Feb 2021 20:52:32 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Fri, 26 Feb 2021 20:52:30 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Derek Foreman <derek@endlessos.org>
Cc: grub-devel@gnu.org, linux@endlessos.org
Subject: Re: [PATCH] commands/file: Fix array/enum desync
Message-ID: <20210226195230.f6em5gffqb35tf2w@tomti.i.net-space.pl>
References: <20210226180507.395780-1-derek@endlessos.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20210226180507.395780-1-derek@endlessos.org>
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
X-List-Received-Date: Fri, 26 Feb 2021 19:52:41 -0000

On Fri, Feb 26, 2021 at 12:05:07PM -0600, Derek Foreman wrote:
> commit f1957dc8a3347278a095bc8f44197662559a8ba3 added two entries to the
> options array, but only 1 entry to the enum. This resulted in everything
> after the insertion point being off by one.
>
> This broke at least the 'file --is-hibernated-hiberfil' command.
>
> Bring the two back in sync by splitting the RISCV enum entry into two,
> as is done for other architectures.
>
> Signed-off-by: Derek Foreman <derek@endlessos.org>

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel

