Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Kci3A-0003AJ-6Q
	for mharc-grub-devel@gnu.org; Mon, 08 Sep 2008 10:49:08 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Kci37-00037r-RX
	for grub-devel@gnu.org; Mon, 08 Sep 2008 10:49:05 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Kci36-00036U-Tc
	for grub-devel@gnu.org; Mon, 08 Sep 2008 10:49:05 -0400
Received: from [199.232.76.173] (port=56474 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Kci36-00036E-M8
	for grub-devel@gnu.org; Mon, 08 Sep 2008 10:49:04 -0400
Received: from c60.cesmail.net ([216.154.195.49]:53464)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_ARCFOUR_SHA1:16)
	(Exim 4.60) (envelope-from <proski@gnu.org>) id 1Kci36-0007EN-Hw
	for grub-devel@gnu.org; Mon, 08 Sep 2008 10:49:04 -0400
Received: from unknown (HELO epsilon2) ([192.168.1.60])
	by c60.cesmail.net with ESMTP; 08 Sep 2008 10:52:46 -0400
Received: from static-72-92-88-10.phlapa.fios.verizon.net
	(static-72-92-88-10.phlapa.fios.verizon.net [72.92.88.10]) by
	webmail.spamcop.net (Horde MIME library) with HTTP; Mon, 08 Sep 2008
	10:49:02 -0400
Message-ID: <20080908104902.o5gbh1bm2o8cssgs-cebfxv@webmail.spamcop.net>
Date: Mon, 08 Sep 2008 10:49:02 -0400
From: Pavel Roskin <proski@gnu.org>
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <20080908134723.GA22051@thorin>
In-Reply-To: <20080908134723.GA22051@thorin>
MIME-Version: 1.0
Content-Type: text/plain;
	charset=ISO-8859-1;
	DelSp="Yes";
	format="flowed"
Content-Disposition: inline
Content-Transfer-Encoding: 7bit
User-Agent: Internet Messaging Program (IMP) H3 (4.1.4)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [PATCH] Move normal, serial & pci to i386.rmk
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
X-List-Received-Date: Mon, 08 Sep 2008 14:49:06 -0000

Quoting Robert Millan <rmh@aybabtu.com>:

>
> This patch moves normal, serial and pci to conf/i386.rmk.

Why i386?  That code is not i386 specific.  Cannot we call it common2  
or something like that?

I believe we could declare SPARC broken, but keep PowerPC working.   
The PowerPC code can be cross-compiled and tested in qemu.  I can send  
my testing scripts if you want.

Then we could make PowerPC use the new common file.  As for SPARC, it  
would eventually be fixed based on the PowerPC code.

-- 
Regards,
Pavel Roskin


