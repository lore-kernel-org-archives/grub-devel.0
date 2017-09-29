Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1dy1kY-0003cd-29
	for mharc-grub-devel@gnu.org; Fri, 29 Sep 2017 16:19:06 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:54113)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <prvs=438b3a663=roger.pau@citrix.com>)
	id 1dxx9x-0008C7-EH
	for grub-devel@gnu.org; Fri, 29 Sep 2017 11:25:07 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <prvs=438b3a663=roger.pau@citrix.com>)
	id 1dxx9u-0000IQ-CP
	for grub-devel@gnu.org; Fri, 29 Sep 2017 11:25:01 -0400
Received: from smtp.eu.citrix.com ([185.25.65.24]:15738)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_ARCFOUR_SHA1:16) (Exim 4.71)
	(envelope-from <prvs=438b3a663=roger.pau@citrix.com>)
	id 1dxx9u-0000HP-3A
	for grub-devel@gnu.org; Fri, 29 Sep 2017 11:24:58 -0400
X-IronPort-AV: E=Sophos;i="5.42,453,1500940800"; d="scan'208";a="53724040"
Date: Fri, 29 Sep 2017 16:24:39 +0100
From: Roger Pau =?iso-8859-1?Q?Monn=E9?= <roger.pau@citrix.com>
To: Juergen Gross <jgross@suse.com>
CC: The development of GNU GRUB <grub-devel@gnu.org>, xen-devel
	<xen-devel@lists.xenproject.org>, Daniel Kiper <daniel.kiper@oracle.com>
Subject: Re: [Xen-devel] Xen PVH support in grub2
Message-ID: <20170929152439.iibhzqtwfmqi4yx2@dhcp-3-128.uk.xensource.com>
References: <11dda1ae-5b70-41fe-a592-39750a74e5d7@suse.com>
MIME-Version: 1.0
Content-Type: text/plain; charset="us-ascii"
Content-Disposition: inline
In-Reply-To: <11dda1ae-5b70-41fe-a592-39750a74e5d7@suse.com>
User-Agent: NeoMutt/20170912 (1.9.0)
X-ClientProxiedBy: AMSPEX02CAS01.citrite.net (10.69.22.112) To
	AMSPEX02CL02.citrite.net (10.69.22.126)
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 185.25.65.24
X-Mailman-Approved-At: Fri, 29 Sep 2017 16:19:04 -0400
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
X-List-Received-Date: Fri, 29 Sep 2017 15:25:07 -0000

On Fri, Sep 29, 2017 at 02:46:53PM +0000, Juergen Gross wrote:
> I'm thinking about to add support for Xen PVH guests to grub2.
> 
> Basically I see two options how to do it:
> 
> a) add PVH support to current grub.xen (both, 32- and 64-bit), in
>    order to use the same grub binary for either pv-domains or
>    pvh-domains
> b) create a new variant grub.xenpvh capable only to boot pvh-domains
> 
> Are there any preferences which way to go?

IMHO, it should be possible to create a grub binary that can be loaded
in PVH mode but that's not tied to a specific bitness. Let's avoid
having a grub32 and grub64, that's not needed at all for PVH.

Then, I also wonder whether it would make sense for this grub to load
the kernel using the PVH entry point or the native entry point. Would
it be possible to boot a Linux kernel up to the point where cpuid can
be used inside of a PVH container?

Thanks, Roger.

