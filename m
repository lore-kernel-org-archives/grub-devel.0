Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1iEsp8-0005ow-7M
	for mharc-grub-devel@gnu.org; Mon, 30 Sep 2019 06:22:34 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:42646)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <dkiper@net-space.pl>) id 1iEsp5-0005mh-Go
 for grub-devel@gnu.org; Mon, 30 Sep 2019 06:22:32 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <dkiper@net-space.pl>) id 1iEsp4-0002Jf-Is
 for grub-devel@gnu.org; Mon, 30 Sep 2019 06:22:31 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:42112)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
 (Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1iEsp4-0002Iz-8O
 for grub-devel@gnu.org; Mon, 30 Sep 2019 06:22:30 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:54566 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S1921593AbfI3KW2 (ORCPT <rfc822;grub-devel@gnu.org>);
 Mon, 30 Sep 2019 12:22:28 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Mon, 30 Sep 2019 12:22:25 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: BJ Black <bj@wjblack.com>
Cc: grub-devel@gnu.org
Subject: Re: GRUB Legacy Bugfix for Misbehaving/Broken RTC
Message-ID: <20190930102225.iiln7qgf6x2hyvhq@tomti.i.net-space.pl>
References: <88d042f8-2f55-6089-f1a6-f654e336e943@wjblack.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <88d042f8-2f55-6089-f1a6-f654e336e943@wjblack.com>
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
X-List-Received-Date: Mon, 30 Sep 2019 10:22:32 -0000

On Thu, Aug 29, 2019 at 01:37:14PM -0700, BJ Black wrote:
> Hi all!
>
> I recently experienced a problem on a fleet of CentOS 6 boxes with GRUB
> 0.97 that had a dodgy CMOS battery and the RTC was broken.  In this
> circumstance, the timeout on the GRUB menu never moved because GRUB
> didn't think any time had passed...  So I wrote a fix that monitors both
> the 18.2Hz PIT (via currticks()) and the RTC (via getrtsecs()) and falls
> back to PIT if it seems like the RTC is being naughty...
>
> (and no, fixing the CMOS batteries isn't an option here, nor is
> replacing the motherboards, nor is upgrading to GRUB2 :-/ )
>
> That said, I'd like to contribute that back, but since legacy is no
> more, I'm not sure where that patch should go.  Obviously I can hang on
> to the patch personally, but if there's someone still maintaining legacy
> (for even a very casual definition of "maintaining"), I'd love to
> contribute my little fix.  Thought I'd start here before going to the
> centos folks (though obviously that's an option as well).

That is nice from your side. Sadly we are no longer maintaining GRUB
legacy. So, this means that we cannot get your fix. However, if you find
the same issue in the current version of GRUB we are happy to take
relevant fix for it.

Daniel

