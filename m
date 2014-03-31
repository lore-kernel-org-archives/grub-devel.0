Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1WUdHy-0003fH-HF
	for mharc-grub-devel@gnu.org; Mon, 31 Mar 2014 10:34:14 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:45935)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>) id 1WUdHv-0003aL-ET
	for grub-devel@gnu.org; Mon, 31 Mar 2014 10:34:12 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>) id 1WUdHo-0006S0-S8
	for grub-devel@gnu.org; Mon, 31 Mar 2014 10:34:11 -0400
Received: from v6.chiark.greenend.org.uk ([2001:ba8:1e3::]:51380
	helo=chiark.greenend.org.uk) by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>) id 1WUdHo-0006Rt-M8
	for grub-devel@gnu.org; Mon, 31 Mar 2014 10:34:04 -0400
Received: from [172.20.153.9] (helo=riva.pelham.vpn.ucam.org)
	by chiark.greenend.org.uk (Debian Exim 4.72 #1) with esmtps
	(return-path cjwatson@ubuntu.com)
	id 1WUdHn-00051W-9n; Mon, 31 Mar 2014 15:34:03 +0100
Received: from ns1.pelham.vpn.ucam.org ([172.20.153.2] helo=riva.ucam.org)
	by riva.pelham.vpn.ucam.org with esmtps
	(TLS1.2:DHE_RSA_AES_128_CBC_SHA1:128) (Exim 4.80)
	(envelope-from <cjwatson@ubuntu.com>)
	id 1WUdHj-0001yc-AJ; Mon, 31 Mar 2014 15:33:59 +0100
Date: Mon, 31 Mar 2014 15:33:58 +0100
From: Colin Watson <cjwatson@ubuntu.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH] btrfs: fix get_root key comparison failures due to
	endianness
Message-ID: <20140331143358.GA4180@riva.ucam.org>
References: <1395944790-39311-1-git-send-email-tlfalcon@linux.vnet.ibm.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <1395944790-39311-1-git-send-email-tlfalcon@linux.vnet.ibm.com>
User-Agent: Mutt/1.5.21 (2010-09-15)
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2001:ba8:1e3::
Cc: Thomas Falcon <tlfalcon@linux.vnet.ibm.com>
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
X-List-Received-Date: Mon, 31 Mar 2014 14:34:12 -0000

On Thu, Mar 27, 2014 at 02:26:30PM -0400, Thomas Falcon wrote:
> Key in/out value comparison conditional failing in get_root
> due to endianess issues.

Thanks, this looks sane and consistent with the rest of the code, and
from conversation elsewhere I gather that you've tested this in a
big-endian context.  I wrote a ChangeLog entry for you and pushed this.

-- 
Colin Watson                                       [cjwatson@ubuntu.com]

