Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1gye9S-0000vW-UW
	for mharc-grub-devel@gnu.org; Tue, 26 Feb 2019 09:56:10 -0500
Received: from eggs.gnu.org ([209.51.188.92]:35219)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1gye9Q-0000u0-Iq
	for grub-devel@gnu.org; Tue, 26 Feb 2019 09:56:09 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1gye9P-0007HB-Rl
	for grub-devel@gnu.org; Tue, 26 Feb 2019 09:56:08 -0500
Received: from dibed.net-space.pl ([84.10.22.86]:60634)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1gye9P-00072l-Fo
	for grub-devel@gnu.org; Tue, 26 Feb 2019 09:56:07 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:41780 "EHLO
	tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
	id S1869146AbfBZOzu (ORCPT <rfc822;grub-devel@gnu.org>);
	Tue, 26 Feb 2019 15:55:50 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
	as: dkiper
Date: Tue, 26 Feb 2019 15:55:47 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Leif Lindholm <leif.lindholm@linaro.org>
Cc: Steve McIntyre <93sam@debian.org>, grub-devel@gnu.org
Subject: Re: [PATCH] grub-install: check for arm-efi as a default target
Message-ID: <20190226145547.5qgqvkx4wxnar5ff@tomti.i.net-space.pl>
References: <20190221114110.z5nm5zhoyr3q5ngh@bivouac.eciton.net>
	<20190221144611.27440-1-93sam@debian.org>
	<20190221150426.kyjti5rezgvty56o@bivouac.eciton.net>
	<20190221153132.ofb47rq3gjfpuxpo@tomti.i.net-space.pl>
	<20190226132721.cgmluvr2mddyhday@bivouac.eciton.net>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20190226132721.cgmluvr2mddyhday@bivouac.eciton.net>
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
X-List-Received-Date: Tue, 26 Feb 2019 14:56:09 -0000

On Tue, Feb 26, 2019 at 01:27:21PM +0000, Leif Lindholm wrote:
> On Thu, Feb 21, 2019 at 04:31:32PM +0100, Daniel Kiper wrote:
> > On Thu, Feb 21, 2019 at 03:04:26PM +0000, Leif Lindholm wrote:
> > > On Thu, Feb 21, 2019 at 02:46:11PM +0000, Steve McIntyre wrote:
> > > > Much like on x86, we can work out if the system is running on top of
> > > > EFI firmware. If so, return "arm-efi". If not, fall back to
> > > > "arm-uboot" as previously.
> > > >
> > > > Split out the code to (maybe) load the efivar module and check for
> > > > /sys/firmware/efi into a common helper routine is_efi_system()
> > > >
> > > > Signed-off-by: Steve McIntyre <93sam@debian.org>
> > >
> > > LGTM:
> > > Reviewed-by: Leif Lindholm <leif.lindholm@linaro.org>
> >
> > Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
> >
> > If there are no objections I will push this patch next week.
>
> Eep.
>
> As pointed out by Colin on IRC - it appears you have pushed Steves
> original submission rather than the revised one which I gave my R-b
> for.
>
> Could you address?

Argh... Addressed. Sorry for the confusion. I took first email from
the thread by mistake. Folks, next time please send new patches as
not a reply to. Just create new threads.

Daniel

