Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jKS5R-0002Ki-Ud
	for mharc-grub-devel@gnu.org; Fri, 03 Apr 2020 15:34:41 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:37327)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <dkiper@net-space.pl>) id 1jKS5Q-0002Ka-1I
 for grub-devel@gnu.org; Fri, 03 Apr 2020 15:34:40 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <dkiper@net-space.pl>) id 1jKS5P-0005Le-1C
 for grub-devel@gnu.org; Fri, 03 Apr 2020 15:34:39 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:50239)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
 (Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1jKS5O-0005GX-MG
 for grub-devel@gnu.org; Fri, 03 Apr 2020 15:34:38 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:46224 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S1945002AbgDCTeg (ORCPT <rfc822;grub-devel@gnu.org>);
 Fri, 3 Apr 2020 21:34:36 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Fri, 3 Apr 2020 21:34:34 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Javier Martinez Canillas <javierm@redhat.com>
Cc: grub-devel@gnu.org, Daniel Kiper <daniel.kiper@oracle.com>,
 Hans de Goede <hdegoede@redhat.com>,
 "Patch-cc: Peter Jones" <pjones@redhat.com>,
 Steve Langasek <steve.langasek@ubuntu.com>
Subject: Re: [PATCH 00/10] Another set of patches from Fedora
Message-ID: <20200403193434.floqlvzlnalfuae6@tomti.i.net-space.pl>
References: <20200313190642.822157-1-javierm@redhat.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20200313190642.822157-1-javierm@redhat.com>
User-Agent: NeoMutt/20170113 (1.7.2)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
 [fuzzy]
X-Received-From: 84.10.22.86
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
X-List-Received-Date: Fri, 03 Apr 2020 19:34:41 -0000

On Fri, Mar 13, 2020 at 08:06:32PM +0100, Javier Martinez Canillas wrote:
> Hello,
>
> This is another set of somewhat small patches that we have been carrying in the
> Fedora package. I found that some of them have already been posted to the list,
> so for those patches I tried to address the issues pointed out in that version.
>
> I'm including all patches in the same set because I think that will make review
> easier but I can split in smaller patch series if that is preferred.
>
> Best regards,
> Javier
>
>
> Hans de Goede (5):
>   efi/console: Do not set text-mode until we actually need it
>   efi/console: Add grub_console_read_key_stroke() helper function
>   efi/console: Implement getkeystatus() support
>   kern/term: Make grub_getkeystatus helper funtion available everywhere
>   kern/term: Accept ESC, F4 and holding SHIFT as user interrupt keys
>
> Javier Martinez Canillas (1):
>   efi/console: Move grub_console_set{colorstate,cursor} higher in the
>     file

I think these patches should form one patchset.

> Peter Jones (3):
>   i386: Make pmtimer tsc calibration not take 51 seconds to fail
>   kern: Make it possible to subtract conditions from debug=
>   module-verifier: make it possible to run checkers on
>     grub-module-verifierxx.c
>
> Steve Langasek (1):
>   templates: Output a menu entry for firmware setup on UEFI FastBoot
>     systems

These should be posted separately, not in patchset...

Please take into account my comments and repost the patches. I am still
considering all of them as 2.06 material.

Daniel

