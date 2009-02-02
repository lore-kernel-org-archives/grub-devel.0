Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LTtCJ-00006y-40
	for mharc-grub-devel@gnu.org; Mon, 02 Feb 2009 02:26:23 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LTtCH-00006k-Fn
	for grub-devel@gnu.org; Mon, 02 Feb 2009 02:26:21 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LTtCE-00006X-O7
	for grub-devel@gnu.org; Mon, 02 Feb 2009 02:26:20 -0500
Received: from [199.232.76.173] (port=54928 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LTtCE-00006U-JR
	for grub-devel@gnu.org; Mon, 02 Feb 2009 02:26:18 -0500
Received: from moutng.kundenserver.de ([212.227.17.8]:52337)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <fzielcke@z-51.de>) id 1LTtCE-0002Hd-3N
	for grub-devel@gnu.org; Mon, 02 Feb 2009 02:26:18 -0500
Received: from [85.180.5.230] (e180005230.adsl.alicedsl.de [85.180.5.230])
	by mrelayeu.kundenserver.de (node=mrelayeu4) with ESMTP (Nemesis)
	id 0ML21M-1LTtCC1bBj-0007uW; Mon, 02 Feb 2009 08:26:16 +0100
From: Felix Zielcke <fzielcke@z-51.de>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <49861F71.5070607@earthlink.net>
References: <498525F5.7060609@earthlink.net> <498561A1.4090407@nic.fi>
	<4985BA25.4080506@earthlink.net> <1233501790.3440.1.camel@fz.local>
	<4985C9B9.3040100@earthlink.net> <1233504820.3440.4.camel@fz.local>
	<4985E340.2050207@earthlink.net> <1233512198.3440.11.camel@fz.local>
	<49861F71.5070607@earthlink.net>
Content-Type: text/plain
Date: Mon, 02 Feb 2009 08:26:19 +0100
Message-Id: <1233559579.3417.0.camel@fz.local>
Mime-Version: 1.0
X-Mailer: Evolution 2.22.3.1 
Content-Transfer-Encoding: 7bit
X-Provags-ID: V01U2FsdGVkX190HOaSRpofOhoOypAeBJHGWmAI91Aq0cY7gEW
	CfEMCCpuWme7qYcMEWOXTACZhrrCR5E4uXG/iPrdDTCJrb7QaG
	+L4VLL2P1Lmw4OIGjRW3PXRja9paXJE
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: Help with Grub2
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
X-List-Received-Date: Mon, 02 Feb 2009 07:26:21 -0000

Am Sonntag, den 01.02.2009, 17:17 -0500 schrieb BandiPat:

> One last question Felix, I hope.  I think it will be, I just want this 
> last part to work.  I have the bf-utf-source package which appears to 
> only copy two .bdf files to /usr/src and nothing else.  Can I safely 
> assume then that I can extract the contents out and manually copy them 
> to /usr/src and grub2 will be happy?

Yes this works.

> Except of course doing the above configure for grub-mkfont, I need do 
> nothing else except provide the unifont.bdf?  If that is the case, then 
> I'll just add these to my Zenwalk package for grub2, so it will be 
> complete and ready for images?

Yes.


-- 
Felix Zielcke



