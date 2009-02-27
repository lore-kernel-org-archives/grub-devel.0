Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LdBmv-0000Q8-9n
	for mharc-grub-devel@gnu.org; Fri, 27 Feb 2009 18:06:37 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LdBmu-0000Q1-6w
	for grub-devel@gnu.org; Fri, 27 Feb 2009 18:06:36 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LdBms-0000Pp-Pb
	for grub-devel@gnu.org; Fri, 27 Feb 2009 18:06:35 -0500
Received: from [199.232.76.173] (port=54013 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LdBms-0000Pk-Lk
	for grub-devel@gnu.org; Fri, 27 Feb 2009 18:06:34 -0500
Received: from aybabtu.com ([69.60.117.155]:42488)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1LdBms-0003wg-Cq
	for grub-devel@gnu.org; Fri, 27 Feb 2009 18:06:34 -0500
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1LdBfh-00072I-UO
	for grub-devel@gnu.org; Fri, 27 Feb 2009 23:59:10 +0100
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1LdBmn-0004Pv-C4
	for grub-devel@gnu.org; Sat, 28 Feb 2009 00:06:29 +0100
Date: Sat, 28 Feb 2009 00:06:29 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20090227230629.GB7907@thorin>
References: <20090222005211.GA29483@thorin> <49A11A7F.9060806@gmail.com>
	<20090227214147.GC6167@thorin> <87bpsnzghx.wl%neal@walfield.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <87bpsnzghx.wl%neal@walfield.org>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: bugs in loader/i386/pc/multiboot.c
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
X-List-Received-Date: Fri, 27 Feb 2009 23:06:36 -0000

On Fri, Feb 27, 2009 at 11:01:30PM +0100, Neal H. Walfield wrote:
> At Fri, 27 Feb 2009 22:41:47 +0100,
> Robert Millan wrote:
> > I will try.  Does someone have a known-working Multiboot / ELF64 image I can
> > test with?
> 
> You can try Viengoos:
> 
>   http://plato.walfield.org/viengoos
> 
> 
> Here is a grub.cfg menu entry:
> 
>   menuentry "Viengoos" {
>       multiboot /viengoos -D 3 -o serial
>       module /hieronymus
>   }
> 
> (Output will be on the first serial console.)
> 
> 
> Viengoos will print out the mmap as reported by Grub when it starts.
> (Currently, it only uses the lower and upper memory values.)

Thanks.  I just fixed it.

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


