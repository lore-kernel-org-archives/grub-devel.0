Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1eAgqq-0004Hx-6X
	for mharc-grub-devel@gnu.org; Fri, 03 Nov 2017 14:37:56 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:54785)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <prvs=4732e1864=roger.pau@citrix.com>)
	id 1eAgqn-0004G6-Ev
	for grub-devel@gnu.org; Fri, 03 Nov 2017 14:37:54 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <prvs=4732e1864=roger.pau@citrix.com>)
	id 1eAgqk-0007Nw-Dj
	for grub-devel@gnu.org; Fri, 03 Nov 2017 14:37:53 -0400
Received: from smtp.citrix.com.au ([103.14.252.240]:60128)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_ARCFOUR_SHA1:16) (Exim 4.71)
	(envelope-from <prvs=4732e1864=roger.pau@citrix.com>)
	id 1eAgqj-0007Ij-Og
	for grub-devel@gnu.org; Fri, 03 Nov 2017 14:37:50 -0400
X-IronPort-AV: E=Sophos;i="5.44,339,1505779200"; d="scan'208";a="106644640"
Date: Fri, 3 Nov 2017 18:37:38 +0000
From: Roger Pau =?iso-8859-1?Q?Monn=E9?= <roger.pau@citrix.com>
To: Juergen Gross <jgross@suse.com>
CC: Boris Ostrovsky <boris.ostrovsky@oracle.com>, The development of GNU GRUB
	<grub-devel@gnu.org>, Daniel Kiper <daniel.kiper@oracle.com>, xen-devel
	<xen-devel@lists.xenproject.org>
Subject: Re: [Xen-devel] Xen PVH support in grub2
Message-ID: <20171103183738.ball4ynnnu6ijq65@dhcp-3-128.uk.xensource.com>
References: <7d4ea582-e936-35bf-fadb-58e11b1315ee@suse.com>
	<20171103140722.lrlokgese4mttojs@dhcp-3-128.uk.xensource.com>
	<ce48c908-2dfc-828e-7074-d1dbdff44688@suse.com>
	<e7160afa-36d5-cb23-c54e-613ea167c52d@oracle.com>
	<25996301-31b8-a9d9-90d0-5221292801c4@suse.com>
	<92edc5f4-3ab0-1010-0a7d-b27b78f8eb6b@oracle.com>
	<82a3aa2a-dc63-01c0-737c-8c0529850d6d@suse.com>
	<3c916549-7f0c-b676-4bbe-08be68534afe@suse.com>
	<85903a23-a8eb-09cf-7858-f0b8a73bc2f9@oracle.com>
	<fceea314-cbed-6a6e-ffe4-34410793e20c@suse.com>
MIME-Version: 1.0
Content-Type: text/plain; charset="us-ascii"
Content-Disposition: inline
In-Reply-To: <fceea314-cbed-6a6e-ffe4-34410793e20c@suse.com>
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
X-List-Received-Date: Fri, 03 Nov 2017 18:37:54 -0000

On Fri, Nov 03, 2017 at 07:23:50PM +0100, Juergen Gross wrote:
> On 03/11/17 19:19, Boris Ostrovsky wrote:
> > On 11/03/2017 02:05 PM, Juergen Gross wrote:
> >>
> >> So again the question: how to tell whether we are PVH or HVM in
> >> init_hypervisor_platform()? ACPi tables are scanned way later...
> > 
> > Can we make grub/OVMF append a boot option?
> > 
> > Or set setup_header.hardware_subarch to something? We already have
> > X86_SUBARCH_XEN but it is only used by PV.  Or we might be able to use
> > hardware_subarch_data (will need to get a buy-in from x86 maintainers, I
> > think).
> 
> But wouldn't this break the idea to reuse the native boot paths in
> grub/OVMF without further modifications?
> 
> I'd rather have a way to ask the hypervisor whether we are in PVH mode
> (e.g. via CPUID or a hypercall to test for a devicemodel having itself
> registered).

Keep in mind that from Xen's PoV PVH is just a HVM guest. Xen
currently keeps a bitmap of the emulated devices that are available to
a guest, but that's so far an internal field. We could consider
exporting this on a cpuid leaf, but then we need to make it a fixed
ABI.

Maybe we can make a list of platform devices that are not available on
PVH and that Linux assumes to be present?

Roger.

