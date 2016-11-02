Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1c1ujz-0000uZ-Jc
	for mharc-grub-devel@gnu.org; Wed, 02 Nov 2016 08:34:03 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:49185)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1c1ujt-0000uN-5O
	for grub-devel@gnu.org; Wed, 02 Nov 2016 08:34:02 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1c1ujq-0006cS-1Z
	for grub-devel@gnu.org; Wed, 02 Nov 2016 08:33:57 -0400
Received: from boksu.net-space.pl ([185.15.1.105]:55949)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1c1ujp-0006a7-MG
	for grub-devel@gnu.org; Wed, 02 Nov 2016 08:33:53 -0400
Received: (from localhost user: 'dkiper' uid#4000 fake: STDIN
	(dkiper@boksu.net-space.pl)) by router-fw-old.local.net-space.pl
	id S1654337AbcKBMdt (ORCPT <rfc822;grub-devel@gnu.org>);
	Wed, 2 Nov 2016 13:33:49 +0100
Date: Wed, 2 Nov 2016 13:33:49 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: grub-devel@gnu.org, linaro-uefi@lists.linaro.org,
	xen-devel@lists.xensource.com
Cc: arvidjaar@gmail.com, fu.wei@linaro.org, jcm@redhat.com,
	julien.grall@linaro.org, leif.lindholm@linaro.org, phcoder@gmail.com
Subject: GRUB ARM Xen patches
Message-ID: <20161102123349.GA21819@router-fw-old.local.net-space.pl>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/1.3.28i
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 185.15.1.105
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
X-List-Received-Date: Wed, 02 Nov 2016 12:34:02 -0000

Hi,

Julien asked me to apply some GRUB ARM Xen patches. On the basis of
his requested I identified following patch(es):
  - [PATCH] arm64: xen_boot: Fix xen boot using Grub on AARCH64
    https://lists.gnu.org/archive/html/grub-devel/2016-02/msg00205.html
  - [PATCH v6 0/4] arm64,xen: add xen_boot support into grup-mkconfig
    http://lists.gnu.org/archive/html/grub-devel/2016-07/msg00034.html

Is this list complete or am I missing something?

I have some concerns and I wish to be sure that I comment relevant
patch(es) and do not miss other required GRUB ARM Xen pieces.

Daniel

