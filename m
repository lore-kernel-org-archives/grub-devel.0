Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lPpu0-0003UE-Ka
	for mharc-grub-devel@gnu.org; Fri, 26 Mar 2021 13:05:40 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:38364)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1lPptz-0003U6-5P
 for grub-devel@gnu.org; Fri, 26 Mar 2021 13:05:39 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:43815)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1lPptw-00053t-RI
 for grub-devel@gnu.org; Fri, 26 Mar 2021 13:05:38 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:54906 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S170146AbhCZRF0 (ORCPT <rfc822;grub-devel@gnu.org>);
 Fri, 26 Mar 2021 18:05:26 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Fri, 26 Mar 2021 18:05:22 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Aru Sahni <aru@arusahni.net>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH] Fix user-facing typo with an incorrect use of "it's"
Message-ID: <20210326170522.dea2tpl7cmheckdg@tomti.i.net-space.pl>
References: <fdfaa6c8-3090-44c9-9748-2d77f482e717@www.fastmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <fdfaa6c8-3090-44c9-9748-2d77f482e717@www.fastmail.com>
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
X-List-Received-Date: Fri, 26 Mar 2021 17:05:39 -0000

On Mon, Mar 22, 2021 at 09:30:40PM -0400, Aru Sahni wrote:
> This is my first attempted contribution to Grub. Please let me know if I need to
> make any revisions or updates.

Except commit message, which I will fix for you, patch LGTM. Thank you.

> This patch does the following:
>  - Since the possessive form of "it" is being used, the apostrophe must be
>    omitted.
>
> Signed-off-by: Aru Sahni <aru@arusahni.net>

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel

