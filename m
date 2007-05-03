Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Hjghw-0006Ck-6g
	for mharc-grub-devel@gnu.org; Thu, 03 May 2007 15:11:16 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Hjghu-0006CI-Bn
	for grub-devel@gnu.org; Thu, 03 May 2007 15:11:14 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Hjght-0006C6-Tx
	for grub-devel@gnu.org; Thu, 03 May 2007 15:11:13 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Hjght-0006C3-ML
	for grub-devel@gnu.org; Thu, 03 May 2007 15:11:13 -0400
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1HjgbK-00066u-Sl
	for grub-devel@gnu.org; Thu, 03 May 2007 15:04:27 -0400
Received: from [192.168.10.6] (helo=aragorn)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1HjgbE-0001Zv-A7
	for grub-devel@gnu.org; Thu, 03 May 2007 21:04:24 +0200
Received: from rmh by aragorn with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1HjgcB-0006I8-Bf
	for grub-devel@gnu.org; Thu, 03 May 2007 21:05:19 +0200
Date: Thu, 3 May 2007 21:05:19 +0200
From: Robert Millan <rmh@aybabtu.com>
To: grub-devel@gnu.org
Message-ID: <20070503190519.GA24149@aragorn>
References: <20070503185011.GA23556@aragorn>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20070503185011.GA23556@aragorn>
Organization: free as in freedom
X-Message-Flag: Microsoft discourages use of Outlook.
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: Genre and OS details not recognized.
Subject: Re: [PATCH] terminal is not set back to console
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
X-List-Received-Date: Thu, 03 May 2007 19:11:14 -0000

On Thu, May 03, 2007 at 08:50:11PM +0200, Robert Millan wrote:
> 
> When using gfxterm, and booting a kernel in this mode, Linux won't be able to
> print anything to the console.  This patch fixes it so that terminal is set
> back to normal console during deinitialisation.
> 
> Tested and known to work, although I'm not 1:1 sure if this is the right place
> to do it.

Btw, should other platforms do the same?

-- 
Robert Millan

My spam trap is honeypot@aybabtu.com.  Note: this address is only intended
for spam harvesters.  Writing to it will get you added to my black list.


