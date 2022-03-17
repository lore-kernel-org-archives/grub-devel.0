Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nUyh6-0000LE-Fj
	for mharc-grub-devel@gnu.org; Thu, 17 Mar 2022 18:34:08 -0400
Received: from eggs.gnu.org ([209.51.188.92]:52890)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1nUyh0-0000Jm-9W
 for grub-devel@gnu.org; Thu, 17 Mar 2022 18:34:05 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:60196)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1nUygu-0002nz-CS
 for grub-devel@gnu.org; Thu, 17 Mar 2022 18:33:59 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:36070 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2131381AbiCQWdo (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 17 Mar 2022 23:33:44 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 17 Mar 2022 23:33:42 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Robert LeBlanc <robert@leblancnet.us>
Cc: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: Comparable syslinux kernel command in GRUB2?
Message-ID: <20220317223342.dfwijrym5kkrpm4b@tomti.i.net-space.pl>
References: <CAANLjFoLRhicMd7+Q8u1XHJr70Po_RB4NwYPQEELDQBGAQJing@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAANLjFoLRhicMd7+Q8u1XHJr70Po_RB4NwYPQEELDQBGAQJing@mail.gmail.com>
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
X-List-Received-Date: Thu, 17 Mar 2022 22:34:06 -0000

Hi Robert,

First of all, sorry for late reply...

On Sun, Mar 13, 2022 at 10:17:34AM -0600, Robert LeBlanc wrote:
> I'm trying to convert a syslinux/isolinux config from the VMware ESXi installer
> ISO for PXE booting and I'm trying to figure out how the syslinux 'kernel'
> command translates to GRUB2. I've tried `linux` and `linux16`, but those don't
> work. I've found some examples of using `multiboot`, but that just hangs. I
> tried chainloading the ISO as well as the `syslinux_source` and
> `syslinux_configfile` (which is not the way I'd like to go in the end) but it
> also fails with a message "kernel without label" when I load the isolinux.bin
> file with syslinux_source.
>
> At this point I'm trying to understand how "kernel" in syslinux is able to load
> the ESXi kernel, but GRUB is not. This is the first thing that I can't get GRUB
> to do so I'm assuming it's an issue with me and I need more enlightenment. This
> is the ESXi 6.7 ISO that I'm working with.

Could you provide more info about the version of GRUB which you are
using and type of system on which you are trying to run it? Is it UEFI
or legacy BIOS machine?

Daniel

