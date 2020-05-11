Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jY9TC-0003ww-6X
	for mharc-grub-devel@gnu.org; Mon, 11 May 2020 10:31:50 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:59298)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1jY9TB-0003wi-3f
 for grub-devel@gnu.org; Mon, 11 May 2020 10:31:49 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:35647)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1jY9TA-0002JR-2V
 for grub-devel@gnu.org; Mon, 11 May 2020 10:31:48 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:50552 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S140835AbgEKObo (ORCPT <rfc822;grub-devel@gnu.org>);
 Mon, 11 May 2020 16:31:44 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Mon, 11 May 2020 16:31:42 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Hans Ulrich Niedermann <hun@n-dimensional.de>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH v4 0/6] gitignore: Clean up most of the gitignore mess
Message-ID: <20200511143142.af4ka6fl3uwktlhc@tomti.i.net-space.pl>
References: <20200507213320.335760-1-hun@n-dimensional.de>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20200507213320.335760-1-hun@n-dimensional.de>
User-Agent: NeoMutt/20170113 (1.7.2)
Received-SPF: pass client-ip=84.10.22.86; envelope-from=dkiper@net-space.pl;
 helo=dibed.net-space.pl
X-detected-operating-system: by eggs.gnu.org: First seen = 2020/05/11 10:23:59
X-ACL-Warn: Detected OS   = Linux 2.2.x-3.x [generic] [fuzzy]
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9,
 SPF_PASS=-0.001 autolearn=_AUTOLEARN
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
X-List-Received-Date: Mon, 11 May 2020 14:31:49 -0000

On Thu, May 07, 2020 at 11:33:14PM +0200, Hans Ulrich Niedermann wrote:
> This cleans up most of the gitignore mess according to Daniel Kiper's
> suggestions:
>
>   1. Consistently add leading slash to all patterns matching relative
>      to .gitignore
>   2. Group patterns matching everywhere in the subtree and patterns
>      matching relative to .gitignore
>   3. Sort both pattern groups alphabetically
>   4. Add trailing slashes to patterns matching directories
>   5. Add leading slash where it has been forgotten
>   6. Add a few patterns matching files which have been forgotten
>
> Some of the remaining non-slash patterns (i.e. those matching anywhere
> in the directory tree) might work with a leading slash, but I could
> not research all of them (especially for old code and optionally built
> files), so I have left those for now.
>
> This is a revised version v4 of the older patchset v3 which achieves
> the very same resulting tree, but without first introducing and then
> fixing a wrong sorting order for the ".deps*/" patterns.

LGTM, I will take this patchset this week.

Daniel

