Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MfeTd-0005xz-AF
	for mharc-grub-devel@gnu.org; Mon, 24 Aug 2009 14:41:09 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MfeTa-0005wz-SV
	for grub-devel@gnu.org; Mon, 24 Aug 2009 14:41:06 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MfeTU-0005uE-OI
	for grub-devel@gnu.org; Mon, 24 Aug 2009 14:41:06 -0400
Received: from [199.232.76.173] (port=40091 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MfeTU-0005uA-IG
	for grub-devel@gnu.org; Mon, 24 Aug 2009 14:41:00 -0400
Received: from arnold.marlboro.edu ([206.192.68.78]:59563)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <ml@isaac.cedarswampstudios.org>) id 1MfeTU-0001K1-4r
	for grub-devel@gnu.org; Mon, 24 Aug 2009 14:41:00 -0400
Received: from [192.168.0.112] (71-10-231-36.dhcp.oxfr.ma.charter.com
	[71.10.231.36])
	by arnold.marlboro.edu (Postfix) with ESMTP id 0ADC4179871;
	Mon, 24 Aug 2009 14:38:36 -0400 (EDT)
Message-ID: <4A92DE2B.9030604@isaac.cedarswampstudios.org>
Date: Mon, 24 Aug 2009 14:38:35 -0400
From: Isaac Dupree <ml@isaac.cedarswampstudios.org>
User-Agent: Thunderbird 2.0.0.22 (X11/20090608)
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <d7ead6de0908190454p48dc43fche73e968f8523e835@mail.gmail.com>	<20090819153453.GG7859@thorin>	<d7ead6de0908190838n635efb79hbfb4b3b45c410885@mail.gmail.com>	<20090820162856.GE10903@thorin>	<d7ead6de0908201356w28b393d2pd4982b09fa26289e@mail.gmail.com>	<20090823103905.GE4130@thorin>	<d7ead6de0908240435y14077305p93248c85264abdea@mail.gmail.com>
	<d7ead6de0908240505k22cc7d86r93e303bb6992b213@mail.gmail.com>
In-Reply-To: <d7ead6de0908240505k22cc7d86r93e303bb6992b213@mail.gmail.com>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
X-Marlboro-Information: Please contact techsupport@marlboro.edu for more
	information
X-Marlboro-MailScanner-ID: 0ADC4179871.A89AE
X-Marlboro-MailScanner: clean
X-Marlboro-SpamCheck: not spam, SpamAssassin (not cached, score=-0.117,
	required 6, autolearn=disabled, BAYES_00 -2.60, J_CHICKENPOX_34 0.60,
	RCVD_IN_PBL 0.91, RCVD_IN_SORBS_DUL 0.88, RDNS_DYNAMIC 0.10)
X-Marlboro-MailScanner-From: ml@isaac.cedarswampstudios.org
X-Marlboro-MailScanner-Watermark: 1251743925.32634@W0tINhCKwC1pGfb2/iR0uQ
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6,
	seldom 2.4 (older, 4)
Subject: Re: [PATCH] import multiboot1 specification in grub trunk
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
X-List-Received-Date: Mon, 24 Aug 2009 18:41:07 -0000

Vladimir 'phcoder' Serbinenko wrote:
>> 8) COPYING contains GPLv2. fdl.texi isn't imported.
> I'm not a lawyer but following is my analysis
> AFAICT only example kernel is under GPL (v2 to be precise) the rest is
> either custom license, unclaimed copyright or non-copyrightable.
> IMO multiboot specification should be FDL with cover text "Multiboot
> specification"

It's better IIRC not to have any cover texts or invariant sections if we 
have a choice.  If we have any, then it doesn't fall within the Debian 
Free Software Guidelines and Debian et al. will be annoyed and not 
distribute it as much.  (Or we could use GPL3 or CC-BY-SA for the 
specification... or has the FSF produced any revisions of the FDL 
recently? I forget)

-Isaac


