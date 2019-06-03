Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1hXkku-0000G0-IK
	for mharc-grub-devel@gnu.org; Mon, 03 Jun 2019 07:03:56 -0400
Received: from eggs.gnu.org ([209.51.188.92]:46204)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1hXkkr-0000Fa-I5
	for grub-devel@gnu.org; Mon, 03 Jun 2019 07:03:54 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1hXkkq-0005LQ-I3
	for grub-devel@gnu.org; Mon, 03 Jun 2019 07:03:53 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:37083)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1hXkkq-0005Aw-6b
	for grub-devel@gnu.org; Mon, 03 Jun 2019 07:03:52 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:52638 "EHLO
	tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
	id S1904234AbfFCLDp (ORCPT <rfc822;grub-devel@gnu.org>);
	Mon, 3 Jun 2019 13:03:45 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
	as: dkiper
Date: Mon, 3 Jun 2019 13:03:42 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Neil MacLeod <neil@nmacleod.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>,
	Michael Chang <mchang@suse.com>,
	John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>
Subject: Re: [PATCH] f2fs: Disable gcc9 -Waddress-of-packed-member
Message-ID: <20190603110342.f37muhay3fiqq6gw@tomti.i.net-space.pl>
References: <20190529063454.32016-1-glaubitz@physik.fu-berlin.de>
	<20190529111751.2kdragltox7dbzjw@tomti.i.net-space.pl>
	<CAFbqK8mk4Mv+cAVggH97brnQwb3OLKG3SBeLfgmDomYx1o2aEQ@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAFbqK8mk4Mv+cAVggH97brnQwb3OLKG3SBeLfgmDomYx1o2aEQ@mail.gmail.com>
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
X-List-Received-Date: Mon, 03 Jun 2019 11:03:54 -0000

On Wed, May 29, 2019 at 03:16:02PM +0100, Neil MacLeod wrote:
> Hi Daniel
>
> I can confirm that grub (based on
> 53e70d30cf0d18e6c28bab0ab8d223a90d3e1b46) is building with gcc-9.1 and
> this new patch.
>
> I'm not in a position to run-time test the resulting grub binary, but
> it does at least now build!

Patch pushed.

Neil, thanks for doing the test.

John, could you do your test builds?

Daniel

