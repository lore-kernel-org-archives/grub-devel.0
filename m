Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1qK0vO-0006RU-3B
	for mharc-grub-devel@gnu.org; Thu, 13 Jul 2023 14:20:22 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1qK0vN-0006RL-5Z
 for grub-devel@gnu.org; Thu, 13 Jul 2023 14:20:21 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1qK0vL-0005ZL-TP
 for grub-devel@gnu.org; Thu, 13 Jul 2023 14:20:20 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:34094 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2188902AbjGMSUS (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 13 Jul 2023 20:20:18 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 13 Jul 2023 20:20:16 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Glenn Washburn <development@efficientek.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH 0/4] More grub shell debugging
Message-ID: <20230713182016.k7uf572mt77rmak3@tomti.i.net-space.pl>
References: <cover.1689044372.git.development@efficientek.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <cover.1689044372.git.development@efficientek.com>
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
X-List-Received-Date: Thu, 13 Jul 2023 18:20:21 -0000

On Mon, Jul 10, 2023 at 10:01:15PM -0500, Glenn Washburn wrote:
> These are fairly trivial patches making it easier to turn on debugging
> when running tests.
>
> Glenn
>
> Glenn Washburn (4):
>   grub-shell: Add --verbose to mkrescue when $debug is greater than 2
>   grub-shell: Allow setting default timeout via
>     GRUB_SHELL_DEFAULT_TIMEOUT envvar
>   grub-shell: Allow setting the value of debug regardless of its
>     previous state
>   tests/util/grub-shell-luks-tester: Allow GRUB_SHELL_LUKS_DEFAULT_DEBUG
>     and GRUB_TEST_DEFAULT_DEBUG to specify the debug level to grub-shell

For all patches Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>...

Daniel

