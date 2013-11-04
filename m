Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VdSID-0005iM-5J
	for mharc-grub-devel@gnu.org; Mon, 04 Nov 2013 17:06:41 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:56089)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <Stefano.Stabellini@citrix.com>) id 1VdQyn-0007Zh-Dp
	for grub-devel@gnu.org; Mon, 04 Nov 2013 15:42:38 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <Stefano.Stabellini@citrix.com>) id 1VdQyi-00021Y-G3
	for grub-devel@gnu.org; Mon, 04 Nov 2013 15:42:33 -0500
Received: from smtp02.citrix.com ([66.165.176.63]:19170)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <Stefano.Stabellini@citrix.com>) id 1VdQyi-00021B-A7
	for grub-devel@gnu.org; Mon, 04 Nov 2013 15:42:28 -0500
X-IronPort-AV: E=Sophos;i="4.93,634,1378857600"; d="scan'208";a="67891463"
Received: from accessns.citrite.net (HELO FTLPEX01CL02.citrite.net)
	([10.9.154.239])
	by FTLPIPO02.CITRIX.COM with ESMTP; 04 Nov 2013 20:42:27 +0000
Received: from ukmail1.uk.xensource.com (10.80.16.128) by smtprelay.citrix.com
	(10.13.107.79) with Microsoft SMTP Server id 14.2.342.4;
	Mon, 4 Nov 2013 15:42:26 -0500
Received: from kaball.uk.xensource.com ([10.80.2.59])	by
	ukmail1.uk.xensource.com with esmtp (Exim 4.69)	(envelope-from
	<stefano.stabellini@eu.citrix.com>)	id 1VdQyg-0005V0-JQ;
	Mon, 04 Nov 2013 20:42:26 +0000
Date: Mon, 4 Nov 2013 20:41:11 +0000
From: Stefano Stabellini <stefano.stabellini@eu.citrix.com>
X-X-Sender: sstabellini@kaball.uk.xensource.com
To: Daniel Kiper <daniel.kiper@oracle.com>
Subject: Re: Is: Wrap-up Was: Re: EFI and multiboot2 devlopment work for
 Xen
In-Reply-To: <20131030111924.GE3425@debian70-amd64.local.net-space.pl>
Message-ID: <alpine.DEB.2.02.1311042027420.26077@kaball.uk.xensource.com>
References: <20131021125756.GA3626@debian70-amd64.local.net-space.pl>
	<526599A8.9090501@gmail.com> <52663D54.2020800@gmail.com>
	<20131028162603.GA4716@phenom.dumpdata.com>
	<526EA686.70008@gmail.com>
	<526F7FC402000078000FD7BA@nat28.tlf.novell.com>
	<20131030111924.GE3425@debian70-amd64.local.net-space.pl>
User-Agent: Alpine 2.02 (DEB 1266 2009-07-14)
MIME-Version: 1.0
Content-Type: text/plain; charset="US-ASCII"
X-DLP: MIA2
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 66.165.176.63
X-Mailman-Approved-At: Mon, 04 Nov 2013 17:06:39 -0500
Cc: david.woodhouse@intel.com, arvidjaar@gmail.com, mchang@suse.com,
	Jan Beulich <JBeulich@suse.com>,
	The development of GNU GRUB <grub-devel@gnu.org>, keir@xen.org,
	shidokht.yadegari@oracle.com, seth.goldberg@oracle.com,
	ross.philipson@citrix.com, grant.likely@linaro.org,
	mchang.novell@gmail.com, mjg59@srcf.ucam.org, andre.przywara@calxeda.com,
	Ian Campbell <ian.campbell@citrix.com>, stefano.stabellini@eu.citrix.com,
	=?UTF-8?Q?Vladimir_'=CF=86-coder=2Fphcoder'_Serbinenko?=
	<phcoder@gmail.com>, boris.ostrovsky@oracle.com,
	richard.l.maliszewski@intel.com, linux-kernel@vger.kernel.org,
	xen-devel@lists.xen.org, neal.pollack@oracle.com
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
X-List-Received-Date: Mon, 04 Nov 2013 20:42:38 -0000

On Wed, 30 Oct 2013, Daniel Kiper wrote:
> Hi,
> 
> Here is a short summary of our discussion. It looks
> that we have two choices right now:
>   - chainloader,
>   - multiboot2 protocol.
> 
> chainloader solution could be implemented quite easily. Some code should be
> added for command line parsing. However, all arguments for Xen itself and
> modules must be passed as single line with special separators (e.g. ///;
> correct me if I am wrong). This thing makes that solution not very convenient,
> especially if you would like to edit boot command line directly from boot
> loader. chainloader will support PE images directly. However, it could load
> only PE image with Xen. Xen image should load all other parts but they could
> be loaded from FAT filesystem only. This works because it was implemented
> in original Xen EFI implementation. Support for secure boot and shim loader
> could be added. It was implemented by SUSE guys and is available in latest SUSE
> distros. However, it is not merged into GRUB2 upstream (like linuxefi). I do
> not know what are GRUB2 and SUSE guys plans to upstream this solution.
> 
> multiboot2 protocol requires some more changes. However, about 80% of code
> is ready. In this case Xen and modules are loaded by GRUB2 itself. It means
> that all images could be placed on any filesystem recognized by GRUB2. Options
> for Xen and modules are passed separately which simplifies command line editing
> in boot loader and parsing. multiboot2 protocol is very flexible and could be
> easily extended in the future if a need arises. Support for secure boot and
> shim loader could be added. However, it was not implemented yet. Probably
> linuxefi module could be used as a reference or even as a base for development.
> However, I do not know are there plans to support such solution by GRUB2
> community. Currently, support for native PE images signatures and GPG signatures
> is under development for GRUB2 upstream.

FYI on ARM it is possible to load a kernel as PE but at the same time
passing additional info as where the initrd or other additional binaries
have been loaded or even command line arguments. These info are passed
from the bootloader to the kernel via Device Tree.  Grant (CC'ed) might
be able to add additional details on where the code actually lives.

So on ARM I expect that we won't be needing multiboot2 after all, our
small multiboot-module protocol
(http://code.metager.de/source/xref/xen/docs/misc/arm/device-tree/booting.txt)
should be sufficient.


> Personally I prefer multiboot2 protocol solution because it is much
> more flexible and easier for use (even if it is more difficult to
> implement).

on x86 makes sense


> There is still open question that ExitBootServices() should be called by GRUB2
> loader or by loaded image itself on EFI platform. UEFI spec 2.4 states in many
> places that it is "OS loader" or "Operating System" responsibility. However,
> I think that "OS loader" should be understood as a integral piece of "Operating
> System" responsible for its load into memory without usage of any additional
> loader like GRUB2. So in this situation it looks that "Operating System" should
> call ExitBootServices() on EFI platforms instead of GRUB2. Even if we agree that
> this assumption is wrong I think that it is better to give an "Operating System"
> a choice to use boot services. This way OS could decide which source of information
> is more convenient in its case, do extra things with EFI platform support (e.g.
> get memory map directly from EFI) and call ExitBootServices() in relevant time.

I agree


> There is also third solution for issues with ExitBootServices(). In case
> of multiboot2 protocol OS could request that EFI should be left as is.
> Solution was proposed by Vladimir and I think that it makes sense. However,
> this does not solve problem with ExitBootServices() in case of other
> boot loaders/protocols. So we should take a decision accordingly to above
> considerations in regards to linux, chainloader and similar stuff.
 


