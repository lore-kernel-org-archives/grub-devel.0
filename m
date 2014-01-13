Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1W2mKZ-0006WI-9O
	for mharc-grub-devel@gnu.org; Mon, 13 Jan 2014 13:33:47 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:36424)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>) id 1W2mKX-0006W3-Ca
	for grub-devel@gnu.org; Mon, 13 Jan 2014 13:33:46 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>) id 1W2mKW-0006oq-He
	for grub-devel@gnu.org; Mon, 13 Jan 2014 13:33:45 -0500
Received: from v6.chiark.greenend.org.uk ([2001:ba8:1e3::]:34183
	helo=chiark.greenend.org.uk) by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>) id 1W2mKW-0006og-BH
	for grub-devel@gnu.org; Mon, 13 Jan 2014 13:33:44 -0500
Received: from [172.20.153.9] (helo=riva.pelham.vpn.ucam.org)
	by chiark.greenend.org.uk (Debian Exim 4.72 #1) with esmtps
	(return-path cjwatson@ubuntu.com) id 1W2mKV-0003Ur-EZ
	for grub-devel@gnu.org; Mon, 13 Jan 2014 18:33:43 +0000
Received: from ns1.pelham.vpn.ucam.org ([172.20.153.2] helo=riva.ucam.org)
	by riva.pelham.vpn.ucam.org with esmtps
	(TLS1.2:DHE_RSA_AES_128_CBC_SHA1:128) (Exim 4.80)
	(envelope-from <cjwatson@ubuntu.com>) id 1W2mKU-0004OF-Gs
	for grub-devel@gnu.org; Mon, 13 Jan 2014 18:33:42 +0000
Date: Mon, 13 Jan 2014 18:33:41 +0000
From: Colin Watson <cjwatson@ubuntu.com>
To: grub-devel@gnu.org
Subject: Re: conflicting types for 'grub_list_push' on MinGW (include loop)
Message-ID: <20140113183341.GA16811@riva.ucam.org>
References: <20140113221705.4fa58f60@opensuse.site>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20140113221705.4fa58f60@opensuse.site>
User-Agent: Mutt/1.5.21 (2010-09-15)
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2001:ba8:1e3::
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
X-List-Received-Date: Mon, 13 Jan 2014 18:33:46 -0000

On Mon, Jan 13, 2014 at 10:17:05PM +0400, Andrey Borzenkov wrote:
> I'm not sure what to do here. list.h needs misc.h apparently only for
> definition of ATTRIBUTE_ERROR which in turn does  not appear to be used
> anywhere else. This is not fatal so may be can be ignored for now, but
> still would be nice to clean up.

Maybe we could instead move grub_strtol into grub-core/kern/misc.c,
after which we'd no longer need to include <grub/i18n.h> from
<grub/misc.h>?

-- 
Colin Watson                                       [cjwatson@ubuntu.com]

