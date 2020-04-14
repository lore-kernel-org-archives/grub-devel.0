Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jOQUc-0008CW-W0
	for mharc-grub-devel@gnu.org; Tue, 14 Apr 2020 14:41:07 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:33700)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <dkiper@net-space.pl>) id 1jOQUa-0008Bu-Gh
 for grub-devel@gnu.org; Tue, 14 Apr 2020 14:41:05 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <dkiper@net-space.pl>) id 1jOQUZ-0001By-1x
 for grub-devel@gnu.org; Tue, 14 Apr 2020 14:41:04 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:39628)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
 (Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1jOQUY-00019u-NT
 for grub-devel@gnu.org; Tue, 14 Apr 2020 14:41:03 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:55598 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S129937AbgDNSlA (ORCPT <rfc822;grub-devel@gnu.org>);
 Tue, 14 Apr 2020 20:41:00 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Tue, 14 Apr 2020 20:40:57 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Eric McCorkle <eric@metricspace.net>
Cc: grub-devel@gnu.org
Subject: Re: Copyrights and licenses
Message-ID: <20200414184057.f4rzimnxw4e44w5t@tomti.i.net-space.pl>
References: <2bff8c6a-3b19-38f1-8822-389bd1bec0b9@metricspace.net>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <2bff8c6a-3b19-38f1-8822-389bd1bec0b9@metricspace.net>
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
X-List-Received-Date: Tue, 14 Apr 2020 18:41:05 -0000

Hi Eric,

First of all, I am not lawyer. So, please do not treat anything below as
a legal advice.

On Sun, Apr 12, 2020 at 10:38:36AM -0400, Eric McCorkle wrote:
> As part of my work on FreeBSD (re)-integration, I would like to pull in
> some code from the FreeBSD loader for GELI volumes.  Specifically, there
> were some changes a while back that did things like store keys and check
> new volumes against the cached keys.  I also noticed when I looked at
> the current GELI code in grub that it doesn't seem to be zeroing out
> keys properly when done with them.
>
> This of course introduces a licensing question.  The FreeBSD loader code
> is under the 2-clause BSD license.  I noticed that the current GELI code
> seems to incorporate a 2-clause BSD banner; is it therefore acceptable
> to simply update the banner?

Please take a look at [1], [2], [3] and [4]. AIUI this means that you
are allowed to release your new combined GELI code under the GPLv3.
Though I would suggest to confirm that with legal folks.

Daniel

[1] https://www.gnu.org/licenses/license-list.html.en
[2] https://www.gnu.org/licenses/gpl-faq.html
[3] https://www.gnu.org/licenses/gpl-faq.html#WhatIsCompatible
[4] https://www.gnu.org/licenses/gpl-faq.html#WhatDoesCompatMean

