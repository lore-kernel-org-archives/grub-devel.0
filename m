Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KDiHJ-0000lF-8h
	for mharc-grub-devel@gnu.org; Tue, 01 Jul 2008 12:00:25 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KDiHG-0000kE-OE
	for grub-devel@gnu.org; Tue, 01 Jul 2008 12:00:23 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KDiHF-0000jS-3d
	for grub-devel@gnu.org; Tue, 01 Jul 2008 12:00:22 -0400
Received: from [199.232.76.173] (port=60491 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KDiHE-0000jM-Us
	for grub-devel@gnu.org; Tue, 01 Jul 2008 12:00:20 -0400
Received: from aybabtu.com ([69.60.117.155]:43289)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1KDiHE-0005xt-31
	for grub-devel@gnu.org; Tue, 01 Jul 2008 12:00:20 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.69) (envelope-from <rmh@aybabtu.com>) id 1KDiDT-0003ap-MF
	for grub-devel@gnu.org; Tue, 01 Jul 2008 17:56:28 +0200
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1KDiGd-0001tF-BP
	for grub-devel@gnu.org; Tue, 01 Jul 2008 17:59:43 +0200
Date: Tue, 1 Jul 2008 17:59:43 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080701155943.GD6985@thorin>
References: <20080619133147.GA5018@thorin>
	<485AA89A.5030404@isaac.cedarswampstudios.org>
	<20080621141907.GC24465@thorin>
	<1214058907.10018.39.camel@localhost>
	<20080626140836.GB7511@thorin>
	<1214493651.24653.10.camel@localhost>
	<20080629112241.GA2347@thorin> <1214846014.17554.6.camel@dv>
	<486918F9.2050409@nic.fi>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <486918F9.2050409@nic.fi>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [PATCH] add a counter in grub_dprintf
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
X-List-Received-Date: Tue, 01 Jul 2008 16:00:23 -0000

On Mon, Jun 30, 2008 at 08:33:45PM +0300, Vesa Jääskeläinen wrote:
> 
> One way to proceed here is to use debugger for the original benchmarking 
> purpose.
> 
> You would put timed breakpoints, when breakpoint is found, time would be 
> recorded and then execution would be automatically continued. This can 
> be almost fully external to the code being executed.

You mean gdb over serial terminal?  Never tried this.  Does it work well with
GRUB?

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What good is a phone call… if you are unable to speak?
(as seen on /.)


