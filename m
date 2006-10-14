Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1GYouj-0003gC-VC
	for mharc-grub-devel@gnu.org; Sat, 14 Oct 2006 15:11:18 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1GYoui-0003bm-05
	for grub-devel@gnu.org; Sat, 14 Oct 2006 15:11:16 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1GYoug-0003Zm-Sz
	for grub-devel@gnu.org; Sat, 14 Oct 2006 15:11:15 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1GYoug-0003ZE-Ic
	for grub-devel@gnu.org; Sat, 14 Oct 2006 15:11:14 -0400
Received: from [69.60.117.155] (helo=aybabtu.com)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA:32)
	(Exim 4.52) id 1GYp3P-0005zI-MC
	for grub-devel@gnu.org; Sat, 14 Oct 2006 15:20:15 -0400
Received: from [87.219.167.193] (helo=khazad.dyndns.org)
	by aybabtu.com with esmtpsa (TLS-1.0:RSA_AES_256_CBC_SHA:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1GYouR-0002ba-V5
	for grub-devel@gnu.org; Sat, 14 Oct 2006 21:11:00 +0200
Received: from rmh by khazad.dyndns.org with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1GYouc-0006zA-GB
	for grub-devel@gnu.org; Sat, 14 Oct 2006 21:11:10 +0200
Date: Sat, 14 Oct 2006 21:11:10 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20061014191110.GA26782@khazad.dyndns.org>
References: <20060922163313.GA29160@khazad.dyndns.org>
	<20061001192759.GA32683@khazad.dyndns.org>
	<20061014100620.GA11579@khazad.dyndns.org>
	<200610141210.49817.okuji@enbug.org>
	<20061014190432.GA26048@khazad.dyndns.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20061014190432.GA26048@khazad.dyndns.org>
Organization: free as in freedom
X-Message-Flag: Microsoft discourages use of Outlook.
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
Subject: Re: ping (Re: [PATCH] grub-probefs --root-device)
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
X-List-Received-Date: Sat, 14 Oct 2006 19:11:16 -0000

On Sat, Oct 14, 2006 at 09:04:32PM +0200, Robert Millan wrote:
> 
> Committed, thanks!

Btw, for --target=device and --target=drive, the new grub-probe command should
also be usable on non-i386.  I think we just need to disable some code.  Any
powerpc user wants to give that a try?

-- 
Robert Millan

My spam trap is honeypot@aybabtu.com.  Note: this address is only intended for
spam harvesters.  Writing to it will get you added to my black list.


