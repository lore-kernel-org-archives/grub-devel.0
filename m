Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MUkV8-0002wI-QX
	for mharc-grub-devel@gnu.org; Sat, 25 Jul 2009 12:53:38 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MUkV7-0002vj-7t
	for grub-devel@gnu.org; Sat, 25 Jul 2009 12:53:37 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MUkV2-0002ts-L5
	for grub-devel@gnu.org; Sat, 25 Jul 2009 12:53:36 -0400
Received: from [199.232.76.173] (port=35235 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MUkV2-0002tl-FI
	for grub-devel@gnu.org; Sat, 25 Jul 2009 12:53:32 -0400
Received: from moutng.kundenserver.de ([212.227.126.171]:61145)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <fzielcke@z-51.de>) id 1MUkV1-0001vt-Qr
	for grub-devel@gnu.org; Sat, 25 Jul 2009 12:53:32 -0400
Received: from [85.180.46.60] (e180046060.adsl.alicedsl.de [85.180.46.60])
	by mrelayeu.kundenserver.de (node=mreu1) with ESMTP (Nemesis)
	id 0MKv1o-1MUkUz2bmq-0007fW; Sat, 25 Jul 2009 18:53:29 +0200
From: Felix Zielcke <fzielcke@z-51.de>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <20090725164722.GQ12326@thorin>
References: <1248527638.3667.0.camel@fz.local> <20090725164722.GQ12326@thorin>
Content-Type: text/plain
Date: Sat, 25 Jul 2009 18:54:18 +0200
Message-Id: <1248540858.3667.5.camel@fz.local>
Mime-Version: 1.0
X-Mailer: Evolution 2.27.4 
Content-Transfer-Encoding: 7bit
X-Provags-ID: V01U2FsdGVkX1//X3ur3bRmYPmLefh0TkxwHxg1277Aes37dJW
	coGRFy9RMrRusKtT97UAZT8ydm/T/h/zG44i87xRDHrAftDIHg
	5ZMNol3c4HJwVZ+C/VSgw==
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [Fwd: Bug#538381: grub-pc: keystroke freezes grub2 at kernel
 selection menu]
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
X-List-Received-Date: Sat, 25 Jul 2009 16:53:37 -0000

Am Samstag, den 25.07.2009, 18:47 +0200 schrieb Robert Millan:
> On Sat, Jul 25, 2009 at 03:13:58PM +0200, Felix Zielcke wrote:
> > Anyone has an idea why keyboard in grub2 freezes but in grub-legacy not?
> 
> I'd suggest set debug=all and see the last thing GRUB did before freeze.
> 

I don't think it helps, the menu gets drawn over it and there is no
debug output after a keypress but I can ask him if you want.

-- 
Felix Zielcke
Proud Debian Maintainer



