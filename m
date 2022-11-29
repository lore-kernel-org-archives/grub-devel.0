Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1p012g-0008GH-N5
	for mharc-grub-devel@gnu.org; Tue, 29 Nov 2022 08:52:58 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1p012e-0008G5-R7
 for grub-devel@gnu.org; Tue, 29 Nov 2022 08:52:56 -0500
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1p012d-0000zv-Aq
 for grub-devel@gnu.org; Tue, 29 Nov 2022 08:52:56 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:45216 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2164094AbiK2Nwu (ORCPT <rfc822;grub-devel@gnu.org>);
 Tue, 29 Nov 2022 14:52:50 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Tue, 29 Nov 2022 14:52:48 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Ryan Cohen <rcohenprogramming@gmail.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH 0/2] Fix command line underflows and out-of-bounds write
Message-ID: <20221129135248.au5uguehvhfgrley@tomti.i.net-space.pl>
References: <20221126222252.764937-1-rcohenprogramming@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20221126222252.764937-1-rcohenprogramming@gmail.com>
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
X-List-Received-Date: Tue, 29 Nov 2022 13:52:57 -0000

On Sat, Nov 26, 2022 at 05:22:50PM -0500, Ryan Cohen wrote:
> Hello everyone,
>
> I was messing around in the GRUB command line and I found two related
> integer underflows that occur on all platforms. I also found an
> out-of-bounds write that occurs only on i386 systems using the VGA text
> terminal. This out-of-bounds write is caused by one of the underflows,
> but I've included 2 patches so that each bug is fixed.
>
> This is my first patch submission for GRUB, so please let me know if
> there is anything I should change or fix. I really appreciate feedback!
>
> Thanks to Daniel Kiper for helping me figure out the process of
> submitting a patch. :)
>
> Ryan Cohen (2):
>   vga_text: Prevent out-of-bounds writes to VGA text buffer
>   cmdline: Fix two related integer underflows

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com> for both patches...

Thank you for finding and fixing these issues!

Daniel

