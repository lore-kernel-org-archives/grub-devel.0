Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Vo9RG-0002wj-9f
	for mharc-grub-devel@gnu.org; Wed, 04 Dec 2013 05:12:14 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:48816)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>) id 1Vo9RD-0002wY-Sf
	for grub-devel@gnu.org; Wed, 04 Dec 2013 05:12:12 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>) id 1Vo9R9-0003wP-1J
	for grub-devel@gnu.org; Wed, 04 Dec 2013 05:12:11 -0500
Received: from v6.chiark.greenend.org.uk ([2001:ba8:1e3::]:60040
	helo=chiark.greenend.org.uk) by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>) id 1Vo9R8-0003wG-S6
	for grub-devel@gnu.org; Wed, 04 Dec 2013 05:12:06 -0500
Received: from [172.20.153.9] (helo=riva.pelham.vpn.ucam.org)
	by chiark.greenend.org.uk (Debian Exim 4.72 #1) with esmtps
	(return-path cjwatson@ubuntu.com) id 1Vo9R7-0007l7-UX
	for grub-devel@gnu.org; Wed, 04 Dec 2013 10:12:06 +0000
Received: from ns1.pelham.vpn.ucam.org ([172.20.153.2] helo=riva.ucam.org)
	by riva.pelham.vpn.ucam.org with esmtps
	(TLS1.2:DHE_RSA_AES_128_CBC_SHA1:128) (Exim 4.80)
	(envelope-from <cjwatson@ubuntu.com>) id 1Vo9R6-0005ha-A5
	for grub-devel@gnu.org; Wed, 04 Dec 2013 10:12:04 +0000
Date: Wed, 4 Dec 2013 10:12:02 +0000
From: Colin Watson <cjwatson@ubuntu.com>
To: grub-devel@gnu.org
Subject: Re: [PATCH] Replace print statement with sys.stdout.write for
	python3 compatibility
Message-ID: <20131204101202.GB3709@riva.ucam.org>
References: <CAJ0EP40i=3V=vLwa8gA0vbCSM+Hsaz-C7jaq7LnQRzqsJJFSNw@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAJ0EP40i=3V=vLwa8gA0vbCSM+Hsaz-C7jaq7LnQRzqsJJFSNw@mail.gmail.com>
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
X-List-Received-Date: Wed, 04 Dec 2013 10:12:13 -0000

On Tue, Dec 03, 2013 at 08:14:09PM -0500, Mike Gilbert wrote:
> Gmail likes to mangle patches, so I'm attaching it.

Could we please use the clearer bilingual form of "from __future__
import print_function" at the top followed by print(s, end="")?  This
does require bumping our minimum required Python version to 2.6; but
that was released five years ago, so I would have thought that would be
an acceptable requirement by now.

-- 
Colin Watson                                       [cjwatson@ubuntu.com]

