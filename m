Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1dwVHF-00062j-W7
	for mharc-grub-devel@gnu.org; Mon, 25 Sep 2017 11:26:34 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:38049)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1dwVHD-00061P-2x
	for grub-devel@gnu.org; Mon, 25 Sep 2017 11:26:32 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1dwVHB-0000MX-Uq
	for grub-devel@gnu.org; Mon, 25 Sep 2017 11:26:31 -0400
Received: from caffeine.csclub.uwaterloo.ca
	([2620:101:f000:4901:c5c:0:caff:e12e]:45433)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <lsorense@csclub.uwaterloo.ca>)
	id 1dwVHB-0000MH-Py
	for grub-devel@gnu.org; Mon, 25 Sep 2017 11:26:29 -0400
Received: by caffeine.csclub.uwaterloo.ca (Postfix, from userid 20367)
	id 9DC08C1781; Mon, 25 Sep 2017 11:26:29 -0400 (EDT)
Date: Mon, 25 Sep 2017 11:26:29 -0400
To: luigi burdo <intermediadc@hotmail.com>
Cc: Frank Scheiner <frank.scheiner@web.de>,
	John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>,
	Daniel Kahn Gillmor <dkg@fifthhorseman.net>,
	Mathieu Malaterre <malat@debian.org>,
	Milan Kupcevic <milan@physics.harvard.edu>,
	"debian-powerpc@lists.debian.org" <debian-powerpc@lists.debian.org>,
	"grub-devel@gnu.org" <grub-devel@gnu.org>,
	"matorola@gmail.com" <matorola@gmail.com>
Subject: Re: debian-installer: please default to grub-ieee1275 on powerpc
	instead of yaboot
Message-ID: <20170925152629.enwq5a6yzbo5ta4l@csclub.uwaterloo.ca>
References: <0d352447-65f2-c54f-271d-25ed339f6011@physik.fu-berlin.de>
	<28fb6bdb-b429-3cc0-de2a-150861e43ccd@web.de>
	<20170921143237.ukfdr57u5ypxixtq@csclub.uwaterloo.ca>
	<75c02437-dba0-8a99-e1dd-d2409fea9caa@physik.fu-berlin.de>
	<20170921170224.2zzguz5o2ktcz4u5@csclub.uwaterloo.ca>
	<462ce670-a0df-279d-5db1-eee75feca2da@physik.fu-berlin.de>
	<d83c7c80-8936-f512-eaed-aed9f74fbb2b@web.de>
	<20170925144848.5m727j5wbtqymafi@csclub.uwaterloo.ca>
	<AM5P194MB0132B9132558E644E9C7ACC0C87A0@AM5P194MB0132.EURP194.PROD.OUTLOOK.COM>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <AM5P194MB0132B9132558E644E9C7ACC0C87A0@AM5P194MB0132.EURP194.PROD.OUTLOOK.COM>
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
X-List-Received-Date: Mon, 25 Sep 2017 15:26:32 -0000

On Mon, Sep 25, 2017 at 03:15:15PM +0000, luigi burdo wrote:
> I had in past issue with grub on opensuse, i have a G5 970MP.
> 
> Adrian make a great present to us, making us have again debian working on BE .
> 
> please do not made again it not usable on our hardware choosing grub.

I have had issues with grub on opensuse running x86, so that doesn't
really mean much.

yaboot isn't being maintained, is a pain to build because it only
works with an obsolete version of the ext fs library, which makes it
incompatible with new ext* features.

Much better to spend effort getting any bugs in grub fixed.  A lot were
fixed some 5 or 6 years ago when I wanted grub on an IBM p520 and worked
with upstream to debug a lot of issues there over a few months.

-- 
Len Sorensen

