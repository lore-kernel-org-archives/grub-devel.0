Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1dzmSE-0008RJ-BQ
	for mharc-grub-devel@gnu.org; Wed, 04 Oct 2017 12:23:26 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:55508)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1dzmSC-0008Ph-4i
	for grub-devel@gnu.org; Wed, 04 Oct 2017 12:23:24 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1dzmS8-0000vH-EK
	for grub-devel@gnu.org; Wed, 04 Oct 2017 12:23:24 -0400
Received: from caffeine.csclub.uwaterloo.ca
	([2620:101:f000:4901:c5c:0:caff:e12e]:33695)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <lsorense@csclub.uwaterloo.ca>)
	id 1dzmS8-0000tj-92
	for grub-devel@gnu.org; Wed, 04 Oct 2017 12:23:20 -0400
Received: by caffeine.csclub.uwaterloo.ca (Postfix, from userid 20367)
	id DB430C0037; Wed,  4 Oct 2017 12:23:15 -0400 (EDT)
Date: Wed, 4 Oct 2017 12:23:15 -0400
To: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>
Cc: Frank Scheiner <frank.scheiner@web.de>, grub-devel@gnu.org,
	"debian-powerpc@lists.debian.org" <debian-powerpc@lists.debian.org>
Subject: Re: Maturity of GRUB on powerpc/ppc64?
Message-ID: <20171004162315.rkv36tpe46zznaoo@csclub.uwaterloo.ca>
References: <f4126aa1-23c1-d149-1ca5-b7f9c33eb03d@physik.fu-berlin.de>
	<d902f1d1-5d7f-f6e0-0b94-3ce6a61b6721@web.de>
	<7c1e733c-e054-c30b-53de-97de9cf070c8@web.de>
	<b80d282d-ee61-53f7-48b2-4923db201c7e@physik.fu-berlin.de>
	<50dba79c-670a-25fb-3c62-764557384428@web.de>
	<98c75f8c-b825-4c1e-6c3f-012b98186b90@physik.fu-berlin.de>
	<25ebb223-0db4-c8a1-5e2e-3186b2a54338@physik.fu-berlin.de>
	<02fecbaa-bfd4-bd86-3610-5c1506702444@web.de>
	<6ce73d98-33fc-1cb9-e9ff-1d7f3b77a0a7@physik.fu-berlin.de>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <6ce73d98-33fc-1cb9-e9ff-1d7f3b77a0a7@physik.fu-berlin.de>
User-Agent: NeoMutt/20170113 (1.7.2)
From: lsorense@csclub.uwaterloo.ca (Lennart Sorensen)
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2620:101:f000:4901:c5c:0:caff:e12e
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
X-List-Received-Date: Wed, 04 Oct 2017 16:23:25 -0000

On Wed, Oct 04, 2017 at 03:25:20PM +0200, John Paul Adrian Glaubitz wrote:
> On 10/04/2017 03:16 PM, Frank Scheiner wrote:
> > Hey Adrian, you are really helpful! :-)
> 
> So are all your tests. Your input is really appreciated, thank you!
> 
> > I will check this out for the Power Macs and try to fix any issues on
> > the way by directly adapting `/usr/bin/grub-installer`.
> 
> Yep, that's the idea. I assume there are only minor changes necessary
> to be made until everything works as intended.
> 
> I still haven't managed to fully fix GRUB on POWER-based systems though
> as I cannot get partman to flag the boot partition as PREP. And without
> that flag, grub-installer is unable to find the target partition for
> installing GRUB.

It is not a flag, it is a partition type.  PPC PReP Boot is partition
type 0x41.  Similar to how Linux is type 0x83 and Linux swap is type 0x82.

I don't remember if it wants the boot flag set on it or not.

> I have to dig into the partman source code more to be able to find
> the problem.
> 
> > But could take until the weekend to find the time. :-/ I'll keep you informed.
> 
> No worries, take your time.

-- 
Len Sorensen

