Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1oyFMw-0007hA-3o
	for mharc-grub-devel@gnu.org; Thu, 24 Nov 2022 11:46:34 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1oyFMs-0007gq-BN
 for grub-devel@gnu.org; Thu, 24 Nov 2022 11:46:31 -0500
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1oyFMq-00028y-Ne
 for grub-devel@gnu.org; Thu, 24 Nov 2022 11:46:29 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:59952 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2166752AbiKXQqY (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 24 Nov 2022 17:46:24 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 24 Nov 2022 17:46:21 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Ismael Luceno <iluceno@suse.de>
Cc: grub-devel@gnu.org
Subject: Re: [RESEND PATCH] templates: Set defaults using var substitution
Message-ID: <20221124164621.4jolptx5fgy53ybt@tomti.i.net-space.pl>
References: <20220824133607.13568-1-iluceno@suse.de>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20220824133607.13568-1-iluceno@suse.de>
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
X-List-Received-Date: Thu, 24 Nov 2022 16:46:31 -0000

On Wed, Aug 24, 2022 at 03:36:07PM +0200, Ismael Luceno wrote:
> Signed-off-by: Ismael Luceno <iluceno@suse.de>

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel

