Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jP5U4-00020I-Ud
	for mharc-grub-devel@gnu.org; Thu, 16 Apr 2020 10:27:16 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:41377)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <dkiper@net-space.pl>) id 1jP5Ty-0001rU-S8
 for grub-devel@gnu.org; Thu, 16 Apr 2020 10:27:15 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <dkiper@net-space.pl>) id 1jP5Tx-000212-FW
 for grub-devel@gnu.org; Thu, 16 Apr 2020 10:27:10 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:43092)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
 (Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1jP5Tx-000205-5J
 for grub-devel@gnu.org; Thu, 16 Apr 2020 10:27:09 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:59904 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S1946467AbgDPO1G (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 16 Apr 2020 16:27:06 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 16 Apr 2020 16:27:02 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Hans Ulrich Niedermann <hun@n-dimensional.de>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH 0/1] docs: Fix numerous minor mistakes in grub.info
Message-ID: <20200416142702.gnocfs5rfmsfru25@tomti.i.net-space.pl>
References: <20200416130344.182637-1-hun@n-dimensional.de>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20200416130344.182637-1-hun@n-dimensional.de>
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
X-List-Received-Date: Thu, 16 Apr 2020 14:27:15 -0000

Hi Hans,

On Thu, Apr 16, 2020 at 03:03:43PM +0200, Hans Ulrich Niedermann wrote:
> This patch does not change the intended meaning of the text
> and only touches about the first 1300 of about 7000 lines
> in docs/grub.texi. If there is interest in picking up this
> patch, I intend to read through the rest of grub.texi as
> well to find more of these easy fixes while adding remarks
> for bigger issues which require actual text changes.
>
> Then, I can start (with some help) addressing the issues
> pointed to by these remarks like undocumented commands,
> renamed commands, wrong and outdated instructions, remarks
> about a future which has become present a long time ago, etc.

It sounds like very interesting project! Nice to hear that you are
taking a stab at it. I have a few comments. First of all, I will ask
a few native speakers to make a review of your work. Then I want to ask
you to continue your work on docs/grub.texi. If you want to go deeper in
this I would like to ask you to take a look at additional documents like
docs/grub-dev.texi or Multiboot and Multiboot2 specifications (you can
find both of them in multiboot and multiboot branches of the GRUB git
repository). Of course I would prefer if you work on one document at
a time. This should ease our cooperation.

Last but not least, some lines in these documents are very long. I would
like to have them wrapped at around 80th column to ease reading. If you
could do that in separate patch that would be perfect. I think that this
should be last step in doing docs cleanups.

...and if you could finish this work, at least for docs/grub.texi and
docs/grub-dev.texi, before the 2.06 release that would be fantastic...

Daniel

