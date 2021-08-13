Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mEdzm-0008U0-If
	for mharc-grub-devel@gnu.org; Fri, 13 Aug 2021 16:41:38 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:33052)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1mEdzj-0008S8-Ua
 for grub-devel@gnu.org; Fri, 13 Aug 2021 16:41:36 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:50744)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1mEdzi-0005a1-FY
 for grub-devel@gnu.org; Fri, 13 Aug 2021 16:41:35 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:41542 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2099698AbhHMUl3 (ORCPT <rfc822;grub-devel@gnu.org>);
 Fri, 13 Aug 2021 22:41:29 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Fri, 13 Aug 2021 22:41:27 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Wouter van Kesteren <woutershep@gmail.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH] commands/setpci: honor write mask argument
Message-ID: <20210813204127.6yc72humcmb7bsvg@tomti.i.net-space.pl>
References: <20210812145613.2474649-1-woutershep@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20210812145613.2474649-1-woutershep@gmail.com>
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
X-List-Received-Date: Fri, 13 Aug 2021 20:41:36 -0000

On Thu, Aug 12, 2021 at 04:56:13PM +0200, Wouter van Kesteren wrote:
> In the case that one passes a write mask with :
> the write_mask is obtained from grub_strtoul and then
> promptly overwritten by 0xffffffff three lines later.
>
> This appears to have been so since the initial version of setpci in 2009.
> I'm suprised no one else has hit this issue in the past 12 years...

May I add "Signed-off-by: Wouter van Kesteren <woutershep@gmail.com>" to
this patch?

Otherwise Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel

