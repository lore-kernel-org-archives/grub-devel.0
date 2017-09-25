Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1dwUgs-0003fb-AR
	for mharc-grub-devel@gnu.org; Mon, 25 Sep 2017 10:48:58 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:52091)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1dwUgp-0003db-M4
	for grub-devel@gnu.org; Mon, 25 Sep 2017 10:48:56 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1dwUgk-0007jx-Rg
	for grub-devel@gnu.org; Mon, 25 Sep 2017 10:48:55 -0400
Received: from caffeine.csclub.uwaterloo.ca ([129.97.134.17]:50547)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <lsorense@csclub.uwaterloo.ca>)
	id 1dwUgk-0007jV-N6
	for grub-devel@gnu.org; Mon, 25 Sep 2017 10:48:50 -0400
Received: by caffeine.csclub.uwaterloo.ca (Postfix, from userid 20367)
	id 9D343C1781; Mon, 25 Sep 2017 10:48:48 -0400 (EDT)
Date: Mon, 25 Sep 2017 10:48:48 -0400
To: Frank Scheiner <frank.scheiner@web.de>
Cc: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>,
	Daniel Kahn Gillmor <dkg@fifthhorseman.net>,
	Mathieu Malaterre <malat@debian.org>,
	Milan Kupcevic <milan@physics.harvard.edu>,
	debian-powerpc@lists.debian.org, grub-devel@gnu.org, matorola@gmail.com
Subject: Re: debian-installer: please default to grub-ieee1275 on powerpc
	instead of yaboot
Message-ID: <20170925144848.5m727j5wbtqymafi@csclub.uwaterloo.ca>
References: <0d352447-65f2-c54f-271d-25ed339f6011@physik.fu-berlin.de>
	<28fb6bdb-b429-3cc0-de2a-150861e43ccd@web.de>
	<20170921143237.ukfdr57u5ypxixtq@csclub.uwaterloo.ca>
	<75c02437-dba0-8a99-e1dd-d2409fea9caa@physik.fu-berlin.de>
	<20170921170224.2zzguz5o2ktcz4u5@csclub.uwaterloo.ca>
	<462ce670-a0df-279d-5db1-eee75feca2da@physik.fu-berlin.de>
	<d83c7c80-8936-f512-eaed-aed9f74fbb2b@web.de>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <d83c7c80-8936-f512-eaed-aed9f74fbb2b@web.de>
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
X-List-Received-Date: Mon, 25 Sep 2017 14:48:56 -0000

On Sat, Sep 23, 2017 at 02:25:32PM +0200, Frank Scheiner wrote:
> Do we have information about how it looks (e.g. is it Grub by default and
> then, where is it installed?) for a POWER8 machine with Debian Stretch
> (ppc64le) installed from an installer image?
> 
> If also working for ppc64 and powerpc architecture machines that way it
> could be straight-forward to use the same method (with respective
> partitioning schemes for Apple and IBM machines) there, too.

Well I think at this point it seems the only option is:

powerpc/ppc64:
On IBM use DOS partition table with a prep boot partition for grub.
On Apple use Apple partition table (I don't know where grub is installed
on those).

ppc64el:
On IBM use GPT and install grub there as is already the case.

There does not appear to be any way to merge what Apple and IBM
machines do.  They are just not compatible that way.

-- 
Len Sorensen

