Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VZEoB-0003ee-Lk
	for mharc-grub-devel@gnu.org; Thu, 24 Oct 2013 02:54:15 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:39379)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <jbeulich@suse.com>) id 1VZEo4-0003eU-JF
	for grub-devel@gnu.org; Thu, 24 Oct 2013 02:54:14 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <jbeulich@suse.com>) id 1VZEnx-00067W-6s
	for grub-devel@gnu.org; Thu, 24 Oct 2013 02:54:08 -0400
Received: from nat28.tlf.novell.com ([130.57.49.28]:46760)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <jbeulich@suse.com>) id 1VZEnw-000672-UH
	for grub-devel@gnu.org; Thu, 24 Oct 2013 02:54:01 -0400
Received: from EMEA1-MTA by nat28.tlf.novell.com
	with Novell_GroupWise; Thu, 24 Oct 2013 07:53:58 +0100
Message-Id: <5268D21502000078000A577A@nat28.tlf.novell.com>
X-Mailer: Novell GroupWise Internet Agent 12.0.2 
Date: Thu, 24 Oct 2013 07:53:57 +0100
From: "Jan Beulich" <jbeulich@suse.com>
To: <phcoder@gmail.com>,<grub-devel@gnu.org>
Subject: Re: [Xen-devel] EFI and multiboot2 devlopment work for Xen
References: <20131021185758.GD3626@debian70-amd64.local.net-space.pl>
	<1382433990.1657.66.camel@hastur.hellion.org.uk>
	<5266620602000078000FCA48@nat28.tlf.novell.com>
	<1382435127.1657.70.camel@hastur.hellion.org.uk>
	<526668A502000078000FCA7B@nat28.tlf.novell.com>
	<20131022134252.GA27302@phenom.dumpdata.com>
	<1382449985.18283.12.camel@hastur.hellion.org.uk>
	<20131022140947.GA17829@phenom.dumpdata.com>
	<1382451868.18283.21.camel@hastur.hellion.org.uk>
	<1382455358.18283.31.camel@hastur.hellion.org.uk>
	<20131022162632.GB19189@phenom.dumpdata.com>
	<1382517150.22417.21.camel@hastur.hellion.org.uk>
	<526803E902000078000A56D3@nat28.tlf.novell.com>
	<52680103.50601@gmail.com>
In-Reply-To: <52680103.50601@gmail.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.4.x
X-Received-From: 130.57.49.28
Cc: mjg59@srcf.ucam.org, keir@xen.org, david.woodhouse@intel.com,
	stefano.stabellini@eu.citrix.com, daniel.kiper@oracle.com,
	linux-kernel@vger.kernel.org, xen-devel@lists.xen.org,
	ross.philipson@citrix.com, boris.ostrovsky@oracle.com,
	richard.l.maliszewski@intel.com, ian.campbell@citrix.com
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
X-List-Received-Date: Thu, 24 Oct 2013 06:54:14 -0000

>>> Vladimir =27=CF=86-coder/phcoder=27 Serbinenko<phcoder=40gmail.com> =
10/23/13 7:02 PM >>>
>> GrUB - which iiuc stays in memory
>> after transferring control - could export its file system support to =
its
>> descendants).
>
>Xen shouldn=27t need to load any file after multiboot2 entry point. The
>needed files would already be in memory with pointers to them passed.

I should have said =22to its chainloaded descendants=22.

>If you insist on being able to load directly from EFI, then IMO the best
>way is to have a PE executable with one of sections containing Xen and
>code which would load remaining files to memory and call common entry =
point.

I think you=27ve been told before - this is what has been working already =
for quite
some time.

Jan


