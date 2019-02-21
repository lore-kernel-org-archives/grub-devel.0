Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1gwryd-0001pe-UA
	for mharc-grub-devel@gnu.org; Thu, 21 Feb 2019 12:17:39 -0500
Received: from eggs.gnu.org ([209.51.188.92]:59688)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1gwryb-0001pM-R7
	for grub-devel@gnu.org; Thu, 21 Feb 2019 12:17:38 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1gwryb-0000U1-5V
	for grub-devel@gnu.org; Thu, 21 Feb 2019 12:17:37 -0500
Received: from dibed.net-space.pl ([84.10.22.86]:51329)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1gwryX-0000RB-Cr
	for grub-devel@gnu.org; Thu, 21 Feb 2019 12:17:35 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:34726 "EHLO
	tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
	id S1896900AbfBUPbf (ORCPT <rfc822;grub-devel@gnu.org>);
	Thu, 21 Feb 2019 16:31:35 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
	as: dkiper
Date: Thu, 21 Feb 2019 16:31:32 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Leif Lindholm <leif.lindholm@linaro.org>
Cc: Steve McIntyre <93sam@debian.org>, grub-devel@gnu.org
Subject: Re: [PATCH] grub-install: check for arm-efi as a default target
Message-ID: <20190221153132.ofb47rq3gjfpuxpo@tomti.i.net-space.pl>
References: <20190221114110.z5nm5zhoyr3q5ngh@bivouac.eciton.net>
	<20190221144611.27440-1-93sam@debian.org>
	<20190221150426.kyjti5rezgvty56o@bivouac.eciton.net>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20190221150426.kyjti5rezgvty56o@bivouac.eciton.net>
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
X-List-Received-Date: Thu, 21 Feb 2019 17:17:38 -0000

On Thu, Feb 21, 2019 at 03:04:26PM +0000, Leif Lindholm wrote:
> On Thu, Feb 21, 2019 at 02:46:11PM +0000, Steve McIntyre wrote:
> > Much like on x86, we can work out if the system is running on top of
> > EFI firmware. If so, return "arm-efi". If not, fall back to
> > "arm-uboot" as previously.
> >
> > Split out the code to (maybe) load the efivar module and check for
> > /sys/firmware/efi into a common helper routine is_efi_system()
> >
> > Signed-off-by: Steve McIntyre <93sam@debian.org>
>
> LGTM:
> Reviewed-by: Leif Lindholm <leif.lindholm@linaro.org>

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

If there are no objections I will push this patch next week.

Daniel

