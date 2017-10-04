Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1dzmpe-00007e-W7
	for mharc-grub-devel@gnu.org; Wed, 04 Oct 2017 12:47:39 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:34604)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1dzmpc-00007W-KH
	for grub-devel@gnu.org; Wed, 04 Oct 2017 12:47:37 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1dzmpZ-0006iU-Jb
	for grub-devel@gnu.org; Wed, 04 Oct 2017 12:47:36 -0400
Received: from caffeine.csclub.uwaterloo.ca ([129.97.134.17]:33937)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <lsorense@csclub.uwaterloo.ca>)
	id 1dzmpZ-0006hk-Fn
	for grub-devel@gnu.org; Wed, 04 Oct 2017 12:47:33 -0400
Received: by caffeine.csclub.uwaterloo.ca (Postfix, from userid 20367)
	id C46A8C0037; Wed,  4 Oct 2017 12:47:29 -0400 (EDT)
Date: Wed, 4 Oct 2017 12:47:29 -0400
To: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>
Cc: Frank Scheiner <frank.scheiner@web.de>, grub-devel@gnu.org,
	"debian-powerpc@lists.debian.org" <debian-powerpc@lists.debian.org>
Subject: Re: Maturity of GRUB on powerpc/ppc64?
Message-ID: <20171004164729.x6z3vpn5sghlsryl@csclub.uwaterloo.ca>
References: <d902f1d1-5d7f-f6e0-0b94-3ce6a61b6721@web.de>
	<7c1e733c-e054-c30b-53de-97de9cf070c8@web.de>
	<b80d282d-ee61-53f7-48b2-4923db201c7e@physik.fu-berlin.de>
	<50dba79c-670a-25fb-3c62-764557384428@web.de>
	<98c75f8c-b825-4c1e-6c3f-012b98186b90@physik.fu-berlin.de>
	<25ebb223-0db4-c8a1-5e2e-3186b2a54338@physik.fu-berlin.de>
	<02fecbaa-bfd4-bd86-3610-5c1506702444@web.de>
	<6ce73d98-33fc-1cb9-e9ff-1d7f3b77a0a7@physik.fu-berlin.de>
	<20171004162315.rkv36tpe46zznaoo@csclub.uwaterloo.ca>
	<5643489a-d5d7-e508-c7a3-5a85deb4dbf1@physik.fu-berlin.de>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <5643489a-d5d7-e508-c7a3-5a85deb4dbf1@physik.fu-berlin.de>
User-Agent: NeoMutt/20170113 (1.7.2)
From: lsorense@csclub.uwaterloo.ca (Lennart Sorensen)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 129.97.134.17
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
X-List-Received-Date: Wed, 04 Oct 2017 16:47:37 -0000

On Wed, Oct 04, 2017 at 06:36:33PM +0200, John Paul Adrian Glaubitz wrote:
> Are you sure? The parted manual seems to say otherwise:
> 
> > http://www.hep.by/gnu/parted/set.html
> 
> And I can fix the problem by manually running the parted command:
> 
> 	set prep 1 on

No I am not sure.  I know there is a partition type for it though, and
the debian installer for powerpc always created it properly on an IBM
pseries for me so I never looked at the details.

Looking at the parted source code, they are abusing flags to store things
that are not flags.  So it if sees partition type 0x41, it sets the "flag"
prep.  Setting the "flag" prep makes it set the partition type to 0x41.

So yes, it is in fact a partition type, and it does not need any flags
set by the looks of it.

-- 
Len Sorensen

