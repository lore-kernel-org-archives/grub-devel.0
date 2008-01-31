Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JKXEm-0004Y7-D8
	for mharc-grub-devel@gnu.org; Thu, 31 Jan 2008 06:05:44 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JKXEk-0004Wn-Gp
	for grub-devel@gnu.org; Thu, 31 Jan 2008 06:05:42 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JKXEi-0004Uv-Pq
	for grub-devel@gnu.org; Thu, 31 Jan 2008 06:05:41 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JKXEi-0004Uj-Iq
	for grub-devel@gnu.org; Thu, 31 Jan 2008 06:05:40 -0500
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1JKXEi-0005rO-J6
	for grub-devel@gnu.org; Thu, 31 Jan 2008 06:05:40 -0500
Received: from [192.168.10.6] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1JKXEZ-0005zQ-1q
	for grub-devel@gnu.org; Thu, 31 Jan 2008 12:05:31 +0100
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1JKXCa-00039L-38
	for grub-devel@gnu.org; Thu, 31 Jan 2008 12:03:28 +0100
Date: Thu, 31 Jan 2008 12:03:28 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080131110328.GA12043@thorin>
References: <20080127085650.GB11381@thorin>
	<20080129053051.GY1341@kirkkit.kollasch.net>
	<20080129134707.GF27435@thorin>
	<20080130003750.GB1341@kirkkit.kollasch.net>
	<20080130132314.GA15277@thorin>
	<1201701103.17791.9.camel@k9.localnet>
	<20080130140017.GA16576@thorin> <fnq94r$9fc$1@ger.gmane.org>
	<1201720010.27623.26.camel@k9.localnet>
	<20080130215559.GC1341@kirkkit.kollasch.net>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20080130215559.GC1341@kirkkit.kollasch.net>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: Compiling grub2 on *BSD?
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
X-List-Received-Date: Thu, 31 Jan 2008 11:05:43 -0000

On Wed, Jan 30, 2008 at 03:55:59PM -0600, jakllsch@kollasch.net wrote:
> On Wed, Jan 30, 2008 at 11:06:50AM -0800, walt wrote:
> > 
> > You can tell I'm desperate because I'm putting -lgcc everywhere I can
> > think of.  Here is the symbol in libgcc.a:
> 
> I (like I found in pkgsrc-wip/grub2) am using a fake __enable_execute_stack(),

Ok, we could add that dummy __enable_execute_stack() but ...

> -lgcc isn't necessary.

... if we remove -lgcc, what happens if it becomes necessary for other versions
of GCC?  Or does gcc already add libgcc per demand?

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What use is a phone call… if you are unable to speak?
(as seen on /.)


