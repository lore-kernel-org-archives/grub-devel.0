Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JUfsD-0002pw-Bx
	for mharc-grub-devel@gnu.org; Thu, 28 Feb 2008 05:20:21 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JUfsB-0002oo-8U
	for grub-devel@gnu.org; Thu, 28 Feb 2008 05:20:19 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JUfs9-0002nk-Am
	for grub-devel@gnu.org; Thu, 28 Feb 2008 05:20:18 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JUfs9-0002nV-2W
	for grub-devel@gnu.org; Thu, 28 Feb 2008 05:20:17 -0500
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1JUfs8-0004tQ-Op
	for grub-devel@gnu.org; Thu, 28 Feb 2008 05:20:16 -0500
Received: from [192.168.10.6] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>)
	id 1JUfs6-0007E6-Br; Thu, 28 Feb 2008 11:20:15 +0100
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>)
	id 1JUfqH-0000GT-Ll; Thu, 28 Feb 2008 11:18:21 +0100
Date: Thu, 28 Feb 2008 11:18:21 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080228101821.GB350@thorin>
References: <ca0f59980802242255w2189d241s4d317522121f8f48@mail.gmail.com>
	<20080225021046.e0sy9t06o0o8gwcc@webmail.spamcop.net>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20080225021046.e0sy9t06o0o8gwcc@webmail.spamcop.net>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Cc: Bean <bean123ch@gmail.com>
Subject: Re: [PATCH] Handling command line option for core.img and g2ldr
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
X-List-Received-Date: Thu, 28 Feb 2008 10:20:19 -0000

On Mon, Feb 25, 2008 at 02:10:46AM -0500, Pavel Roskin wrote:
> Quoting Bean <bean123ch@gmail.com>:
> 
> >This patch allow passing command line options to core.img or g2ldr:
> 
> Isn't it an overkill?  When do you think it would be really needed in  
> practice?  I don't feel good about adding code just because we can.

I agree with Pavel.  Size is in init.c is very important.  The MBI structure
already contains the info for GRUB to figure out $prefix and $root, and other
variables can be set by user after GRUB has started.  So what is the purpose
of an additional interface?

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What use is a phone call… if you are unable to speak?
(as seen on /.)


