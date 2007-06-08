Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1HwiLt-00087h-Hk
	for mharc-grub-devel@gnu.org; Fri, 08 Jun 2007 13:34:21 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1HwiLr-000871-CL
	for grub-devel@gnu.org; Fri, 08 Jun 2007 13:34:19 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1HwiLp-00086m-4T
	for grub-devel@gnu.org; Fri, 08 Jun 2007 13:34:18 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1HwiLo-00086j-V7
	for grub-devel@gnu.org; Fri, 08 Jun 2007 13:34:16 -0400
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1HwiLo-0001uG-Vs
	for grub-devel@gnu.org; Fri, 08 Jun 2007 13:34:17 -0400
Received: from [192.168.10.6] (helo=aragorn)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1HwiLm-00020v-8T
	for grub-devel@gnu.org; Fri, 08 Jun 2007 19:34:15 +0200
Received: from rmh by aragorn with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1HwiMO-0003KR-Jo
	for grub-devel@gnu.org; Fri, 08 Jun 2007 19:34:52 +0200
Date: Fri, 8 Jun 2007 19:34:52 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20070608173452.GA12739@aragorn>
References: <20070607194547.GA22541@aragorn> <46692915.6030106@raulete.net>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <46692915.6030106@raulete.net>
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
X-List-Received-Date: Fri, 08 Jun 2007 17:34:19 -0000

On Fri, Jun 08, 2007 at 12:01:57PM +0200, adrian15 wrote:
> Robert Millan escribió:
> >I'm attaching a small utility to generate a floppy or cdrom (based on 
> >floppy
> >emulation) rescue image, that takes all the hassle of generating the image 
> >and
> >doesn't need root permissions.
> >
> >If nobody objects, I'd like to put this in CVS.
> 
> The rescue disk can recover a grub2 installation with something similar 
> to the grub legacys' root and setup commands ?

No, that's not possible with grub2 (due to design decisions).

> Or is it a disk that where you only see
> 
> grub rescue >
> 
> ?

Yes.  Well, you can also type commands in it ;-)

-- 
Robert Millan

My spam trap is honeypot@aybabtu.com.  Note: this address is only intended
for spam harvesters.  Writing to it will get you added to my black list.


