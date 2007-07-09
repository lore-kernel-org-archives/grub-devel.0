Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1I7uWu-0002OD-Sz
	for mharc-grub-devel@gnu.org; Mon, 09 Jul 2007 10:48:00 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1I7uWt-0002Nv-9i
	for grub-devel@gnu.org; Mon, 09 Jul 2007 10:47:59 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1I7uWr-0002Ni-Eb
	for grub-devel@gnu.org; Mon, 09 Jul 2007 10:47:58 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1I7uWr-0002NX-5s
	for grub-devel@gnu.org; Mon, 09 Jul 2007 10:47:57 -0400
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1I7uWq-0000YY-O2
	for grub-devel@gnu.org; Mon, 09 Jul 2007 10:47:56 -0400
Received: from [192.168.10.6] (helo=aragorn)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1I7uWo-0001xJ-KI
	for grub-devel@gnu.org; Mon, 09 Jul 2007 16:47:55 +0200
Received: from rmh by aragorn with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1I7uYj-0003KI-9p
	for grub-devel@gnu.org; Mon, 09 Jul 2007 16:49:53 +0200
Date: Mon, 9 Jul 2007 16:49:53 +0200
From: Robert Millan <rmh@aybabtu.com>
To: grub-devel@gnu.org
Message-ID: <20070709144953.GA12712@aragorn>
References: <20070630180950.GA26300@aragorn>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20070630180950.GA26300@aragorn>
Organization: free as in freedom
X-Message-Flag: Microsoft discourages use of Outlook.
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: Genre and OS details not recognized.
Subject: Re: Crash on Efika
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
X-List-Received-Date: Mon, 09 Jul 2007 14:47:59 -0000

On Sat, Jun 30, 2007 at 08:09:50PM +0200, Robert Millan wrote:
> 
> Hi!
> 
> I'm trying to run grub on an EFIKA 5K2.  Right after loading, it sits there
> untill I press enter, then a CPU fault is triggered and context is dumped.
> 
> Is this a regression?  If it is, someone can tell me the latest known-good
> version?  Otherwise I'll try to debug it normally..

For the record, GRUB was intentionally provoking this fault after printing
an error message explaining why, but I didn't get to see it because of the
output-device bug (see "PowerMac hack breaks Efika").

And it was a regression as explained in the other mails.

-- 
Robert Millan

My spam trap is honeypot@aybabtu.com.  Note: this address is only intended
for spam harvesters.  Writing to it will get you added to my black list.


