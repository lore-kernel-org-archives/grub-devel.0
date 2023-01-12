Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1pFxCz-0007Nb-G0
	for mharc-grub-devel@gnu.org; Thu, 12 Jan 2023 08:01:32 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1pFxCh-0007HF-4q
 for grub-devel@gnu.org; Thu, 12 Jan 2023 08:01:14 -0500
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1pFxCf-0000K1-Dm
 for grub-devel@gnu.org; Thu, 12 Jan 2023 08:01:10 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:38614 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2161059AbjALNBG (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 12 Jan 2023 14:01:06 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 12 Jan 2023 14:01:04 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Benjamin Herrenschmidt <benh@kernel.crashing.org>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH 0/3] serial: Cleanup & fix port discovery
Message-ID: <20230112130104.ov7vd6pgxeeu63hn@tomti.i.net-space.pl>
References: <20221223014849.2112927-1-benh@kernel.crashing.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20221223014849.2112927-1-benh@kernel.crashing.org>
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
X-List-Received-Date: Thu, 12 Jan 2023 13:01:14 -0000

On Fri, Dec 23, 2022 at 12:48:46PM +1100, Benjamin Herrenschmidt wrote:
> This series cleans up a few things in serial port discovery
> and fixes detection of duplicates in some cases:
>
>  - Existing usage of memcmp to compare strings is replaces
>    with strncmp
>
>  - Don't lookup ports by name right after creating them,
>    just return the pointer instead.
>
>  - Move the detection of duplicates *into* the various port
>    creation functions. At this point, the various attributes
>    such as port number and address have been properly parsed
>    and there is no confusion between things like wether a
>    0x prefix is present or not for example, or wether hex
>    digits are upper or lower case.

For all the patches Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>...

Thank you for fixing the issues!

Daniel

PS I will add missing SOB on your behalf to the last patch. I hope this
   is not big deal...

