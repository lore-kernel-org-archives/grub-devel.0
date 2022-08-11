Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1oMBPP-0000Ms-N7
	for mharc-grub-devel@gnu.org; Thu, 11 Aug 2022 12:51:47 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:37988)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1oMBPM-0000KD-Or
 for grub-devel@gnu.org; Thu, 11 Aug 2022 12:51:45 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:60991)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1oMBPL-0005Z0-27
 for grub-devel@gnu.org; Thu, 11 Aug 2022 12:51:44 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:42842 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2150636AbiHKQv2 (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 11 Aug 2022 18:51:28 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 11 Aug 2022 18:51:22 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Mauricio Faria de Oliveira <mfo@canonical.com>
Cc: grub-devel@gnu.org,
	Peter =?iso-8859-1?Q?Gro=DFe?= <pegro@friiks.de>
Subject: Re: [PATCH 0/2] templates/linux_xen: Properly handle multiple initrd
 files
Message-ID: <20220811165122.v2psa3kyabym7hy4@tomti.i.net-space.pl>
References: <20220808220425.2544313-1-mfo@canonical.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20220808220425.2544313-1-mfo@canonical.com>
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
X-List-Received-Date: Thu, 11 Aug 2022 16:51:45 -0000

On Mon, Aug 08, 2022 at 07:04:23PM -0300, Mauricio Faria de Oliveira wrote:
> The linux_xen template seems to be broken for multiple initrd files.
> Linux fails to boot when it needs a real initrd but early/microcode
> initrd(s) are found by grub-mkconfig.
>
> Patch 1 allows initrd(s) other than the first early/microcode initrd
> to be loaded at all, fixing an implementation error for multiboot[2].
>
> Patch 2 allows Linux to get the real initrd as initrd (vs. an early/
> microcode-only initrd), thus being able to boot if it needs a initrd.

In general patches LGTM. However, I would prefer to hear an opinion from Xen
folks too. So, please repost the patch set and add xen-devel@lists.xenproject.org
to the list of recipients.

Daniel

