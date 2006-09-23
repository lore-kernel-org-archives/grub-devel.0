Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1GR31D-0002Lr-O4
	for mharc-grub-devel@gnu.org; Sat, 23 Sep 2006 04:37:52 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1GR31A-0002Jb-Fa
	for grub-devel@gnu.org; Sat, 23 Sep 2006 04:37:48 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1GR318-0002IC-Hq
	for grub-devel@gnu.org; Sat, 23 Sep 2006 04:37:47 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1GR318-0002He-04
	for grub-devel@gnu.org; Sat, 23 Sep 2006 04:37:46 -0400
Received: from [69.60.117.155] (helo=aybabtu.com)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA:32)
	(Exim 4.52) id 1GR353-0002aR-4D
	for grub-devel@gnu.org; Sat, 23 Sep 2006 04:41:49 -0400
Received: from 138.red-62-57-141.user.auna.net ([62.57.141.138]
	helo=khazad.dyndns.org)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1GR30r-0005y0-KU
	for grub-devel@gnu.org; Sat, 23 Sep 2006 10:37:29 +0200
Received: from rmh by khazad.dyndns.org with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1GR31E-0003W3-4p
	for grub-devel@gnu.org; Sat, 23 Sep 2006 10:37:52 +0200
Date: Sat, 23 Sep 2006 10:37:52 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20060923083751.GA13466@khazad.dyndns.org>
References: <20060922163313.GA29160@khazad.dyndns.org>
	<200609230520.37732.okuji@enbug.org>
	<20060923072605.GA10850@khazad.dyndns.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20060923072605.GA10850@khazad.dyndns.org>
Organization: free as in freedom
X-Message-Flag: Microsoft discourages use of Outlook.
User-Agent: Mutt/1.5.13 (2006-08-11)
Subject: Re: [PATCH] grub-probefs --root-device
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
X-List-Received-Date: Sat, 23 Sep 2006 08:37:48 -0000


Uhm actualy, I'll need this on non-i386 too.  Can we enable grub-probe.c for all
platforms?  If the last part (about PC/BIOS translation) is i386-specific,
perhaps it could be conditionalised so that non-i386 can use
--target=(drive|device) ?

-- 
Robert Millan

My spam trap is honeypot@aybabtu.com.  Note: this address is only intended for
spam harvesters.  Writing to it will get you added to my black list.


