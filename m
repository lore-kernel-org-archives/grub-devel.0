Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VnR1C-00019q-Dc
	for mharc-grub-devel@gnu.org; Mon, 02 Dec 2013 05:46:22 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:37414)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <Ian.Campbell@citrix.com>) id 1VnR14-00017k-JS
	for grub-devel@gnu.org; Mon, 02 Dec 2013 05:46:20 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <Ian.Campbell@citrix.com>) id 1VnR0y-0004Pj-Jn
	for grub-devel@gnu.org; Mon, 02 Dec 2013 05:46:14 -0500
Received: from smtp02.citrix.com ([66.165.176.63]:18273)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <Ian.Campbell@citrix.com>) id 1VnR0y-0004Pa-FI
	for grub-devel@gnu.org; Mon, 02 Dec 2013 05:46:08 -0500
X-IronPort-AV: E=Sophos;i="4.93,810,1378857600"; d="scan'208";a="77260976"
Received: from accessns.citrite.net (HELO FTLPEX01CL01.citrite.net)
	([10.9.154.239])
	by FTLPIPO02.CITRIX.COM with ESMTP; 02 Dec 2013 10:46:07 +0000
Received: from [10.80.2.80] (10.80.2.80) by FTLPEX01CL01.citrite.net
	(10.13.107.78) with Microsoft SMTP Server id 14.2.342.4; Mon, 2 Dec 2013
	05:46:06 -0500
Message-ID: <1385981165.7108.36.camel@kazak.uk.xensource.com>
Subject: Re: [Xen-devel] pvgrub2 is merged
From: Ian Campbell <Ian.Campbell@citrix.com>
To: Samuel Thibault <samuel.thibault@ens-lyon.org>
Date: Mon, 2 Dec 2013 10:46:05 +0000
In-Reply-To: <20131202103750.GC5756@type.mobile.lan>
References: <527EA084.6000706@gmail.com> <20131129132422.GC16321@riva.ucam.org>
	<20131129214427.02439ae0@opensuse.site>
	<1385977687.7108.11.camel@kazak.uk.xensource.com>
	<20131202103750.GC5756@type.mobile.lan>
Organization: Citrix Systems, Inc.
Content-Type: text/plain; charset="UTF-8"
X-Mailer: Evolution 3.4.4-3 
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Originating-IP: [10.80.2.80]
X-DLP: MIA1
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 66.165.176.63
Cc: Andrey Borzenkov <arvidjaar@gmail.com>, grub-devel@gnu.org,
	"xen-devel@lists.xen.org" <xen-devel@lists.xen.org>
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 02 Dec 2013 10:46:20 -0000

On Mon, 2013-12-02 at 11:37 +0100, Samuel Thibault wrote:
> Ian Campbell, le Mon 02 Dec 2013 09:48:07 +0000, a écrit :
> > On Fri, 2013-11-29 at 21:44 +0400, Andrey Borzenkov wrote:
> > > I guess this question is better asked on xen-devel. Assuming we have 64
> > > bit dom0 and try to boot 32 bit domU. Is it possible to start with
> > > loading 64 bit grub that loads 32 bit kernel and jumps to it? If yes
> > > (and in other direction too) situation becomes relatively simple.
> > 
> > AIUI it is not in general possible for a 32-bit PV guest to convert
> > itself to 64-bit or vice versa,
> 
> Indeed.  At the time of PV-grub1, we discussed about making it possible,
> but that'd be quite complex and bug-prone, so we preferred not to
> implement it.

I thought we'd concluded "impossible", but yeah ;-)

Ian.


