Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Jva2e-0002RY-Hu
	for mharc-grub-devel@gnu.org; Mon, 12 May 2008 11:34:20 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Jva2c-0002PQ-NI
	for grub-devel@gnu.org; Mon, 12 May 2008 11:34:18 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Jva2a-0002Mo-Qm
	for grub-devel@gnu.org; Mon, 12 May 2008 11:34:17 -0400
Received: from [199.232.76.173] (port=53623 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Jva2a-0002MY-FP
	for grub-devel@gnu.org; Mon, 12 May 2008 11:34:16 -0400
Received: from aybabtu.com ([69.60.117.155]:52218)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1Jva2Z-0007Oi-Ti
	for grub-devel@gnu.org; Mon, 12 May 2008 11:34:16 -0400
Received: from [192.168.10.6] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1Jva2Y-0000YV-KA
	for grub-devel@gnu.org; Mon, 12 May 2008 17:34:14 +0200
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1Jva1w-0000f6-HG
	for grub-devel@gnu.org; Mon, 12 May 2008 17:33:36 +0200
Date: Mon, 12 May 2008 17:33:36 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080512153336.GC1841@thorin>
References: <1209065321.2063.8.camel@localhost.localdomain>
	<1210087760.30746.44.camel@zakaz.uk.xensource.com>
	<1210109603.20736.14.camel@dv> <20080507124326.GA16492@thorin>
	<1210181595.2321.22.camel@dv>
	<1210186300.18090.16.camel@localhost.localdomain>
	<1210193368.17396.7.camel@dv>
	<1210194461.18090.61.camel@localhost.localdomain>
	<20080509125333.GC3705@thorin>
	<1210420988.14928.10.camel@localhost.localdomain>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <1210420988.14928.10.camel@localhost.localdomain>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: Please support installation on Xen virtual block devices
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
X-List-Received-Date: Mon, 12 May 2008 15:34:19 -0000

On Sat, May 10, 2008 at 01:03:08PM +0100, Ian Campbell wrote:
> On Fri, 2008-05-09 at 14:53 +0200, Robert Millan wrote:
> > If you want to test the full functionality, try using grub-probe to convert
> > /dev/xvda1 to a grub drive (this checks GRUB knows how to count partitions
> > in Xen devices).
> 
> I get these results:
>         d-i:~# grub-probe -t drive /
>         (hd0,1)
>         d-i:~# grub-probe -t drive -d /dev/xvda
>         (hd0)
>         d-i:~# grub-probe -t drive -d /dev/xvda1
>         (hd0,1)
>         
> Seems correct to me, right?

Yep

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What use is a phone call… if you are unable to speak?
(as seen on /.)


