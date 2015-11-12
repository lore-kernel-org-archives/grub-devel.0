Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Zwu3K-0003gj-CD
	for mharc-grub-devel@gnu.org; Thu, 12 Nov 2015 10:44:46 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:40640)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <JBeulich@suse.com>) id 1Zwu3I-0003fu-BB
	for grub-devel@gnu.org; Thu, 12 Nov 2015 10:44:45 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <JBeulich@suse.com>) id 1Zwu3E-0001BV-VF
	for grub-devel@gnu.org; Thu, 12 Nov 2015 10:44:44 -0500
Received: from prv-mh.provo.novell.com ([137.65.248.74]:51388)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <JBeulich@suse.com>) id 1Zwu3E-0001At-Pk
	for grub-devel@gnu.org; Thu, 12 Nov 2015 10:44:40 -0500
Received: from INET-PRV-MTA by prv-mh.provo.novell.com
	with Novell_GroupWise; Thu, 12 Nov 2015 08:44:38 -0700
Message-Id: <5644C1F502000078000B455F@prv-mh.provo.novell.com>
X-Mailer: Novell GroupWise Internet Agent 14.0.1 
Date: Thu, 12 Nov 2015 08:44:37 -0700
From: "Jan Beulich" <JBeulich@suse.com>
To: "=?UTF-8?Q?Vladimir=20'=CF=86-coder/phcoder'=20Serbinenko?="
	<phcoder@gmail.com>
Subject: Re: [Xen-devel] Uniform commands for booting xen
References: <56449726.8090707@gmail.com>
In-Reply-To: <56449726.8090707@gmail.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x
X-Received-From: 137.65.248.74
Cc: The development of GRUB 2 <grub-devel@gnu.org>,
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
X-List-Received-Date: Thu, 12 Nov 2015 15:44:45 -0000

>>> On 12.11.15 at 14:41, <phcoder@gmail.com> wrote:
> Hello, all. I'd like to have set of commands that would boot xen on all
> platforms. I thought of following set:
>=20
> xen_hypervisor FILE XEN_OPTIONS
> xen_kernel FILE KERNEL_OPTIONS
> xen_initrd INITRD INITRD INITRD
> all initrds are concatenated.
> xen_xsm ???

xen_ucode (and we might add more going forward). I don't see
why the multiboot mechanism (kernel plus any number of modules)
can't be used, without adding any Xen-specific directives.

Jan

> On arm64 it would use the arm64 xen FDT protocol but on x86 should we
> use multiboot2 if multiboot2 header is present and multiboot otherwise?
> Or do xen devs have other preferences?




