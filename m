Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1I4hN2-0000QK-UG
	for mharc-grub-devel@gnu.org; Sat, 30 Jun 2007 14:08:32 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1I4hN1-0000Q7-EQ
	for grub-devel@gnu.org; Sat, 30 Jun 2007 14:08:31 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1I4hN0-0000Ps-1L
	for grub-devel@gnu.org; Sat, 30 Jun 2007 14:08:31 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1I4hMz-0000Pp-UI
	for grub-devel@gnu.org; Sat, 30 Jun 2007 14:08:29 -0400
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1I4hMz-0004O4-Ds
	for grub-devel@gnu.org; Sat, 30 Jun 2007 14:08:29 -0400
Received: from [192.168.10.6] (helo=aragorn)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1I4hMw-0003BZ-Q3
	for grub-devel@gnu.org; Sat, 30 Jun 2007 20:08:28 +0200
Received: from rmh by aragorn with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1I4hOI-0006rK-UT
	for grub-devel@gnu.org; Sat, 30 Jun 2007 20:09:51 +0200
Date: Sat, 30 Jun 2007 20:09:50 +0200
From: Robert Millan <rmh@aybabtu.com>
To: grub-devel@gnu.org
Message-ID: <20070630180950.GA26300@aragorn>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Organization: free as in freedom
X-Message-Flag: Microsoft discourages use of Outlook.
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-Spam-Score: -0.1 (/)
X-detected-kernel: Genre and OS details not recognized.
Subject: Crash on Efika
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
X-List-Received-Date: Sat, 30 Jun 2007 18:08:31 -0000


Hi!

I'm trying to run grub on an EFIKA 5K2.  Right after loading, it sits there
untill I press enter, then a CPU fault is triggered and context is dumped.

Is this a regression?  If it is, someone can tell me the latest known-good
version?  Otherwise I'll try to debug it normally..

-- 
Robert Millan

My spam trap is honeypot@aybabtu.com.  Note: this address is only intended
for spam harvesters.  Writing to it will get you added to my black list.


