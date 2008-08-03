Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KPjIm-0001be-GZ
	for mharc-grub-devel@gnu.org; Sun, 03 Aug 2008 15:31:36 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KPjIl-0001bZ-JO
	for grub-devel@gnu.org; Sun, 03 Aug 2008 15:31:35 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KPjIj-0001bK-8R
	for grub-devel@gnu.org; Sun, 03 Aug 2008 15:31:34 -0400
Received: from [199.232.76.173] (port=50340 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KPjIj-0001bH-32
	for grub-devel@gnu.org; Sun, 03 Aug 2008 15:31:33 -0400
Received: from aybabtu.com ([69.60.117.155]:60509)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1KPjIi-0004lb-RG
	for grub-devel@gnu.org; Sun, 03 Aug 2008 15:31:33 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.69) (envelope-from <rmh@aybabtu.com>) id 1KPjBZ-0002cb-Ev
	for grub-devel@gnu.org; Sun, 03 Aug 2008 21:24:09 +0200
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1KPjHf-0003L5-8X
	for grub-devel@gnu.org; Sun, 03 Aug 2008 21:30:27 +0200
Date: Sun, 3 Aug 2008 21:30:27 +0200
From: Robert Millan <rmh@aybabtu.com>
To: grub-devel@gnu.org
Message-ID: <20080803193027.GA12766@thorin>
References: <20080803192839.GA12627@thorin>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20080803192839.GA12627@thorin>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: RFC: conf/i386.rmk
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
X-List-Received-Date: Sun, 03 Aug 2008 19:31:35 -0000

On Sun, Aug 03, 2008 at 09:28:39PM +0200, Robert Millan wrote:
> 
> Hi,
> 
> I'm thinking that we have quite a bit of duplicate stuff in each of the 4
> i386 ports (cpuid, pci, serial, etc) that could well live in a
> firmware-agnostic conf/i386.rmk file.
> 
> This would simplify things and make them easier to maintain.  What do you
> think?

Btw, I think grub-emu could go there too.  The only arch-specific thing in
it AFAICS is cpuid.mod.

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


