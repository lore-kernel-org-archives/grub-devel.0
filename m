Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VYchn-0008W0-5V
	for mharc-grub-devel@gnu.org; Tue, 22 Oct 2013 10:13:07 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:33361)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <JBeulich@suse.com>) id 1VYcfX-00071Z-Hl
	for grub-devel@gnu.org; Tue, 22 Oct 2013 10:10:52 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <JBeulich@suse.com>) id 1VYcfS-0003K6-KP
	for grub-devel@gnu.org; Tue, 22 Oct 2013 10:10:47 -0400
Received: from nat28.tlf.novell.com ([130.57.49.28]:43752)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <JBeulich@suse.com>) id 1VYcfR-0003JN-Mc
	for grub-devel@gnu.org; Tue, 22 Oct 2013 10:10:42 -0400
Received: from EMEA1-MTA by nat28.tlf.novell.com
	with Novell_GroupWise; Tue, 22 Oct 2013 15:10:34 +0100
Message-Id: <5266A37802000078000FCB2D@nat28.tlf.novell.com>
X-Mailer: Novell GroupWise Internet Agent 12.0.2 
Date: Tue, 22 Oct 2013 15:10:32 +0100
From: "Jan Beulich" <JBeulich@suse.com>
To: "Ian Campbell" <ian.campbell@citrix.com>,
	"Konrad Rzeszutek Wilk" <konrad.wilk@oracle.com>
Subject: Re: EFI and multiboot2 devlopment work for Xen
References: <20131021125756.GA3626@debian70-amd64.local.net-space.pl>
	<20131021135437.GD1283@fenchurch.internal.datastacks.com>
	<20131021185758.GD3626@debian70-amd64.local.net-space.pl>
	<1382433990.1657.66.camel@hastur.hellion.org.uk>
	<5266620602000078000FCA48@nat28.tlf.novell.com>
	<1382435127.1657.70.camel@hastur.hellion.org.uk>
	<526668A502000078000FCA7B@nat28.tlf.novell.com>
	<20131022134252.GA27302@phenom.dumpdata.com>
	<1382449985.18283.12.camel@hastur.hellion.org.uk>
In-Reply-To: <1382449985.18283.12.camel@hastur.hellion.org.uk>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.4.x
X-Received-From: 130.57.49.28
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
X-List-Received-Date: Tue, 22 Oct 2013 14:10:52 -0000

>>> On 22.10.13 at 15:53, Ian Campbell <ian.campbell@citrix.com> wrote:
> On Tue, 2013-10-22 at 09:42 -0400, Konrad Rzeszutek Wilk wrote:
>=20
>> Looking at the Fedora GRUB2 source, the 'struct linux_kernel_header' =
is=20
> defined
>> in the linux/Documentation/x86/boot.txt and hpa is pretty strict
>> about making it backwards compatible. It also seems to support Xen!
>>=20
>> (Interestingly enough we do have this structure in the code: see
>> setup_header in arch/x86/bzimage.c)
>=20
> There will be another usage in tools/libxc/...bzimage too
>=20
> FWIW I think we only use this stuff for the magic number/version and the
> payload_offset/length fields, which we do in order to extract the
> payload (ELF file) for booting dom0 and domU. It's not AFAIK used for
> booting Xen itself or lets say, that's not why I added it ;-)).

Indeed, we only use this to handle bzImage type kernels.

Jan


