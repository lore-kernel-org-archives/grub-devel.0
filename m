Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1hDXeD-0003HR-Ed
	for mharc-grub-devel@gnu.org; Mon, 08 Apr 2019 13:01:29 -0400
Received: from eggs.gnu.org ([209.51.188.92]:37618)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1hDXeB-0003GU-Jy
	for grub-devel@gnu.org; Mon, 08 Apr 2019 13:01:28 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1hDXeA-0002rc-NV
	for grub-devel@gnu.org; Mon, 08 Apr 2019 13:01:27 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:56666)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1hDXeA-0002q2-AU
	for grub-devel@gnu.org; Mon, 08 Apr 2019 13:01:26 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:55172 "EHLO
	tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
	id S1000628AbfDHRBX (ORCPT <rfc822;grub-devel@gnu.org>);
	Mon, 8 Apr 2019 19:01:23 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
	as: dkiper
Date: Mon, 8 Apr 2019 19:01:18 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH] Change fs functions to add fs_ prefix
Message-ID: <20190408170118.xt6jqbnfb3h4d3h6@tomti.i.net-space.pl>
References: <CAEaD8JN6NhbCJauH_sVsm=_eX8todc7tjyqBMVsjUe5Yejmd=A@mail.gmail.com>
	<20190408100719.6pjufya2gpnkr3vp@tomti.i.net-space.pl>
	<d618609c-77fe-1f6d-9b00-ca10038c236e@physik.fu-berlin.de>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <d618609c-77fe-1f6d-9b00-ca10038c236e@physik.fu-berlin.de>
User-Agent: NeoMutt/20170113 (1.7.2)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 84.10.22.86
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 08 Apr 2019 17:01:28 -0000

On Mon, Apr 08, 2019 at 12:12:54PM +0200, John Paul Adrian Glaubitz wrote:
> On 4/8/19 12:07 PM, Daniel Kiper wrote:
> > On Mon, Apr 08, 2019 at 03:28:48PM +1000, Vladimir 'phcoder' Serbinenko wrote:
> >> commit 820906d7b1e68559bcf1b3e0cb56e46cded3e84b
> >> Author: Vladimir Serbinenko <phcoder@gmail.com>
> >> Date:   Mon Apr 8 07:24:24 2019 +0200
> >>
> >>     Change fs functions to add fs_ prefix
> >>
> >>     This avoid conflict with gnulib
> >>
> >>     Signed-off-by: Vladimir Serbinenko <phcoder@google.com>
> >
> > Is it at least build tested for all supported platforms?
> > If yes you can add Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
>
> I can help with the build-testing.

Vladimir is trying to cut beta. If you can do your tests once again then
it will be nice.

Daniel

