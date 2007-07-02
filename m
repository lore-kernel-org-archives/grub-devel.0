Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1I5H4n-0005IG-1E
	for mharc-grub-devel@gnu.org; Mon, 02 Jul 2007 04:16:05 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1I5H4k-0005Ef-E0
	for grub-devel@gnu.org; Mon, 02 Jul 2007 04:16:02 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1I5H4j-0005DB-Dg
	for grub-devel@gnu.org; Mon, 02 Jul 2007 04:16:01 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1I5H4j-0005Cu-2P
	for grub-devel@gnu.org; Mon, 02 Jul 2007 04:16:01 -0400
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1I5H4i-0002HB-Pn
	for grub-devel@gnu.org; Mon, 02 Jul 2007 04:16:00 -0400
Received: from [192.168.10.6] (helo=aragorn)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>)
	id 1I5H4f-0002y5-Kd; Mon, 02 Jul 2007 10:15:58 +0200
Received: from rmh by aragorn with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>)
	id 1I5H5p-0003xT-Q4; Mon, 02 Jul 2007 10:17:09 +0200
Date: Mon, 2 Jul 2007 10:17:09 +0200
From: Robert Millan <rmh@aybabtu.com>
To: Hollis Blanchard <hollis@penguinppc.org>
Message-ID: <20070702081709.GA14970@aragorn>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Organization: free as in freedom
X-Message-Flag: Microsoft discourages use of Outlook.
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: Genre and OS details not recognized.
Cc: grub-devel@gnu.org
Subject: PowerMac hack breaks Efika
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
X-List-Received-Date: Mon, 02 Jul 2007 08:16:02 -0000


Hi,

The following lines in grub_ofconsole_init():

  /* The latest PowerMacs don't actually initialize the screen for us, so we
   * use this trick to re-open the output device.  */
  grub_ieee1275_interpret ("output-device output", 0);

break Efika (SmartFirmware) and possibly other implementations.  After this
command is run, all console output is supressed.

I'm not sure why (found that via regression test), but on Efika the
output-device is screen (/pci@80000000/display@10).

I suppose the right fix would be to check for PowerMacs before running this,
but I'm not sure how.  Any ideas?

-- 
Robert Millan

My spam trap is honeypot@aybabtu.com.  Note: this address is only intended
for spam harvesters.  Writing to it will get you added to my black list.


