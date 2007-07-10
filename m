Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1I8GOd-0000WU-25
	for mharc-grub-devel@gnu.org; Tue, 10 Jul 2007 10:08:55 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1I8GOb-0000WN-M3
	for grub-devel@gnu.org; Tue, 10 Jul 2007 10:08:53 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1I8GOa-0000WB-8b
	for grub-devel@gnu.org; Tue, 10 Jul 2007 10:08:53 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1I8GOa-0000W8-5b
	for grub-devel@gnu.org; Tue, 10 Jul 2007 10:08:52 -0400
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1I8GOZ-0004sq-P7
	for grub-devel@gnu.org; Tue, 10 Jul 2007 10:08:51 -0400
Received: from [192.168.10.6] (helo=aragorn)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1I8GOX-0004pw-UZ
	for grub-devel@gnu.org; Tue, 10 Jul 2007 16:08:50 +0200
Received: from rmh by aragorn with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1I8GQX-0002SS-0a
	for grub-devel@gnu.org; Tue, 10 Jul 2007 16:10:53 +0200
Date: Tue, 10 Jul 2007 16:10:52 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20070710141052.GB8909@aragorn>
References: <1183565937.7721.41.camel@diesel>
	<20070710100444.GA5222@sahara.iti.upv.es>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20070710100444.GA5222@sahara.iti.upv.es>
Organization: free as in freedom
X-Message-Flag: Microsoft discourages use of Outlook.
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: Genre and OS details not recognized.
Subject: OF disk naming scheme (Re: another regression on Efika)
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
X-List-Received-Date: Tue, 10 Jul 2007 14:08:53 -0000

On Tue, Jul 10, 2007 at 12:04:44PM +0200, Jordi Mallach wrote:
> 
> The biggest issue now is that we all had to fix our generated
> configurations, as grub-probe and update-grub won't cope with a
> device.map that looks like this:
> 
> (hd)	/dev/hda
> 
> This is a minor issue that I can fix by hand, luckily.

What naming/numbering scheme does this follow when you add more disks?

-- 
Robert Millan

My spam trap is honeypot@aybabtu.com.  Note: this address is only intended
for spam harvesters.  Writing to it will get you added to my black list.


