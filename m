Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nz09Q-0004S8-IW
	for mharc-grub-devel@gnu.org; Wed, 08 Jun 2022 14:11:28 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:53952)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1nz09P-0004Qj-8F
 for grub-devel@gnu.org; Wed, 08 Jun 2022 14:11:27 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:41776)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1nz09N-00043D-TF
 for grub-devel@gnu.org; Wed, 08 Jun 2022 14:11:26 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:37752 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2097517AbiFHSK2 (ORCPT <rfc822;grub-devel@gnu.org>);
 Wed, 8 Jun 2022 20:10:28 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Wed, 8 Jun 2022 20:10:26 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Cc: grub-devel <grub-devel@gnu.org>
Subject: Re: [RFC PATCH v3 1/5] grub-mkconfig linux: Fix quadratic algorithm
 for sorting menu items
Message-ID: <20220608181026.6yxi56qxqs3n3gm7@tomti.i.net-space.pl>
References: <20220520143741.217690-1-mathieu.desnoyers@efficios.com>
 <20220520143741.217690-2-mathieu.desnoyers@efficios.com>
 <20220526151345.wvmto4tmgjzlym4s@tomti.i.net-space.pl>
 <1783848152.3008.1653590081863.JavaMail.zimbra@efficios.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <1783848152.3008.1653590081863.JavaMail.zimbra@efficios.com>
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
X-List-Received-Date: Wed, 08 Jun 2022 18:11:27 -0000

On Thu, May 26, 2022 at 02:34:41PM -0400, Mathieu Desnoyers wrote:
> ----- On May 26, 2022, at 11:13 AM, Daniel Kiper dkiper@net-space.pl wrote:
> > On Fri, May 20, 2022 at 10:37:37AM -0400, Mathieu Desnoyers wrote:

[...]

> > Please hold on with rebase. I am going to push one more patch before
> > your patch series which may potentially conflict with your changes.
>
> OK.
>
> > I will drop you a line when you can do it.
>
> Allright, I'll wait for you to reach out before sending the rebased final
> non-RFC series.

You can go ahead and rebase.

Thanks,

Daniel

