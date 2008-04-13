Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Jkzd2-0006wp-6U
	for mharc-grub-devel@gnu.org; Sun, 13 Apr 2008 06:40:08 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Jkzcy-0006tP-1G
	for grub-devel@gnu.org; Sun, 13 Apr 2008 06:40:04 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Jkzcw-0006qR-6r
	for grub-devel@gnu.org; Sun, 13 Apr 2008 06:40:03 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Jkzcv-0006pu-Dy
	for grub-devel@gnu.org; Sun, 13 Apr 2008 06:40:01 -0400
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1Jkzcu-00017x-Vp
	for grub-devel@gnu.org; Sun, 13 Apr 2008 06:40:01 -0400
Received: from [192.168.10.6] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1Jkzct-0005qs-Pf
	for grub-devel@gnu.org; Sun, 13 Apr 2008 12:40:00 +0200
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1JkzcZ-00058O-UM
	for grub-devel@gnu.org; Sun, 13 Apr 2008 12:39:39 +0200
Date: Sun, 13 Apr 2008 12:39:39 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080413103939.GB19533@thorin>
References: <1JhPUa-0XNW4m0@fwd35.aul.t-online.de>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <1JhPUa-0XNW4m0@fwd35.aul.t-online.de>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [PATCH] grub2 for Cygwin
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
X-List-Received-Date: Sun, 13 Apr 2008 10:40:05 -0000

On Thu, Apr 03, 2008 at 03:28:36PM +0200, Christian Franke wrote:
> 
> The cygwin distro does not include any cross compilation tools. A
> package that require tools not in the distro would not be accepted.
> 
> The package is actually build with native cygwin gcc+binutils.

Sorry, I got out of context.  What was the problem with providing ELF-capable
toolchain in cygwin again?

I think that'd be much better than adding support for PE to GRUB (either native
or via conversion layers).

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What use is a phone call… if you are unable to speak?
(as seen on /.)


