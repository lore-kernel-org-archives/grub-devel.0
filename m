Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1odvkB-0005Hp-10
	for mharc-grub-devel@gnu.org; Thu, 29 Sep 2022 11:46:35 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:48038)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1odvk9-0005EE-Cp
 for grub-devel@gnu.org; Thu, 29 Sep 2022 11:46:33 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:51123)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1odvk7-0002rT-Vs
 for grub-devel@gnu.org; Thu, 29 Sep 2022 11:46:33 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:32892 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2155997AbiI2PqX (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 29 Sep 2022 17:46:23 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 29 Sep 2022 17:46:21 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Glenn Washburn <development@efficientek.com>
Cc: grub-devel@gnu.org, Li Gen <ligenlive@gmail.com>
Subject: Re: [PATCH] read: Fix overflow in grub_getline()
Message-ID: <20220929154621.zvh4nzrwlazz2kte@tomti.i.net-space.pl>
References: <20220826005909.360621-1-development@efficientek.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20220826005909.360621-1-development@efficientek.com>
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
X-List-Received-Date: Thu, 29 Sep 2022 15:46:33 -0000

On Thu, Aug 25, 2022 at 07:59:09PM -0500, Glenn Washburn wrote:
> From: Li Gen <ligenlive@gmail.com>
>
> Store returned value from grub_getkey() in int instead of char to
> prevent throwing away the extended bits. This was a problem because,
> for instance, the left arrow key press would return
> (GRUB_TERM_EXTENDED | 0x4b), which would have the GRUB_TERM_EXTENDED
> thrown away leaving 0x4b or 'K'. These extended keys should either
> work as intended or do nothing. This change has them do nothing, instead
> of inserting a key not pressed by the user.
>
> Signed-off-by: Li Gen <ligenlive@gmail.com>
> Signed-off-by: Glenn Washburn <development@efficientek.com>

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel

