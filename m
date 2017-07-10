Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1dUfUg-0000PJ-Ej
	for mharc-grub-devel@gnu.org; Mon, 10 Jul 2017 16:41:22 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:33753)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1dUfUe-0000P4-9q
	for grub-devel@gnu.org; Mon, 10 Jul 2017 16:41:20 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1dUfUa-0001oe-Dd
	for grub-devel@gnu.org; Mon, 10 Jul 2017 16:41:20 -0400
Received: from boksu.net-space.pl ([185.15.1.105]:49501)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1dUfUa-0001ms-1I
	for grub-devel@gnu.org; Mon, 10 Jul 2017 16:41:16 -0400
Received: (from localhost user: 'dkiper' uid#4000 fake: STDIN
	(dkiper@boksu.net-space.pl)) by router-fw-old.local.net-space.pl
	id S1796909AbdGJUlH (ORCPT <rfc822;grub-devel@gnu.org>);
	Mon, 10 Jul 2017 22:41:07 +0200
Date: Mon, 10 Jul 2017 22:41:07 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: keng-yu.lin@hpe.com, grub-devel@gnu.org
Cc: "Knippers, Linda" <linda.knippers@hpe.com>,
	"arvidjaar@gmail.com" <arvidjaar@gmail.com>,
	"phcoder@gmail.com" <phcoder@gmail.com>,
	"Chang, Clay (HPS OE-Linux TDC)" <clayc@hpe.com>,
	"Ruan, Michael (HPS OE-Linux/VMware TDC)" <michael.ruan@hpe.com>,
	"mchang@suse.com" <mchang@suse.com>
Subject: Re: [PATCH v2 0/9] Add UEFI HTTP Boot support for IPv4 and IPv6
Message-ID: <20170710204107.GA24389@router-fw-old.local.net-space.pl>
References: <1482483252-8710-1-git-send-email-kengyu@hpe.com>
	<TU4PR84MB0254541DEC7F767D9244282BAB7D0@TU4PR84MB0254.NAMPRD84.PROD.OUTLOOK.COM>
	<20170116101219.GO23864@olila.local.net-space.pl>
	<DF4PR84MB010625ECFDF493D2B8AD4559ABD50@DF4PR84MB0106.NAMPRD84.PROD.OUTLOOK.COM>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <DF4PR84MB010625ECFDF493D2B8AD4559ABD50@DF4PR84MB0106.NAMPRD84.PROD.OUTLOOK.COM>
User-Agent: Mutt/1.3.28i
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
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
X-List-Received-Date: Mon, 10 Jul 2017 20:41:21 -0000

Hi Keng-Yu,

On Thu, Jul 06, 2017 at 06:52:02AM +0000, Lin, Keng-Yu wrote:
> > Hi Keng-Yu,
> >
> > Sorry for late reply but I clearing my backlog after long vacation.
> >
> >
> > Thank you for doing the work. Unfortunately it is too late to put it into 2.02 release (I hope it will happen at the end of February or at beginning of March). I am adding this patch set to review > after release.
> > Please be patient.
> >
> > Daniel
>
> Hi Daniel:
>   Wonder if there is any chance to get this patchset moving on.
>   This patchset was well tested on both Qemu/EDK2 and some real HPE ProLiant Gen10 machines.
>   (check the cover letter for more details.)
>
>   Let me know if there is anything further I can help. :-)

I am traveling this week. I will take a look at the patches probably next
week. In the mean time please address the questions raised by Michael.

Daniel

