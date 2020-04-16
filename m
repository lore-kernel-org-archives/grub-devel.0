Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jP3y6-0003Ue-Dd
	for mharc-grub-devel@gnu.org; Thu, 16 Apr 2020 08:50:10 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:56562)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <dkiper@net-space.pl>) id 1jP3y3-0003UH-VW
 for grub-devel@gnu.org; Thu, 16 Apr 2020 08:50:08 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <dkiper@net-space.pl>) id 1jP3y3-0003BA-3y
 for grub-devel@gnu.org; Thu, 16 Apr 2020 08:50:07 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:42851)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
 (Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1jP3y2-0003AD-PU
 for grub-devel@gnu.org; Thu, 16 Apr 2020 08:50:07 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:59686 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S1946554AbgDPMuF (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 16 Apr 2020 14:50:05 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 16 Apr 2020 14:50:03 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Patrick Steinhardt <ps@pks.im>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH 1/2] json: Update jsmn library to upstream commit 053d3cd
Message-ID: <20200416125003.qhxzirlgh7j5qcja@tomti.i.net-space.pl>
References: <cover.1587032061.git.ps@pks.im>
 <1930e9b2b0bc56cb13bb13197612260ee3c12503.1587032061.git.ps@pks.im>
 <20200416122943.xtc2cwtojlp6ztl7@tomti.i.net-space.pl>
 <20200416123457.GA277885@tanuki.pks.im>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20200416123457.GA277885@tanuki.pks.im>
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
X-List-Received-Date: Thu, 16 Apr 2020 12:50:08 -0000

On Thu, Apr 16, 2020 at 02:34:57PM +0200, Patrick Steinhardt wrote:
> On Thu, Apr 16, 2020 at 02:29:43PM +0200, Daniel Kiper wrote:
> > On Thu, Apr 16, 2020 at 12:19:48PM +0200, Patrick Steinhardt wrote:
> > > Update our embedded version of the jsmn library to upstream commit
> > > 053d3cd (Merge pull request #175 from pks-t/pks/struct-type,
> > > 2020-04-02).
> >
> > Does this commit contain all changes listed below? No more no less?
> > If yes Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
> >
> > Daniel
>
> Yup. I've just copied "jsmn.h" from upstream commit 053d3cd verbosely.

Great! So, if there are no objections I will take this patch next week.

Thanks,

Daniel

