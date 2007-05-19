Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1HpNjz-0005wW-Px
	for mharc-grub-devel@gnu.org; Sat, 19 May 2007 08:08:55 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1HpNjx-0005ve-RE
	for grub-devel@gnu.org; Sat, 19 May 2007 08:08:53 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1HpNjw-0005vS-5b
	for grub-devel@gnu.org; Sat, 19 May 2007 08:08:52 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1HpNjv-0005vP-Vg
	for grub-devel@gnu.org; Sat, 19 May 2007 08:08:52 -0400
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1HpNjv-00039f-IJ
	for grub-devel@gnu.org; Sat, 19 May 2007 08:08:51 -0400
Received: from [192.168.10.6] (helo=aragorn)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>)
	id 1HpNjt-0001Ay-CC; Sat, 19 May 2007 14:08:49 +0200
Received: from rmh by aragorn with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>)
	id 1HpNlr-0001sf-BS; Sat, 19 May 2007 14:10:51 +0200
Date: Sat, 19 May 2007 14:10:51 +0200
From: Robert Millan <rmh@aybabtu.com>
To: Sam Morris <sam@robots.org.uk>
Message-ID: <20070519121051.GA7186@aragorn>
References: <20070509151643.GB16077@aragorn> <1178725065.4102.65.camel@xerces>
	<20070509161344.GA25183@aragorn> <1179004601.3922.4.camel@xerces>
	<1179054146.4014.9.camel@xerces> <20070513164407.GA11143@aragorn>
	<20070518065137.GA2485@aragorn> <1179535793.4466.3.camel@xerces>
	<20070519093336.GA19265@aragorn> <1179575266.4466.5.camel@xerces>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <1179575266.4466.5.camel@xerces>
Organization: free as in freedom
X-Message-Flag: Microsoft discourages use of Outlook.
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: Genre and OS details not recognized.
Cc: grub-devel@gnu.org, 423022@bugs.debian.org,
	Thomas Stewart <thomas@stewarts.org.uk>
Subject: Re: Bug#422851: "grub-probe -t partmap" doesn't work with software
	RAID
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
X-List-Received-Date: Sat, 19 May 2007 12:08:54 -0000

On Sat, May 19, 2007 at 12:47:46PM +0100, Sam Morris wrote:
> > 
> > Can you try passing these to grub-install instead of modifiing the source?
> > 
> > Like: grub-install --modules="pc gpt"
> 
> Ok, I'll try that... would grub-mkimage not throw an error in that case
> though?

It shouldn't.

> BTW, where does 'gpt' come into this at all... do I not need 'pc' and
> 'raid'?

Yes, but we need a solution that works for gpt users as well.

-- 
Robert Millan

My spam trap is honeypot@aybabtu.com.  Note: this address is only intended
for spam harvesters.  Writing to it will get you added to my black list.


