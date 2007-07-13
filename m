Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1I9TOl-0002CN-Vi
	for mharc-grub-devel@gnu.org; Fri, 13 Jul 2007 18:14:04 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1I9TOl-0002CH-J6
	for grub-devel@gnu.org; Fri, 13 Jul 2007 18:14:03 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1I9TOk-0002C3-4V
	for grub-devel@gnu.org; Fri, 13 Jul 2007 18:14:03 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1I9TOj-0002Bz-Ue
	for grub-devel@gnu.org; Fri, 13 Jul 2007 18:14:01 -0400
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1I9TOj-0005tu-L4
	for grub-devel@gnu.org; Fri, 13 Jul 2007 18:14:01 -0400
Received: from [192.168.10.6] (helo=aragorn)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1I9TOi-0000rq-Cs
	for grub-devel@gnu.org; Sat, 14 Jul 2007 00:14:00 +0200
Received: from rmh by aragorn with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1I9TQu-0005Oi-Me
	for grub-devel@gnu.org; Sat, 14 Jul 2007 00:16:16 +0200
Date: Sat, 14 Jul 2007 00:16:16 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20070713221616.GB20231@aragorn>
References: <1183565937.7721.41.camel@diesel>
	<20070710100444.GA5222@sahara.iti.upv.es>
	<20070710141052.GB8909@aragorn>
	<20070710192627.GA21168@nubol.oskuro.net>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20070710192627.GA21168@nubol.oskuro.net>
Organization: free as in freedom
X-Message-Flag: Microsoft discourages use of Outlook.
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: Genre and OS details not recognized.
Subject: Re: OF disk naming scheme (Re: another regression on Efika)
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
X-List-Received-Date: Fri, 13 Jul 2007 22:14:03 -0000

On Tue, Jul 10, 2007 at 09:26:27PM +0200, Jordi Mallach wrote:
> On Tue, Jul 10, 2007 at 04:10:52PM +0200, Robert Millan wrote:
> > What naming/numbering scheme does this follow when you add more disks?
> 
> hd, hd1, hd2. Luckily Mozillion has Firewire disks.

My Efika counts: hd, hd0 ...

IEEE 1275 does not seem to cover this.  What scheme should we follow when
generating device.map ?

-- 
Robert Millan

My spam trap is honeypot@aybabtu.com.  Note: this address is only intended
for spam harvesters.  Writing to it will get you added to my black list.


