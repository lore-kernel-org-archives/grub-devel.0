Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1HxdN8-0002e0-IQ
	for mharc-grub-devel@gnu.org; Mon, 11 Jun 2007 02:27:26 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1HxdN6-0002Zl-Co
	for grub-devel@gnu.org; Mon, 11 Jun 2007 02:27:24 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1HxdN4-0002VO-FB
	for grub-devel@gnu.org; Mon, 11 Jun 2007 02:27:23 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1HxdN4-0002V1-6F
	for grub-devel@gnu.org; Mon, 11 Jun 2007 02:27:22 -0400
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1HxdN3-0007Tb-SQ
	for grub-devel@gnu.org; Mon, 11 Jun 2007 02:27:22 -0400
Received: from [192.168.10.6] (helo=aragorn)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1HxdN2-0005XU-NO
	for grub-devel@gnu.org; Mon, 11 Jun 2007 08:27:21 +0200
Received: from rmh by aragorn with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1HxdNq-0002ix-DC
	for grub-devel@gnu.org; Mon, 11 Jun 2007 08:28:10 +0200
Date: Mon, 11 Jun 2007 08:28:10 +0200
From: Robert Millan <rmh@aybabtu.com>
To: grub-devel@gnu.org
Message-ID: <20070611062810.GA10447@aragorn>
References: <20070607194547.GA22541@aragorn>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20070607194547.GA22541@aragorn>
Organization: free as in freedom
X-Message-Flag: Microsoft discourages use of Outlook.
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: Genre and OS details not recognized.
Subject: Re: grub-mkrescue: Make GRUB rescue image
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
X-List-Received-Date: Mon, 11 Jun 2007 06:27:24 -0000

On Thu, Jun 07, 2007 at 09:45:47PM +0200, Robert Millan wrote:
> 
> I'm attaching a small utility to generate a floppy or cdrom (based on floppy
> emulation) rescue image, that takes all the hassle of generating the image and
> doesn't need root permissions.
> 
> If nobody objects, I'd like to put this in CVS.

Committed.

-- 
Robert Millan

My spam trap is honeypot@aybabtu.com.  Note: this address is only intended
for spam harvesters.  Writing to it will get you added to my black list.


