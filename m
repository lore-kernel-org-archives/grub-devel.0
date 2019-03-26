Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1h8tBs-0005z0-3A
	for mharc-grub-devel@gnu.org; Tue, 26 Mar 2019 17:01:00 -0400
Received: from eggs.gnu.org ([209.51.188.92]:56244)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>) id 1h8tBp-0005x2-Hx
	for grub-devel@gnu.org; Tue, 26 Mar 2019 17:00:58 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>) id 1h8tBo-0002jx-Jr
	for grub-devel@gnu.org; Tue, 26 Mar 2019 17:00:57 -0400
Received: from youngberry.canonical.com ([91.189.89.112]:58318)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <cjwatson@ubuntu.com>) id 1h8tBo-0002jV-BP
	for grub-devel@gnu.org; Tue, 26 Mar 2019 17:00:56 -0400
Received: from 139.35.155.90.in-addr.arpa ([90.155.35.139]
	helo=riva.pelham.vpn.ucam.org)
	by youngberry.canonical.com with esmtpsa
	(TLS1.0:RSA_AES_256_CBC_SHA1:32) (Exim 4.76)
	(envelope-from <cjwatson@ubuntu.com>) id 1h8tBm-0001fg-Ac
	for grub-devel@gnu.org; Tue, 26 Mar 2019 21:00:54 +0000
Received: from ns1.pelham.vpn.ucam.org ([172.20.153.2] helo=riva.ucam.org)
	by riva.pelham.vpn.ucam.org with esmtp (Exim 4.89)
	(envelope-from <cjwatson@ubuntu.com>) id 1h8tBl-0001Qx-KE
	for grub-devel@gnu.org; Tue, 26 Mar 2019 21:00:53 +0000
Date: Tue, 26 Mar 2019 21:00:53 +0000
From: Colin Watson <cjwatson@ubuntu.com>
To: grub-devel@gnu.org
Subject: Re: GRUB version numbering.
Message-ID: <20190326210053.2eg5c2sbwumgq5ti@riva.ucam.org>
References: <f82b1115-90ce-f2ba-7834-6455d05c66e1@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <f82b1115-90ce-f2ba-7834-6455d05c66e1@gmail.com>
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
X-List-Received-Date: Tue, 26 Mar 2019 21:00:58 -0000

On Tue, Mar 26, 2019 at 11:32:36AM -0500, Bruce Dubbs wrote:
> May I suggest that the number of changes introduced in the last two years
> indicate a more substantive number bump.  Generally most open source
> packages have a numbering scheme in the form of major.minor.patch.
> 
> Would the changes introduced be sufficient to create the next stable version
> to be 3.0.0?  Or perhaps 2.1.0?  This would provide users an indication of
> the scope of the change just by looking at the version number.

I have no real opinion on the rest of it, but it shouldn't be 3.0.0: to
many people that would suggest changes that break compatibility, which
really isn't the case, certainly nothing like the change from GRUB 1 to
GRUB 2.  (Yes, it doesn't have to be this way, and e.g. the Linux kernel
is big enough that it can get away with defining its own conventions,
but I don't think it would be a good choice for us.)

-- 
Colin Watson                                       [cjwatson@ubuntu.com]

