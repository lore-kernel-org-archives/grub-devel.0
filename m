Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1I7uXu-00030K-6V
	for mharc-grub-devel@gnu.org; Mon, 09 Jul 2007 10:49:02 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1I7uXs-0002zw-KX
	for grub-devel@gnu.org; Mon, 09 Jul 2007 10:49:00 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1I7uXs-0002zk-3H
	for grub-devel@gnu.org; Mon, 09 Jul 2007 10:49:00 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1I7uXs-0002zh-0A
	for grub-devel@gnu.org; Mon, 09 Jul 2007 10:49:00 -0400
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1I7uXr-0000tX-Ie
	for grub-devel@gnu.org; Mon, 09 Jul 2007 10:48:59 -0400
Received: from [192.168.10.6] (helo=aragorn)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>)
	id 1I7uXo-0001xR-Vk; Mon, 09 Jul 2007 16:48:57 +0200
Received: from rmh by aragorn with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>)
	id 1I7uZj-0003Kn-Um; Mon, 09 Jul 2007 16:50:55 +0200
Date: Mon, 9 Jul 2007 16:50:55 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20070709145055.GB12712@aragorn>
References: <20070702081709.GA14970@aragorn>
	<20070702124849.GA15786@coresystems.de>
	<1183565415.7721.31.camel@diesel>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <1183565415.7721.31.camel@diesel>
Organization: free as in freedom
X-Message-Flag: Microsoft discourages use of Outlook.
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: Genre and OS details not recognized.
Cc: Stefan Reinauer <stepan@coresystems.de>
Subject: Re: PowerMac hack breaks Efika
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
X-List-Received-Date: Mon, 09 Jul 2007 14:49:01 -0000

On Wed, Jul 04, 2007 at 11:10:15AM -0500, Hollis Blanchard wrote:
> 
> It's entirely possible that a particular firmware does not correctly
> implement these commands. We already have a framework for such cases,
> and we already work around SmartFirmware bugs with it.
>      1. define a GRUB_IEEE1275_FLAG_BROKEN_OUTPUT flag in
>         include/grub/ieee1275/ieee1275.h
>      2. call grub_ieee1275_set_flag() in grub_ieee1275_find_options()
>      3. use grub_ieee1275_test_flag() in grub_ofconsole_init()

Thank you; this worked.  I'll check it in CVS later when the other issues
are sorted out.

-- 
Robert Millan

My spam trap is honeypot@aybabtu.com.  Note: this address is only intended
for spam harvesters.  Writing to it will get you added to my black list.


