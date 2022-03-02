Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nPSPT-0008Cb-Va
	for mharc-grub-devel@gnu.org; Wed, 02 Mar 2022 12:05:08 -0500
Received: from eggs.gnu.org ([209.51.188.92]:41836)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1nPSPT-0008Bk-2j
 for grub-devel@gnu.org; Wed, 02 Mar 2022 12:05:07 -0500
Received: from dibed.net-space.pl ([84.10.22.86]:43217)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1nPSPR-0003EB-K5
 for grub-devel@gnu.org; Wed, 02 Mar 2022 12:05:06 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:43000 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S1969080AbiCBRFD (ORCPT <rfc822;grub-devel@gnu.org>);
 Wed, 2 Mar 2022 18:05:03 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Wed, 2 Mar 2022 18:05:00 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Robbie Harwood <rharwood@redhat.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH v6 5/5] Update gnulib version and drop most gnulib patches
Message-ID: <20220302170500.qpwbjqa6rprvbjkr@tomti.i.net-space.pl>
References: <20220224183720.1016021-1-rharwood@redhat.com>
 <20220224183720.1016021-6-rharwood@redhat.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20220224183720.1016021-6-rharwood@redhat.com>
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
X-List-Received-Date: Wed, 02 Mar 2022 17:05:07 -0000

On Thu, Feb 24, 2022 at 01:37:20PM -0500, Robbie Harwood wrote:
> In addition to the changes carried in our gnulib patches, several
> Coverity and code hygiene fixes that were previously downstream are also
> included in this 3-year gnulib increment.
>
> Unfortunately, fix-width.patch is retained.
>
> Bump minimum autoconf version from 2.63 to 2.64 and automake from 1.11
> to 1.14, as required by gnulib.
>
> Sync bootstrap script itself with gnulib.
>
> Update regexp module for new dynarray dependency.
>
> Fix various new warnings.

I would prefer if you fix these warnings in separate patch.

Daniel

