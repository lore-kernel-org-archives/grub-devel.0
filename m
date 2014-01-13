Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1W2h0D-0003Rh-5M
	for mharc-grub-devel@gnu.org; Mon, 13 Jan 2014 07:52:25 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:51982)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>) id 1W2h07-0003RZ-DT
	for grub-devel@gnu.org; Mon, 13 Jan 2014 07:52:24 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>) id 1W2h03-0006XE-8w
	for grub-devel@gnu.org; Mon, 13 Jan 2014 07:52:19 -0500
Received: from v6.chiark.greenend.org.uk ([2001:ba8:1e3::]:47995
	helo=chiark.greenend.org.uk) by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>) id 1W2h03-0006Wu-2k
	for grub-devel@gnu.org; Mon, 13 Jan 2014 07:52:15 -0500
Received: from [172.20.153.9] (helo=riva.pelham.vpn.ucam.org)
	by chiark.greenend.org.uk (Debian Exim 4.72 #1) with esmtps
	(return-path cjwatson@ubuntu.com)
	id 1W2h01-0004iP-C1; Mon, 13 Jan 2014 12:52:13 +0000
Received: from ns1.pelham.vpn.ucam.org ([172.20.153.2] helo=riva.ucam.org)
	by riva.pelham.vpn.ucam.org with esmtps
	(TLS1.2:DHE_RSA_AES_128_CBC_SHA1:128) (Exim 4.80)
	(envelope-from <cjwatson@ubuntu.com>)
	id 1W2gzw-0002bK-DH; Mon, 13 Jan 2014 12:52:08 +0000
Date: Mon, 13 Jan 2014 12:52:07 +0000
From: Colin Watson <cjwatson@ubuntu.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH] Adding Bi-Endian 32-bit and 64-bit Support to the Grub
	ELF Parser
Message-ID: <20140113125207.GA9599@riva.ucam.org>
References: <OF558EC96A.626A4FF8-ON87257C5C.00610894-86257C5C.0062CA1C@us.ibm.com>
	<20140110235252.2e009052@opensuse.site>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20140110235252.2e009052@opensuse.site>
User-Agent: Mutt/1.5.21 (2010-09-15)
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2001:ba8:1e3::
Cc: tbberry@us.ibm.com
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
X-List-Received-Date: Mon, 13 Jan 2014 12:52:24 -0000

On Fri, Jan 10, 2014 at 11:52:52PM +0400, Andrey Borzenkov wrote:
> В Fri, 10 Jan 2014 11:58:58 -0600
> Tomohiro B Berry <tbberry@us.ibm.com> пишет:
> > This patch adds bi-endian support for both 32-bit and 64-bit elf files. 
> > 
> > It compares the native endianness to the endianness of the elf file, and 
> > swaps the header bytes if necessary.  This will allow, for example, 32-bit 
> > Big Endian grub to load a 64-bit Little Endian kernel. 
> 
> I wonder - when big endian grub will pass boot parameters to little
> endian kernel - won't there be endianness mismatch?

I think this is probably not a problem for the case at hand (powerpc),
because command-line arguments are passed by way of an IEEE1275 property
rather than using a pointer in a structure as we do on x86.  And the
kernel expects to enter the PROM in 32-bit BE mode, so passing its
address that way round should be fine.

However, Tomohiro, I wonder if you have tested this with an initrd?  I
don't see code in the kernel to cope with a byteswapped initrd address
and size (though I certainly could be missing something).

If that side of things is confirmed to work, then this looks mostly fine
to me.

I wonder if perhaps we ought to only do this on architectures where we
know that the kernel can cope with being entered in the wrong
endianness?  I don't know - maybe we don't need to worry as on other
architectures the chances of running across a wrong-endian kernel are
pretty infinitesimal anyway.

-- 
Colin Watson                                       [cjwatson@ubuntu.com]

