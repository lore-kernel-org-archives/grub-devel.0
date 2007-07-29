Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1IFEPy-0007eu-Mv
	for mharc-grub-devel@gnu.org; Sun, 29 Jul 2007 15:27:06 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1IFEPw-0007eP-MY
	for grub-devel@gnu.org; Sun, 29 Jul 2007 15:27:04 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1IFEPu-0007dV-Cb
	for grub-devel@gnu.org; Sun, 29 Jul 2007 15:27:04 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1IFEPt-0007dL-UL
	for grub-devel@gnu.org; Sun, 29 Jul 2007 15:27:01 -0400
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1IFEPt-0005n2-Qw
	for grub-devel@gnu.org; Sun, 29 Jul 2007 15:27:01 -0400
Received: from [192.168.10.6] (helo=aragorn)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>)
	id 1IFEPq-0001tS-Or; Sun, 29 Jul 2007 21:26:59 +0200
Received: from rmh by aragorn with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>)
	id 1IFESx-0001zY-U5; Sun, 29 Jul 2007 21:30:11 +0200
Date: Sun, 29 Jul 2007 21:30:11 +0200
From: Robert Millan <rmh@aybabtu.com>
To: Sven Luther <sven@powerlinux.fr>
Message-ID: <20070729193011.GA7033@aragorn>
References: <20070710140823.GA8909@aragorn> <1184099550.9495.76.camel@basalt>
	<20070713220829.GA20231@aragorn> <20070724195946.GA3336@aragorn>
	<fb412d760707251051u3b07dc32l1a5642fbee9bd8b4@mail.gmail.com>
	<20070725200805.GA17393@aragorn>
	<fb412d760707251625i4fff2a57w88bfde40feda76b6@mail.gmail.com>
	<20070727080500.GA17986@aragorn>
	<20070727103310.GA1539@powerlinux.fr>
	<20070727191514.GA3461@aragorn>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20070727191514.GA3461@aragorn>
Organization: free as in freedom
X-Message-Flag: Microsoft discourages use of Outlook.
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: Genre and OS details not recognized.
Cc: The development of GRUB 2 <grub-devel@gnu.org>
Subject: Re: memory management issue (Re: another regression on Efika)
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
X-List-Received-Date: Sun, 29 Jul 2007 19:27:04 -0000


Hi Sven,

I have a pair of questions about the memory issue..

>   17:19 <svenl> nyu: this is another not really bug but ugly feature of the efika firmware, not present in the pegasos branch.

We need to detect if we're running on an affected system somehow.  Does the
SmartFirmware version number (1.3 here) completely reflect wether the problem
is present, or do we need to check /openprom/model too?

>   17:19 <svenl> the problem is that the graphic memory is mapped at the start, and the firmware is located from 16MB to 24MB or so, maybe a bit more with stack.
>   17:20 <svenl> normally; the area between 0 and 16MB, except for the interrupt vectors, should be available.

I'm not sure how big is the interrupt vector, but since we succesfuly loaded
GRUB at 0x10000, I think it's safe to assume that as the lower bound.  As for
the higher bound, is 0x1000000 exactly it, or was that a rough estimate?

-- 
Robert Millan

My spam trap is honeypot@aybabtu.com.  Note: this address is only intended
for spam harvesters.  Writing to it will get you added to my black list.


