Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1HvGIR-0005ru-Od
	for mharc-grub-devel@gnu.org; Mon, 04 Jun 2007 13:24:47 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1HvGIQ-0005rl-Fq
	for grub-devel@gnu.org; Mon, 04 Jun 2007 13:24:46 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1HvGIP-0005rN-F4
	for grub-devel@gnu.org; Mon, 04 Jun 2007 13:24:46 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1HvGIP-0005rK-8h
	for grub-devel@gnu.org; Mon, 04 Jun 2007 13:24:45 -0400
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1HvGIO-0005ZM-UK
	for grub-devel@gnu.org; Mon, 04 Jun 2007 13:24:45 -0400
Received: from [192.168.10.6] (helo=aragorn)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1HvGIM-0004PX-B4
	for grub-devel@gnu.org; Mon, 04 Jun 2007 19:24:44 +0200
Received: from rmh by aragorn with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1HvGIK-0004hI-9U
	for grub-devel@gnu.org; Mon, 04 Jun 2007 19:24:40 +0200
Date: Mon, 4 Jun 2007 19:24:40 +0200
From: Robert Millan <rmh@aybabtu.com>
To: grub-devel@gnu.org
Message-ID: <20070604172440.GA17982@aragorn>
References: <20070604165930.GA17161@aragorn>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20070604165930.GA17161@aragorn>
Organization: free as in freedom
X-Message-Flag: Microsoft discourages use of Outlook.
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: Genre and OS details not recognized.
Subject: Re: linux headers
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
X-List-Received-Date: Mon, 04 Jun 2007 17:24:46 -0000

On Mon, Jun 04, 2007 at 06:59:30PM +0200, Robert Millan wrote:
> 
> How is it that util/biosdisk.c makes effort to avoid including Linux headers
> and defines Linux ioctl macros on its own?
> 
> This adds an extra maintainance burden, so I guess there must be a reason to do
> it, but can't think of one..

Ah, and also I'm not really sure that ioctl definitions are always architecture
independant.

-- 
Robert Millan

My spam trap is honeypot@aybabtu.com.  Note: this address is only intended
for spam harvesters.  Writing to it will get you added to my black list.


