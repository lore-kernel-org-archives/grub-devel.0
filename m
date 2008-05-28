Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1K1MJa-0003tS-HU
	for mharc-grub-devel@gnu.org; Wed, 28 May 2008 10:07:42 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1K1MJY-0003tF-Pp
	for grub-devel@gnu.org; Wed, 28 May 2008 10:07:40 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1K1MJY-0003t1-2P
	for grub-devel@gnu.org; Wed, 28 May 2008 10:07:40 -0400
Received: from [199.232.76.173] (port=51274 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1K1MJX-0003sy-Td
	for grub-devel@gnu.org; Wed, 28 May 2008 10:07:39 -0400
Received: from aybabtu.com ([69.60.117.155]:53633)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1K1MJX-0002fA-Sx
	for grub-devel@gnu.org; Wed, 28 May 2008 10:07:40 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1K1MJD-0006pE-V8
	for grub-devel@gnu.org; Wed, 28 May 2008 16:07:25 +0200
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1K1MJ3-0007DE-J4
	for grub-devel@gnu.org; Wed, 28 May 2008 16:07:09 +0200
Date: Wed, 28 May 2008 16:07:09 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080528140709.GG26495@thorin>
References: <200805221557.00974.michael@gorven.za.net>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <200805221557.00974.michael@gorven.za.net>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: LUKS Cryptography Support
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 28 May 2008 14:07:41 -0000

On Thu, May 22, 2008 at 03:56:53PM +0200, Michael Gorven wrote:
> Hi
> 
> I am currently adding support for LUKS encrypted partitions to GRUB2. Although 
> I'm far from finished, there are a few issues I'd like to address.
> 
> 1. I am using the crypto patch submitted by Simon Peter[1][2]. Are there any 
> plans to integrate this patch, or should I resubmit it as part of my patch?

I don't think it can be merged untill the legal issues are resolved.
Additionally, the maintainers (Marco and Okuji) might require paperwork,
a step at which we didn't get because of the (more problematic) GPL-incompatible
terms in license.

> 2. If I am to submit Simon's patch, what remaining issues are there with it? 
> If there is a problem with the license of the ciphers I can replace them with 
> suitable implementations.

In particular, rmd160.c was problematic:

  http://lists.gnu.org/archive/html/grub-devel/2007-09/msg00005.html

> 3. What licenses are suitable for integration with GRUB? Most of the ciphers I 
> need are available in libgcrypt[3], which is copyrighted by the FSF and under 
> LGPL 2.1. I am currently using some other code which is under GPL 2 
> however -- what is the situation with that?

FSF-copyrighted code is always ok.  As for GPL 2 code, if it's not "2 or later"
it can't be legally recombined with GPL 3 code (aside from the constraints
about paperwork, see above).

Hope that helps,

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What good is a phone call… if you are unable to speak?
(as seen on /.)


