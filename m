Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jOQEw-0000KA-Ub
	for mharc-grub-devel@gnu.org; Tue, 14 Apr 2020 14:24:54 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:58475)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <dkiper@net-space.pl>) id 1jOQEu-0000HH-Is
 for grub-devel@gnu.org; Tue, 14 Apr 2020 14:24:53 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <dkiper@net-space.pl>) id 1jOQEt-0002I8-Bk
 for grub-devel@gnu.org; Tue, 14 Apr 2020 14:24:52 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:39604)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
 (Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1jOQEt-0002Bl-1K
 for grub-devel@gnu.org; Tue, 14 Apr 2020 14:24:51 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:55572 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S82923AbgDNSYr (ORCPT <rfc822;grub-devel@gnu.org>);
 Tue, 14 Apr 2020 20:24:47 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Tue, 14 Apr 2020 20:24:43 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Wim Vervoorn <wvervoorn@eltan.com>
Cc: "grub-devel@gnu.org" <grub-devel@gnu.org>
Subject: Re: XHCI support for grub2
Message-ID: <20200414182443.bhojdeajsk7imgfu@tomti.i.net-space.pl>
References: <816158c967854e65afca7b10b3cf45ad@Eltsrv03.Eltan.local>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <816158c967854e65afca7b10b3cf45ad@Eltsrv03.Eltan.local>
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
X-List-Received-Date: Tue, 14 Apr 2020 18:24:53 -0000

Hi,

On Wed, Apr 08, 2020 at 12:57:50PM +0000, Wim Vervoorn wrote:
> Hello,
>
> We are trying to use grub2 as a coreboot payload.
>
> I noticed there is no XHCI support in the current grub tree. Is this a
> driver that will be added in the future or is the only way to use it
> to either have a UEFI or SeaBIOS payload as well to provide the
> runtime support for XHCI?

We have not heard about any plans for adding XHCI driver into the GRUB.
However, if somebody is willing to write it then we are happy to review
the patches and take them.

Daniel

