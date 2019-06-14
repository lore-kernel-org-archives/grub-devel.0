Received: from list by lists.gnu.org with archive (Exim 4.86_2)
	id 1hbiEj-0001N7-Gp
	for mharc-grub-devel@gnu.org; Fri, 14 Jun 2019 05:11:05 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:36039)
 by lists.gnu.org with esmtp (Exim 4.86_2)
 (envelope-from <dkiper@net-space.pl>) id 1hbiEh-0001Ik-1P
 for grub-devel@gnu.org; Fri, 14 Jun 2019 05:11:03 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <dkiper@net-space.pl>) id 1hbiEg-0005aN-7H
 for grub-devel@gnu.org; Fri, 14 Jun 2019 05:11:02 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:34983)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
 (Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1hbiEf-0005Wt-SW
 for grub-devel@gnu.org; Fri, 14 Jun 2019 05:11:02 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:58226 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S1911636AbfFNJKu (ORCPT <rfc822;grub-devel@gnu.org>);
 Fri, 14 Jun 2019 11:10:50 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Fri, 14 Jun 2019 11:10:48 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>
Cc: grub-devel@gnu.org, phcoder@gmail.com, agraf@csgraf.de,
 leif.lindholm@linaro.org
Subject: Re: GRUB release is nearing...
Message-ID: <20190614091048.wkogf3bdcc5ybvsi@tomti.i.net-space.pl>
References: <20190607144237.la4bskgrz3dmnolg@tomti.i.net-space.pl>
 <5d19af76-1cf3-a8d3-c46e-ab1f0f999dc4@physik.fu-berlin.de>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <5d19af76-1cf3-a8d3-c46e-ab1f0f999dc4@physik.fu-berlin.de>
User-Agent: NeoMutt/20170113 (1.7.2)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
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
X-List-Received-Date: Fri, 14 Jun 2019 09:11:04 -0000

On Tue, Jun 11, 2019 at 11:18:15AM +0200, John Paul Adrian Glaubitz wrote:
> Hi!
>
> On 6/7/19 4:42 PM, Daniel Kiper wrote:
> > I have pushed fixes for last known issues a few minutes ago. So, please
> > test the GRUB from latest git master branch. If nothing blows up then
> > I will release GRUB in a week or so.
>
> I think we're in a state now where it's safe to release. If there are any
> issues showing up on the lesser tested targets, I will forward them upstream.

Sadly we have found some build issues on some older OSes. Investigating.
Delaying the release a week or so.

Daniel

