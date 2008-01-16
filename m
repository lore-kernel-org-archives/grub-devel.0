Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JFH8Q-00044g-Dj
	for mharc-grub-devel@gnu.org; Wed, 16 Jan 2008 17:53:26 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JFH8O-00043z-Gn
	for grub-devel@gnu.org; Wed, 16 Jan 2008 17:53:24 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JFH8M-00042x-Rp
	for grub-devel@gnu.org; Wed, 16 Jan 2008 17:53:24 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JFH8M-00042m-Hg
	for grub-devel@gnu.org; Wed, 16 Jan 2008 17:53:22 -0500
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1JFH8M-0000eM-6m
	for grub-devel@gnu.org; Wed, 16 Jan 2008 17:53:22 -0500
Received: from [192.168.10.6] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1JFH8K-0007rD-5E
	for grub-devel@gnu.org; Wed, 16 Jan 2008 23:53:21 +0100
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1JFH6f-0007SO-FB
	for grub-devel@gnu.org; Wed, 16 Jan 2008 23:51:37 +0100
Date: Wed, 16 Jan 2008 23:51:37 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080116225137.GA28482@thorin>
References: <20080116031949.qvrrwl9868o4cwsc@webmail.spamcop.net>
	<20080116104039.GA10888@thorin> <1200507768.3307.7.camel@dv>
	<20080116193344.GA2181@thorin> <1200520366.6793.14.camel@dv>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <1200520366.6793.14.camel@dv>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [PATCH] Running GRUB under qemu on PowerPC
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
X-List-Received-Date: Wed, 16 Jan 2008 22:53:24 -0000

On Wed, Jan 16, 2008 at 04:52:46PM -0500, Pavel Roskin wrote:
> 
> It seems to me that Linux uses "#size-cells" and "#address-cells" (see
> drivers/of/base.c and arch/powerpc/kernel/prom_parse.c)

We use "#size-cells" and "#address-cells" too, but they aren't useful by
themselves.  They describe the layout of /memory/available.

See kern/powerpc/ieee1275/openfw.c:grub_available_iterate()

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What use is a phone call… if you are unable to speak?
(as seen on /.)


