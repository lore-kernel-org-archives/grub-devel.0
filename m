Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MUk0V-0005BG-Fb
	for mharc-grub-devel@gnu.org; Sat, 25 Jul 2009 12:21:59 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MUk0T-0005Aq-A4
	for grub-devel@gnu.org; Sat, 25 Jul 2009 12:21:57 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MUk0O-00059b-5a
	for grub-devel@gnu.org; Sat, 25 Jul 2009 12:21:56 -0400
Received: from [199.232.76.173] (port=37536 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MUk0O-00059W-2a
	for grub-devel@gnu.org; Sat, 25 Jul 2009 12:21:52 -0400
Received: from moutng.kundenserver.de ([212.227.17.9]:60490)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <fzielcke@z-51.de>) id 1MUk0N-0003SR-HW
	for grub-devel@gnu.org; Sat, 25 Jul 2009 12:21:51 -0400
Received: from [85.180.46.60] (e180046060.adsl.alicedsl.de [85.180.46.60])
	by mrelayeu.kundenserver.de (node=mrbap2) with ESMTP (Nemesis)
	id 0MKt72-1MUk0M0Ea2-0009ef; Sat, 25 Jul 2009 18:21:50 +0200
From: Felix Zielcke <fzielcke@z-51.de>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <20090725160419.GA12326@thorin>
References: <20090208134953.00aef328@gibibit.com>
	<20090209141116.GD4394@thorin> <20090209082425.3d5ff676@gibibit.com>
	<1244716115.3552.0.camel@fz.local>
	<d7ead6de0906111431w18074b9fg682bc2e62d6fdd38@mail.gmail.com>
	<1248470279.3510.80.camel@fz.local>  <20090725160419.GA12326@thorin>
Content-Type: text/plain
Date: Sat, 25 Jul 2009 18:22:38 +0200
Message-Id: <1248538958.3667.1.camel@fz.local>
Mime-Version: 1.0
X-Mailer: Evolution 2.27.4 
Content-Transfer-Encoding: 7bit
X-Provags-ID: V01U2FsdGVkX1+QbnZJlgWW4xEsWAz09vA3ipIo0JaHWs0d1+u
	IUD7bzXr9sfKU+4cDPTkDeCPnKGNCkxcbUzVq5qnEjdwqolzhA
	khNkAEVkBm2k/g3W0/eZQ4m7oL2vPta
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [PATCH] Faster text rendering by optimizing font glyph lookup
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
X-List-Received-Date: Sat, 25 Jul 2009 16:21:57 -0000

Am Samstag, den 25.07.2009, 18:04 +0200 schrieb Robert Millan:
> On Fri, Jul 24, 2009 at 11:17:59PM +0200, Felix Zielcke wrote:
> > 
> > So if there still won't come up objections against this, then I'll do
> > the change, then at least an Ubuntu bug report can be closed.
> 
> I think it's fine, but is this an upstream change or a debian change?  IIRC
> the default font selection is in grub-mkconfig.
> 

Upstream. There you changed the default from unicode.pff to ascii.pff.

-- 
Felix Zielcke
Proud Debian Maintainer



