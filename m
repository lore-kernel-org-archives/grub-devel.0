Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1GRnOz-0007lZ-R3
	for mharc-grub-devel@gnu.org; Mon, 25 Sep 2006 06:09:29 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1GRnOx-0007kg-NM
	for grub-devel@gnu.org; Mon, 25 Sep 2006 06:09:27 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1GRnOu-0007j8-GX
	for grub-devel@gnu.org; Mon, 25 Sep 2006 06:09:27 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1GRnOu-0007iw-D4
	for grub-devel@gnu.org; Mon, 25 Sep 2006 06:09:24 -0400
Received: from [69.60.117.155] (helo=aybabtu.com)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA:32)
	(Exim 4.52) id 1GRnTI-0001Jy-8S
	for grub-devel@gnu.org; Mon, 25 Sep 2006 06:13:56 -0400
Received: from 138.red-62-57-141.user.auna.net ([62.57.141.138]
	helo=khazad.dyndns.org)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1GRnOb-0004Kk-G6
	for grub-devel@gnu.org; Mon, 25 Sep 2006 12:09:05 +0200
Received: from rmh by khazad.dyndns.org with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1GRnP7-0005hZ-RG
	for grub-devel@gnu.org; Mon, 25 Sep 2006 12:09:37 +0200
Date: Mon, 25 Sep 2006 12:09:27 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20060925100927.GA21876@khazad.dyndns.org>
References: <20060922163313.GA29160@khazad.dyndns.org>
	<200609230520.37732.okuji@enbug.org>
	<20060923072605.GA10850@khazad.dyndns.org>
	<20060923083751.GA13466@khazad.dyndns.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20060923083751.GA13466@khazad.dyndns.org>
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
X-List-Received-Date: Mon, 25 Sep 2006 10:09:28 -0000

On Sat, Sep 23, 2006 at 10:37:52AM +0200, Robert Millan wrote:
> 
> Uhm actualy, I'll need this on non-i386 too.  Can we enable grub-probe.c for all
> platforms?  If the last part (about PC/BIOS translation) is i386-specific,
> perhaps it could be conditionalised so that non-i386 can use
> --target=(drive|device) ?

Looking at how grub-probefs depends on other pc/i386 stuff, perhaps it would
make more sense to merge this first and then try writing a different grub-probe
for the other arches.

Does my last patch look fine for commit?

-- 
Robert Millan

My spam trap is honeypot@aybabtu.com.  Note: this address is only intended for
spam harvesters.  Writing to it will get you added to my black list.


