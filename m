Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ZNCbJ-0007dS-5T
	for mharc-grub-devel@gnu.org; Thu, 06 Aug 2015 00:16:17 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:60172)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <mchang@suse.com>) id 1ZNCbH-0007dL-4S
	for grub-devel@gnu.org; Thu, 06 Aug 2015 00:16:16 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <mchang@suse.com>) id 1ZNCbD-0007uW-Vq
	for grub-devel@gnu.org; Thu, 06 Aug 2015 00:16:15 -0400
Received: from victor.provo.novell.com ([137.65.250.26]:36891
	helo=prv3-mh.provo.novell.com) by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <mchang@suse.com>) id 1ZNCbD-0007tY-Oa
	for grub-devel@gnu.org; Thu, 06 Aug 2015 00:16:11 -0400
Received: from linux-dsax.tai.apac.novell.com
	(prv-ext-foundry1int.gns.novell.com [137.65.251.240])
	by prv3-mh.provo.novell.com with ESMTP (TLS encrypted);
	Wed, 05 Aug 2015 22:15:59 -0600
Date: Thu, 6 Aug 2015 12:06:32 +0800
From: Michael Chang <mchang@suse.com>
To: grub-devel@gnu.org
Subject: Re: [PATCH 0/3] fix ipv6 support
Message-ID: <20150806040632.GA12717@linux-dsax.tai.apac.novell.com>
Mail-Followup-To: grub-devel@gnu.org
References: <1438797040-1667541-1-git-send-email-jbacik@fb.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <1438797040-1667541-1-git-send-email-jbacik@fb.com>
User-Agent: Mutt/1.5.21 (2010-09-15)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x
X-Received-From: 137.65.250.26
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
X-List-Received-Date: Thu, 06 Aug 2015 04:16:16 -0000

On Wed, Aug 05, 2015 at 10:50:37AM -0700, Josef Bacik wrote:
> These patches are on top of Michael Chang's bootp6 code (which we also really
> need so it would be great if those could go in as well).  At Facebook we have
> ipv6 only clusters that we need to be able to provision over the network.  The
> current grub2 support for ipv6 is broken in a few ways.  The routing stuff
> needed to be reworked to handle talking to an ipv6 router properly.  I tried to
> not change the code too much in order to make sure I didn't regress the ipv4
> support.

Thanks for your feedback, that's very encouraging to me. :-)

The patch is still in review and need to solve some issues addressed by
Andrei. I was distracted by some other stuff later and my own server
hosted virtual machine to develope and test ipv6 was accidently broken
by system update of virtualization package. The major changes that cause
the failure seems to be qemu changes to enable ipxe UEFI option rom
which somehow did not provide ipv6 support in it's UNDI driver, along
with some other issues in edk2/ovmf itself.

Anyway boop6 patches seems to be innocent to the new problem I have and
can continue the work by not loading iPXE UEFI option rom from qemu. To
whom who may be interested here is libvirt guest config I use to disable
option rom and use edk2's network stack.

    <interface type='network'>
      <rom bar='off'/>
    </interface>

I will continue on working on the patches and follow through review for
the patch set with upstream.

Thanks.
Michael

