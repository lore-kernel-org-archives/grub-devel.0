Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1kXW7D-0008LQ-06
	for mharc-grub-devel@gnu.org; Tue, 27 Oct 2020 17:02:47 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:41730)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1kXW7A-0008Ki-Dc
 for grub-devel@gnu.org; Tue, 27 Oct 2020 17:02:44 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:58172)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1kXW77-0001AW-IE
 for grub-devel@gnu.org; Tue, 27 Oct 2020 17:02:44 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:57930 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S1967105AbgJ0VCi (ORCPT <rfc822;grub-devel@gnu.org>);
 Tue, 27 Oct 2020 22:02:38 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Tue, 27 Oct 2020 22:02:36 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Daniel Axtens <dja@axtens.net>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH] lzma: fix compilation error under clang-10
Message-ID: <20201027210236.4yflhpez6bajrexg@tomti.i.net-space.pl>
References: <20200720070749.1871045-1-dja@axtens.net>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20200720070749.1871045-1-dja@axtens.net>
User-Agent: NeoMutt/20170113 (1.7.2)
Received-SPF: pass client-ip=84.10.22.86; envelope-from=dkiper@net-space.pl;
 helo=dibed.net-space.pl
X-detected-operating-system: by eggs.gnu.org: First seen = 2020/10/27 14:03:44
X-ACL-Warn: Detected OS   = Linux 2.2.x-3.x [generic] [fuzzy]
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
X-List-Received-Date: Tue, 27 Oct 2020 21:02:44 -0000

On Mon, Jul 20, 2020 at 05:07:49PM +1000, Daniel Axtens wrote:
> Compiling under clang-10 gives:
>
> grub-core/lib/LzmaEnc.c:1362:9: error: misleading indentation; statement is not part of the previous 'if' [-Werror,-Wmisleading-indentation]
>         {
>         ^
> grub-core/lib/LzmaEnc.c:1358:7: note: previous statement is here
>       if (repIndex == 0)
>       ^
> 1 error generated.
>
> It's not really that unclear in context: there's a commented-out
> if-statement. But tweak the alignment anyway so that clang is happy.
>
> Signed-off-by: Daniel Axtens <dja@axtens.net>

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel

