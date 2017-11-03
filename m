Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1eAavJ-0007el-Lj
	for mharc-grub-devel@gnu.org; Fri, 03 Nov 2017 08:18:09 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:41097)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <prvs=4732e1864=roger.pau@citrix.com>)
	id 1eAavG-0007eK-Vg
	for grub-devel@gnu.org; Fri, 03 Nov 2017 08:18:07 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <prvs=4732e1864=roger.pau@citrix.com>)
	id 1eAavD-0004G8-1T
	for grub-devel@gnu.org; Fri, 03 Nov 2017 08:18:06 -0400
Received: from smtp.citrix.com.au ([103.14.252.240]:60358)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_ARCFOUR_SHA1:16) (Exim 4.71)
	(envelope-from <prvs=4732e1864=roger.pau@citrix.com>)
	id 1eAavC-0004EZ-DJ
	for grub-devel@gnu.org; Fri, 03 Nov 2017 08:18:02 -0400
X-IronPort-AV: E=Sophos;i="5.44,338,1505779200"; d="scan'208";a="106639660"
Date: Fri, 3 Nov 2017 12:17:50 +0000
From: Roger Pau =?iso-8859-1?Q?Monn=E9?= <roger.pau@citrix.com>
To: Juergen Gross <jgross@suse.com>
CC: The development of GNU GRUB <grub-devel@gnu.org>, xen-devel
	<xen-devel@lists.xenproject.org>, Daniel Kiper <daniel.kiper@oracle.com>
Subject: Re: [Xen-devel] Xen PVH support in grub2
Message-ID: <20171103121750.jztbuimjjt34efk6@dhcp-3-128.uk.xensource.com>
References: <11dda1ae-5b70-41fe-a592-39750a74e5d7@suse.com>
	<20170929152439.iibhzqtwfmqi4yx2@dhcp-3-128.uk.xensource.com>
	<230ef18e-6739-58c6-1f95-b04e7245beaf@suse.com>
	<20170929155104.45wv3c7civz6uif6@dhcp-3-128.uk.xensource.com>
	<fd4dc0be-57a3-6548-b111-7d3b324f39d3@suse.com>
MIME-Version: 1.0
Content-Type: text/plain; charset="iso-8859-1"
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <fd4dc0be-57a3-6548-b111-7d3b324f39d3@suse.com>
User-Agent: NeoMutt/20171013
X-ClientProxiedBy: AMSPEX02CAS02.citrite.net (10.69.22.113) To
	AMSPEX02CL03.citrite.net (10.69.22.127)
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 103.14.252.240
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
X-List-Received-Date: Fri, 03 Nov 2017 12:18:08 -0000

On Fri, Nov 03, 2017 at 01:00:46PM +0100, Juergen Gross wrote:
> On 29/09/17 17:51, Roger Pau Monné wrote:
> > On Fri, Sep 29, 2017 at 03:33:58PM +0000, Juergen Gross wrote:
> >> On 29/09/17 17:24, Roger Pau Monné wrote:
> >>> On Fri, Sep 29, 2017 at 02:46:53PM +0000, Juergen Gross wrote:
> >>> Then, I also wonder whether it would make sense for this grub to load
> >>> the kernel using the PVH entry point or the native entry point. Would
> >>> it be possible to boot a Linux kernel up to the point where cpuid can
> >>> be used inside of a PVH container?
> >>
> >> I don't think today's Linux allows that. This has been discussed
> >> very thoroughly at the time Boris added PVH V2 support to the kernel.
> > 
> > OK, I'm not going to insist on that, but my plans for FreeBSD is to
> > make the native entry point capable of booting inside of a PVH
> > container up to the point where cpuid (or whatever method) can be used
> > to detect the environment.
> 
> Looking more thoroughly into the Linux boot code I think this could
> work for Linux, too. But only if we can tell PVH from HVM in the guest.
> How would you do that in FreeBSD? Via flags in the boot params? This
> would the have to be done in the boot loader (e.g. grub or OVMF).

My plan was not to differentiate between HVM and PVH, but rather to
make use of the ACPI information in order to decide which devices are
available and which are not inside of a PVH guest.

For example in the FADT "IA-PC Boot Architecture Flags" field for PVH
we already set "VGA Not Present" and "CMOS RTC Not Present". There
might be other flags/fields that must be set, but I would like to
avoid having a CPUID bit or similar saying "PVH", because then Xen
will be tied to always providing the same set of devices in PVH
containers.

Roger.

