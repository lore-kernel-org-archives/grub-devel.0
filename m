Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1h08Ms-0007ts-05
	for mharc-grub-devel@gnu.org; Sat, 02 Mar 2019 12:24:10 -0500
Received: from eggs.gnu.org ([209.51.188.92]:39104)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>) id 1h08Mq-0007tj-6t
	for grub-devel@gnu.org; Sat, 02 Mar 2019 12:24:08 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>) id 1h08Mp-0004vP-FT
	for grub-devel@gnu.org; Sat, 02 Mar 2019 12:24:08 -0500
Received: from youngberry.canonical.com ([91.189.89.112]:46227)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <cjwatson@ubuntu.com>) id 1h08Mp-0004u2-94
	for grub-devel@gnu.org; Sat, 02 Mar 2019 12:24:07 -0500
Received: from 139.35.155.90.in-addr.arpa ([90.155.35.139]
	helo=riva.pelham.vpn.ucam.org)
	by youngberry.canonical.com with esmtpsa
	(TLS1.0:RSA_AES_256_CBC_SHA1:32) (Exim 4.76)
	(envelope-from <cjwatson@ubuntu.com>) id 1h08Mm-0008Cr-1k
	for grub-devel@gnu.org; Sat, 02 Mar 2019 17:24:04 +0000
Received: from ns1.pelham.vpn.ucam.org ([172.20.153.2] helo=riva.ucam.org)
	by riva.pelham.vpn.ucam.org with esmtp (Exim 4.89)
	(envelope-from <cjwatson@ubuntu.com>) id 1h08MO-000352-FM
	for grub-devel@gnu.org; Sat, 02 Mar 2019 17:23:40 +0000
Date: Sat, 2 Mar 2019 17:23:40 +0000
From: Colin Watson <cjwatson@ubuntu.com>
To: grub-devel@gnu.org
Subject: Rules for committers? (was Re: [PATCH v2] Fix syslinux_test in
	out-of-tree builds)
Message-ID: <20190302172339.cj6gr2f43j3sl7j2@riva.ucam.org>
References: <20190227102630.ewphb6fxf36lmusu@riva.ucam.org>
	<20190301115237.k3di2l65m2jfnhn4@tomti.i.net-space.pl>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20190301115237.k3di2l65m2jfnhn4@tomti.i.net-space.pl>
User-Agent: NeoMutt/20170113 (1.7.2)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x
X-Received-From: 91.189.89.112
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
X-List-Received-Date: Sat, 02 Mar 2019 17:24:08 -0000

On Fri, Mar 01, 2019 at 12:52:37PM +0100, Daniel Kiper wrote:
> On Wed, Feb 27, 2019 at 10:26:30AM +0000, Colin Watson wrote:
> > Signed-off-by: Colin Watson <cjwatson@ubuntu.com>
> 
> Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

This reminds me: as somebody who has direct GRUB commit access but
hasn't used it much directly since the new maintenance team took the
reins, can I ask if there are established rules written down for how we
should be using our commit access these days?  It seems that it would
probably be more efficient if those of us who have commit access were to
push our own patches once they've been suitably reviewed rather than
relying on the smaller team of maintainers to do it.

Is the rule basically "has a Reviewed-by from a maintainer", or is it
more liberal than that?

Also, it would be good if this sort of thing were written down in
docs/grub-dev.texi rather than just in a mailing list response.  (I'd be
happy to try to polish a mailing list response into a patch to the
developer manual, though.)

-- 
Colin Watson                                       [cjwatson@ubuntu.com]

