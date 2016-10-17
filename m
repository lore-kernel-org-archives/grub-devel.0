Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1bw1qC-0002nA-M3
	for mharc-grub-devel@gnu.org; Mon, 17 Oct 2016 02:56:08 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:39109)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1bw1qA-0002mc-5x
	for grub-devel@gnu.org; Mon, 17 Oct 2016 02:56:07 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1bw1q7-00016N-5K
	for grub-devel@gnu.org; Mon, 17 Oct 2016 02:56:06 -0400
Received: from boksu.net-space.pl ([185.15.1.105]:50752)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1bw1q6-00014l-RP
	for grub-devel@gnu.org; Mon, 17 Oct 2016 02:56:03 -0400
Received: (from localhost user: 'dkiper' uid#4000 fake: STDIN
	(dkiper@boksu.net-space.pl)) by router-fw-old.local.net-space.pl
	id S1634103AbcJQGw6 (ORCPT <rfc822;grub-devel@gnu.org>);
	Mon, 17 Oct 2016 08:52:58 +0200
Date: Mon, 17 Oct 2016 08:52:58 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: jgross@suse.com
Cc: phcoder@gmail.com, mchang@suse.com, daniel.kiper@oracle.com,
	xen-devel@lists.xen.org, grub-devel@gnu.org
Subject: Re: [Xen-devel] [PATCH v7 00/11] grub-xen: support booting huge
	pv-domains
Message-ID: <20161017065258.GA23035@router-fw-old.local.net-space.pl>
References: <1456997896-14063-1-git-send-email-jgross@suse.com>
	<5734163F.6010801@suse.com> <577A3B6D.7060509@suse.com>
	<20160704105339.GU24249@olila.local.net-space.pl>
	<4ac984e2-9a8a-a2d3-dc49-877337701711@suse.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <4ac984e2-9a8a-a2d3-dc49-877337701711@suse.com>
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
X-List-Received-Date: Mon, 17 Oct 2016 06:56:07 -0000

On Tue, Oct 11, 2016 at 04:00:58PM +0200, Juergen Gross wrote:
> On 04/07/16 12:53, Daniel Kiper wrote:
> > On Mon, Jul 04, 2016 at 12:33:17PM +0200, Juergen Gross wrote:
> >> On 12/05/16 07:35, Juergen Gross wrote:
> >>> Gentle ping...
> >>
> >> Okay, now 4 months since posting the last version. Could it please be
> >> included in a more timely manner?
> > 
> > Juergen and others, please be patient a bit longer. GNU, current maintainer,
> > others and I are working on improving GRUB2 maintenance. It will take some
> > time (2-4 weeks). We will drop more info when everything is established.
> > 
> > Stay tuned...
> 
> Okay, 14 weeks have passed since then. Anything new?

I am clearing my backlog and I am going to commit all waiting patches,
including yours, in 2-3 weeks. Sorry for delays.

Daniel

