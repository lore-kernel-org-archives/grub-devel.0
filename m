Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1ogQn6-0002Hh-Tf
	for mharc-grub-devel@gnu.org; Thu, 06 Oct 2022 09:19:56 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:59118)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1ogQn6-0002FI-1T
 for grub-devel@gnu.org; Thu, 06 Oct 2022 09:19:56 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:35724)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1ogQn4-0002Dt-6N
 for grub-devel@gnu.org; Thu, 06 Oct 2022 09:19:55 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:60462 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2157398AbiJFNTv (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 6 Oct 2022 15:19:51 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 6 Oct 2022 15:19:48 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Robbie Harwood <rharwood@redhat.com>
Cc: grub-devel@gnu.org, Peter Jones <pjones@redhat.com>
Subject: Re: [PATCH v5 1/1] grub-module-verifierxx.c: enable running
 standalone checkers
Message-ID: <20221006131948.rrvuj2zulco7s22t@tomti.i.net-space.pl>
References: <20221005134837.3840-1-rharwood@redhat.com>
 <20221005134837.3840-2-rharwood@redhat.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20221005134837.3840-2-rharwood@redhat.com>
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
X-List-Received-Date: Thu, 06 Oct 2022 13:19:56 -0000

On Wed, Oct 05, 2022 at 09:48:37AM -0400, Robbie Harwood wrote:
> From: Peter Jones <pjones@redhat.com>
>
> Allow treating grub-module-verifierxx.c as a file you can build directly
> so syntax checkers like vim's "syntastic" plugin, which uses "gcc -x c
> -fsyntax-only" to build it, will work.
>
> One still has to do whatever setup is required to make it pick the right
> include dirs, which -I options we use, etc., but this makes it so you
> can do the checking on the file you're editing, rather than on a
> different file.
>
> Signed-off-by: Peter Jones <pjones@redhat.com>
> Signed-off-by: Robbie Harwood <rharwood@redhat.com>

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel

