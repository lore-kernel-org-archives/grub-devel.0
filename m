Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KWA7B-0000RX-FH
	for mharc-grub-devel@gnu.org; Thu, 21 Aug 2008 09:22:13 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KWA79-0000Qx-Rr
	for grub-devel@gnu.org; Thu, 21 Aug 2008 09:22:11 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KWA79-0000QW-1P
	for grub-devel@gnu.org; Thu, 21 Aug 2008 09:22:11 -0400
Received: from [199.232.76.173] (port=49430 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KWA78-0000QQ-Tl
	for grub-devel@gnu.org; Thu, 21 Aug 2008 09:22:10 -0400
Received: from aybabtu.com ([69.60.117.155]:50051)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1KWA78-0004yU-N8
	for grub-devel@gnu.org; Thu, 21 Aug 2008 09:22:10 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.69) (envelope-from <rmh@aybabtu.com>) id 1KW9yD-0004Y7-C9
	for grub-devel@gnu.org; Thu, 21 Aug 2008 15:12:57 +0200
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1KWA5s-0004eR-Hj
	for grub-devel@gnu.org; Thu, 21 Aug 2008 15:20:52 +0200
Date: Thu, 21 Aug 2008 15:20:52 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080821132052.GB15727@thorin>
References: <48ABDC72.10200@isy.liu.se> <20080820101259.GB8201@thorin>
	<48AD5BD1.3060301@coresystems.de>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <48AD5BD1.3060301@coresystems.de>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: Dell Media Direct button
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
X-List-Received-Date: Thu, 21 Aug 2008 13:22:12 -0000

On Thu, Aug 21, 2008 at 02:13:05PM +0200, Stefan Reinauer wrote:
> 
> The sequence of writing to port 0x70 / reading from port 0x71 reflects
> reading from the computer's "cmos" nvram memory.
> bit 7 of 0x70 is reserved for disabling NMIs, so the actual information
> is stored in byte 0x79[8] in the cmos.
> 
> To allow full flexibility, there should just be a module that allows
> reading / writing the cmos values (could also be useful for other
> things, such as reading a boot order set by the bios).

Ah, good catch.  For the record, we already have code that accesses cmos,
in the date handling functions recently added by Bean.

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


