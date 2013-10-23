Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VZ18D-00081b-J8
	for mharc-grub-devel@gnu.org; Wed, 23 Oct 2013 12:18:01 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:58362)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <jbeulich@suse.com>) id 1VZ187-00080X-NL
	for grub-devel@gnu.org; Wed, 23 Oct 2013 12:18:00 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <jbeulich@suse.com>) id 1VZ183-0003Kv-9F
	for grub-devel@gnu.org; Wed, 23 Oct 2013 12:17:55 -0400
Received: from nat28.tlf.novell.com ([130.57.49.28]:38982)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <jbeulich@suse.com>) id 1VZ182-0003Kh-Vv
	for grub-devel@gnu.org; Wed, 23 Oct 2013 12:17:51 -0400
Received: from EMEA1-MTA by nat28.tlf.novell.com
	with Novell_GroupWise; Wed, 23 Oct 2013 17:17:49 +0100
Message-Id: <526804BC02000078000A56E4@nat28.tlf.novell.com>
X-Mailer: Novell GroupWise Internet Agent 12.0.2 
Date: Wed, 23 Oct 2013 17:17:48 +0100
From: "Jan Beulich" <jbeulich@suse.com>
To: <ian.campbell@citrix.com>,<konrad.wilk@oracle.com>
Subject: Re: [Xen-devel] EFI and multiboot2 devlopment work for Xen
References: <5266620602000078000FCA48@nat28.tlf.novell.com>
	<1382435127.1657.70.camel@hastur.hellion.org.uk>
	<526668A502000078000FCA7B@nat28.tlf.novell.com>
	<20131022134252.GA27302@phenom.dumpdata.com>
	<1382449985.18283.12.camel@hastur.hellion.org.uk>
	<20131022140947.GA17829@phenom.dumpdata.com>
	<1382451868.18283.21.camel@hastur.hellion.org.uk>
	<1382455358.18283.31.camel@hastur.hellion.org.uk>
	<20131022162632.GB19189@phenom.dumpdata.com>
	<1382517150.22417.21.camel@hastur.hellion.org.uk>
	<20131023131348.GA23898@phenom.dumpdata.com>
In-Reply-To: <20131023131348.GA23898@phenom.dumpdata.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.4.x
X-Received-From: 130.57.49.28
Cc: grub-devel@gnu.org, keir@xen.org, david.woodhouse@intel.com,
	stefano.stabellini@eu.citrix.com, daniel.kiper@oracle.com,
	linux-kernel@vger.kernel.org, mjg59@srcf.ucam.org,
	xen-devel@lists.xen.org, ross.philipson@citrix.com,
	boris.ostrovsky@oracle.com, richard.l.maliszewski@intel.com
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
X-List-Received-Date: Wed, 23 Oct 2013 16:18:00 -0000

>>> Konrad Rzeszutek Wilk <konrad.wilk@oracle.com> 10/23/13 3:15 PM >>>
>On Wed, Oct 23, 2013 at 09:32:30AM +0100, Ian Campbell wrote:
>> Am I correct that xen.efi today can be loaded from grub today using the
>> chainload command? Whereupon it will parse the xen.cfg and load the =
dom0
>> kernel and load things from FAT etc and everything just works. IOW
>>         UEFI -> chainload(Xen)
>> and
>>         UEFI -> chainload(grub) -> chainload(Xen)
>> work equivalently from the POV of Xen?
>
>Yes. However it does require the user to know the magic values in the Xen
>configuration file and setup the chainload stanze correctly. That means
>if a user wishes to modify some of the bootup options they have to modify
>the Xen configuration file. No runtime changes.

Not necessarily - there's no reason for it being impossible to specify =
options
in the GrUB entry, nor for option added on the GrUB prompt (or its =
graphical
equivalent) to be passed to the chain loaded binary. If that doesn't =
already
work, it can't be really hard to implement.

Jan


