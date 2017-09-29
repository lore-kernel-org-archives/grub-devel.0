Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1dy1kY-0003dM-GZ
	for mharc-grub-devel@gnu.org; Fri, 29 Sep 2017 16:19:06 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:50291)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <prvs=438b3a663=roger.pau@citrix.com>)
	id 1dxyl0-0003YA-3a
	for grub-devel@gnu.org; Fri, 29 Sep 2017 13:07:23 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <prvs=438b3a663=roger.pau@citrix.com>)
	id 1dxykw-00046m-RV
	for grub-devel@gnu.org; Fri, 29 Sep 2017 13:07:22 -0400
Received: from smtp.eu.citrix.com ([185.25.65.24]:15467)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_ARCFOUR_SHA1:16) (Exim 4.71)
	(envelope-from <prvs=438b3a663=roger.pau@citrix.com>)
	id 1dxykw-00045q-Fs
	for grub-devel@gnu.org; Fri, 29 Sep 2017 13:07:18 -0400
X-IronPort-AV: E=Sophos;i="5.42,453,1500940800"; d="scan'208";a="53731516"
Date: Fri, 29 Sep 2017 18:07:14 +0100
From: Roger Pau =?iso-8859-1?Q?Monn=E9?= <roger.pau@citrix.com>
To: Boris Ostrovsky <boris.ostrovsky@oracle.com>
CC: Juergen Gross <jgross@suse.com>, The development of GNU GRUB
	<grub-devel@gnu.org>, Daniel Kiper <daniel.kiper@oracle.com>, xen-devel
	<xen-devel@lists.xenproject.org>
Subject: Re: [Xen-devel] Xen PVH support in grub2
Message-ID: <20170929170714.gmejwoww3ybecman@dhcp-3-128.uk.xensource.com>
References: <11dda1ae-5b70-41fe-a592-39750a74e5d7@suse.com>
	<20170929152439.iibhzqtwfmqi4yx2@dhcp-3-128.uk.xensource.com>
	<230ef18e-6739-58c6-1f95-b04e7245beaf@suse.com>
	<20170929155104.45wv3c7civz6uif6@dhcp-3-128.uk.xensource.com>
	<74f11822-4471-9462-ae84-ee57fe216ffc@oracle.com>
MIME-Version: 1.0
Content-Type: text/plain; charset="iso-8859-1"
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <74f11822-4471-9462-ae84-ee57fe216ffc@oracle.com>
User-Agent: NeoMutt/20170912 (1.9.0)
X-ClientProxiedBy: AMSPEX02CAS02.citrite.net (10.69.22.113) To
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
X-List-Received-Date: Fri, 29 Sep 2017 17:07:23 -0000

On Fri, Sep 29, 2017 at 05:02:48PM +0000, Boris Ostrovsky wrote:
> On 09/29/2017 11:51 AM, Roger Pau Monné wrote:
> > On Fri, Sep 29, 2017 at 03:33:58PM +0000, Juergen Gross wrote:
> >> On 29/09/17 17:24, Roger Pau Monné wrote:
> >>> On Fri, Sep 29, 2017 at 02:46:53PM +0000, Juergen Gross wrote:
> >>> Then, I also wonder whether it would make sense for this grub to load
> >>> the kernel using the PVH entry point or the native entry point. Would
> >>> it be possible to boot a Linux kernel up to the point where cpuid can
> >>> be used inside of a PVH container?
> >> I don't think today's Linux allows that. This has been discussed
> >> very thoroughly at the time Boris added PVH V2 support to the kernel.
> > OK, I'm not going to insist on that, but my plans for FreeBSD is to
> > make the native entry point capable of booting inside of a PVH
> > container up to the point where cpuid (or whatever method) can be used
> > to detect the environment.
> >
> > Do you recall what's preventing the native entry point from booting
> > inside of a PVH container? If certain emulated devices not present are
> > needed at early boot we could look into either replacing them with
> > other options available inside of a PVH container, or as a last resort
> > making them available on a PVH container.
> 
> Very much IIRC one of the reasons was the fact that zeropage
> (bootparams) needed to be properly formatted. And the hypercall page
> needs to be set up.

But in this case bootparams is going to be setup by grub, so it should
be fine (just like it's done on bare metal).

Couldn't the hypercall page be setup at some point during early boot?
Not sure if setting it up at the same point HVM does would be fine for
PVH?

Roger.

