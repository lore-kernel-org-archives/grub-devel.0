Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1e0U9H-0006gV-PY
	for mharc-grub-devel@gnu.org; Fri, 06 Oct 2017 11:02:47 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:35864)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1e0U9C-0006gM-St
	for grub-devel@gnu.org; Fri, 06 Oct 2017 11:02:46 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1e0U93-0003Ks-CP
	for grub-devel@gnu.org; Fri, 06 Oct 2017 11:02:42 -0400
Received: from boksu.net-space.pl ([185.15.1.105]:33489)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1e0U93-0003IK-1y
	for grub-devel@gnu.org; Fri, 06 Oct 2017 11:02:33 -0400
Received: (from localhost user: 'dkiper' uid#4000 fake: STDIN
	(dkiper@boksu.net-space.pl)) by router-fw-old.local.net-space.pl
	id S1809928AbdJFPCa (ORCPT <rfc822;grub-devel@gnu.org>);
	Fri, 6 Oct 2017 17:02:30 +0200
Date: Fri, 6 Oct 2017 17:02:30 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: david.e.box@linux.intel.com
Subject: Re: [PATCH v2] tsc: Change default tsc calibration method to pmtimer
	on EFI systems
Message-ID: <20171006150230.GA2833@router-fw-old.local.net-space.pl>
References: <20170915223705.20758-1-david.e.box@linux.intel.com>
	<20170928205105.GB7201@router-fw-old.local.net-space.pl>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20170928205105.GB7201@router-fw-old.local.net-space.pl>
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
X-List-Received-Date: Fri, 06 Oct 2017 15:02:47 -0000

On Thu, Sep 28, 2017 at 10:51:05PM +0200, Daniel Kiper wrote:
> On Fri, Sep 15, 2017 at 03:37:05PM -0700, David E. Box wrote:
> > On efi systems, make pmtimer based tsc calibration the default over the
> > pit. This prevents Grub from hanging on Intel SoC systems that power gate
> > the pit.
> >
> > Signed-off-by: David E. Box <david.e.box@linux.intel.com>
>
> LGTM. If there are no objections I will apply this next week.

Committed!

Thanks,

Daniel

