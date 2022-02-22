Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nMYgQ-0008IW-OC
	for mharc-grub-devel@gnu.org; Tue, 22 Feb 2022 12:10:38 -0500
Received: from eggs.gnu.org ([209.51.188.92]:54436)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1nMYgP-0008EW-1k
 for grub-devel@gnu.org; Tue, 22 Feb 2022 12:10:37 -0500
Received: from dibed.net-space.pl ([84.10.22.86]:34903)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1nMYgN-00061Y-FV
 for grub-devel@gnu.org; Tue, 22 Feb 2022 12:10:36 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:58486 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2130790AbiBVRKE (ORCPT <rfc822;grub-devel@gnu.org>);
 Tue, 22 Feb 2022 18:10:04 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Tue, 22 Feb 2022 18:09:42 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Peter Levine <plevine457@gmail.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH] 30_os-prober: Properly handle multiple initrd paths
Message-ID: <20220222170942.f7anipcijm77afny@tomti.i.net-space.pl>
References: <20211222044745.883067-1-plevine457@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20211222044745.883067-1-plevine457@gmail.com>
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
X-List-Received-Date: Tue, 22 Feb 2022 17:10:37 -0000

On Tue, Dec 21, 2021 at 11:47:45PM -0500, Peter Levine wrote:
> os-prober now effectively handles multiple paths passed to initrd, but
> grub-mkconfig still truncates off any subsequent space-delimited paths.
>
> Support proper parsing of space-delimited initrd paths passed from
> os-prober for distributions, like Manjaro, that require it.
>
> Closes 47681

This looks like a random number. Could you send me link to the bug?

And it should be:

Fixes: ...

... instead of Closes...

> Signed-off-by: Peter Levine <plevine457@gmail.com>

Otherwise Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>...

Daniel

