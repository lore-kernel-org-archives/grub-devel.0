Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1epElu-00039T-J6
	for mharc-grub-devel@gnu.org; Fri, 23 Feb 2018 09:56:26 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:33772)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1epEls-00037z-Kd
	for grub-devel@gnu.org; Fri, 23 Feb 2018 09:56:25 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1epElp-00011w-F3
	for grub-devel@gnu.org; Fri, 23 Feb 2018 09:56:24 -0500
Received: from boksu.net-space.pl ([185.15.1.105]:49930)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1epElp-0000yt-3r
	for grub-devel@gnu.org; Fri, 23 Feb 2018 09:56:21 -0500
Received: (from localhost user: 'dkiper' uid#4000 fake: STDIN
	(dkiper@boksu.net-space.pl)) by router-fw-old.local.net-space.pl
	id S1828669AbeBWO4T (ORCPT <rfc822;grub-devel@gnu.org>);
	Fri, 23 Feb 2018 15:56:19 +0100
Date: Fri, 23 Feb 2018 15:56:19 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Daniel Kiper <dkiper@net-space.pl>
Cc: Peter Jones <pjones@redhat.com>, grub-devel@gnu.org
Subject: Re: [PATCH v3 7/7] .mod files: Strip annobin annotations and
	.eh_frame, and their relocations
Message-ID: <20180223145619.GH29566@router-fw-old.local.net-space.pl>
References: <20180221201833.prjf4yvfldjltptp@redhat.com>
	<20180221202029.31419-1-pjones@redhat.com>
	<20180221202029.31419-7-pjones@redhat.com>
	<20180223145449.GG29566@router-fw-old.local.net-space.pl>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20180223145449.GG29566@router-fw-old.local.net-space.pl>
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
X-List-Received-Date: Fri, 23 Feb 2018 14:56:25 -0000

On Fri, Feb 23, 2018 at 03:54:49PM +0100, Daniel Kiper wrote:
> On Wed, Feb 21, 2018 at 03:20:29PM -0500, Peter Jones wrote:
> > This way debuginfo built from the .module will still include this
> > information, but the final result won't have the data we don't actually
> > need in the modules, either on-disk, loaded at runtime, or in prebuilt
> > images.
> >
> > Signed-off-by: Peter Jones <pjones@redhat.com>
>
> Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

If there are no objections I will apply this patch series by the end of next week.

Daniel

