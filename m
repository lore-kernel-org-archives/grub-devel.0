Received: from list by lists.gnu.org with archive (Exim 4.86_2)
	id 1hlaqo-0000xy-RR
	for mharc-grub-devel@gnu.org; Thu, 11 Jul 2019 11:19:15 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:49035)
 by lists.gnu.org with esmtp (Exim 4.86_2)
 (envelope-from <dkiper@net-space.pl>) id 1hlaqm-0000xV-Dk
 for grub-devel@gnu.org; Thu, 11 Jul 2019 11:19:13 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <dkiper@net-space.pl>) id 1hlaql-0002gs-DJ
 for grub-devel@gnu.org; Thu, 11 Jul 2019 11:19:12 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:35378)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
 (Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1hlaql-0002dY-2V
 for grub-devel@gnu.org; Thu, 11 Jul 2019 11:19:11 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:54716 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S1914716AbfGKPTE (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 11 Jul 2019 17:19:04 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 11 Jul 2019 17:18:02 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Leif Lindholm <leif.lindholm@linaro.org>
Cc: The development of GNU GRUB <grub-devel@gnu.org>,
 paravoid@debian.org, Daniel Kiper <daniel.kiper@oracle.com>
Subject: Re: [PATCH v7 1/2] Define SMBIOS3 entry point structures for EFI
Message-ID: <20190711151802.u24ftkxivue72y4l@tomti.i.net-space.pl>
References: <87ftnkzm0p.fsf@gmail.com>
 <20190706111711.vp3ffrvgeueieg2t@bivouac.eciton.net>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20190706111711.vp3ffrvgeueieg2t@bivouac.eciton.net>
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
X-List-Received-Date: Thu, 11 Jul 2019 15:19:13 -0000

On Sat, Jul 06, 2019 at 12:17:11PM +0100, Leif Lindholm wrote:
> On Fri, Jul 05, 2019 at 08:47:02AM -0400, David Michael wrote:
> > This adds the GUID, and includes it in lsefisystab output.
> >
> > Signed-off-by: David Michael <fedora.dm0@gmail.com>
>
> Oh, and here we already have the SMBIOS 3.0 entry, splendid.
> Reviewed-by: Leif Lindholm <leif.lindholm@linaro.org>

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

> Daniel: please consider merging this one independently on 2/2, if that
> isn't going in straightaway.

I will take both. 2/2 is in quite good shape.

Daniel

