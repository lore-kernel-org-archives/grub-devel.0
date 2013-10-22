Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VYchk-0008R9-Ft
	for mharc-grub-devel@gnu.org; Tue, 22 Oct 2013 10:13:04 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:33899)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <Ian.Campbell@citrix.com>) id 1VYYWw-0006nI-4F
	for grub-devel@gnu.org; Tue, 22 Oct 2013 05:45:42 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <Ian.Campbell@citrix.com>) id 1VYYWq-0004SG-1c
	for grub-devel@gnu.org; Tue, 22 Oct 2013 05:45:37 -0400
Received: from smtp02.citrix.com ([66.165.176.63]:25115)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <Ian.Campbell@citrix.com>) id 1VYYWp-0004Ru-Pa
	for grub-devel@gnu.org; Tue, 22 Oct 2013 05:45:31 -0400
X-IronPort-AV: E=Sophos;i="4.93,547,1378857600"; d="scan'208";a="63272525"
Received: from accessns.citrite.net (HELO FTLPEX01CL03.citrite.net)
	([10.9.154.239])
	by FTLPIPO02.CITRIX.COM with ESMTP; 22 Oct 2013 09:45:30 +0000
Received: from [127.0.0.1] (10.80.16.47) by smtprelay.citrix.com
	(10.13.107.80) with Microsoft SMTP Server id 14.2.342.4;
	Tue, 22 Oct 2013 05:45:29 -0400
Message-ID: <1382435127.1657.70.camel@hastur.hellion.org.uk>
Subject: Re: EFI and multiboot2 devlopment work for Xen
From: Ian Campbell <ian.campbell@citrix.com>
To: Jan Beulich <JBeulich@suse.com>
Date: Tue, 22 Oct 2013 10:45:27 +0100
In-Reply-To: <5266620602000078000FCA48@nat28.tlf.novell.com>
References: <20131021125756.GA3626@debian70-amd64.local.net-space.pl>
	<20131021135437.GD1283@fenchurch.internal.datastacks.com>
	<20131021185758.GD3626@debian70-amd64.local.net-space.pl>
	<1382433990.1657.66.camel@hastur.hellion.org.uk>
	<5266620602000078000FCA48@nat28.tlf.novell.com>
Content-Type: text/plain; charset="UTF-8"
X-Mailer: Evolution 3.4.4-4+b1 
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
X-DLP: MIA2
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 66.165.176.63
X-Mailman-Approved-At: Tue, 22 Oct 2013 10:13:01 -0400
Cc: grub-devel@gnu.org, keir@xen.org, david.woodhouse@intel.com,
	stefano.stabellini@eu.citrix.com, Daniel Kiper <daniel.kiper@oracle.com>,
	linux-kernel@vger.kernel.org, xen-devel@lists.xen.org,
	ross.philipson@citrix.com, boris.ostrovsky@oracle.com,
	richard.l.maliszewski@intel.com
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
X-List-Received-Date: Tue, 22 Oct 2013 09:45:43 -0000

On Tue, 2013-10-22 at 10:31 +0100, Jan Beulich wrote:
> >>> On 22.10.13 at 11:26, Ian Campbell <ian.campbell@citrix.com> wrote:
> > AIUI "efilinux" is somewhat badly named and does not use the Linux Boot
> > Protocol (i.e. the (b)zImage stuff with real mode entry point) either.
> > It actually loads and executes the kernel binary as a PE/COFF executable
> > (the native UEFI binary executable format). xen.efi is a PE/COFF binary
> > too and could equally well be launched by linuxefi in this way.
> 
> Except that unless I'm mistaken "linuxefi" still expects to find certain
> Linux-specific internal data structures inside the PE image, which I
> don't see us wanting to be emulating. That's the main difference to
> "chainloader" afaict.

Ah, I'd been led to believe it was just the lack of a call to
ExitBootServices, but I didn't check. What you say sounds completely
plausible.

Do you know what sort of Linux specific data structures are we talking
about?

Ian.


