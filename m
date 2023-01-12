Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1pFxJo-00027g-Rs
	for mharc-grub-devel@gnu.org; Thu, 12 Jan 2023 08:08:32 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1pFxJj-00020U-O3
 for grub-devel@gnu.org; Thu, 12 Jan 2023 08:08:30 -0500
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1pFxJc-00022w-9x
 for grub-devel@gnu.org; Thu, 12 Jan 2023 08:08:21 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:38652 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2170130AbjALNIQ (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 12 Jan 2023 14:08:16 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 12 Jan 2023 14:08:11 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Immolo <immoloism@googlemail.com>
Cc: grub-devel@gnu.org
Subject: Re: clang appends an extra string to Grub2 making it not work with
 MBR systems
Message-ID: <20230112130811.aycntxokenuoi224@tomti.i.net-space.pl>
References: <CAHfWF5=Y1e177DfkD4X2dmdynng=uigeFAxS=crsoJf5YDpk9w@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAHfWF5=Y1e177DfkD4X2dmdynng=uigeFAxS=crsoJf5YDpk9w@mail.gmail.com>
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
X-List-Received-Date: Thu, 12 Jan 2023 13:08:31 -0000

On Tue, Jan 03, 2023 at 01:15:46AM +0000, Immolo via Grub-devel wrote:
> Using Gentoo with clang on a MBR system I have come across an extra string the
> content /lib/ld-linux.so.2 is being added to /usr/lib/grub/i386-pc/diskboot.img
> and /usr/lib/grub/i386-pc/boot.img taking it over 512 bytes meaning it can't be
> used on a MBR system.
> You can use truncate to remove the extra string then it will install and boot
> correctly but I am highlighting this here in hopes of a better fix.
> Steps to reproduce in Gentoo:
>    1. Use a clang stage3 on a MBR system.
>    2. emerge -va sys-boot/grub
>    3. grub-install /dev/sda
> Error:
> Installing for i386-pc platform.
> grub-install: error: diskboot.img size must be 512 bytes.
> Workaround:
> 1. truncate -s 512 /usr/lib/grub/i386-pc/diskboot.img
> 2. truncate -s 512 /usr/lib/grub/i386-pc/boot.img
> 3. grub-install /dev/sda
> I'm not really sure what files I can attach to help debugging this one but if
> you can think of any please ask for them.

Could you provide us more information about your environment,
i.e. OS version, clang version, binutils version, etc.?

Daniel

