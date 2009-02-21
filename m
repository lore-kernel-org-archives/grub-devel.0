Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LarTm-0001dE-DC
	for mharc-grub-devel@gnu.org; Sat, 21 Feb 2009 08:01:14 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LarTk-0001cA-O8
	for grub-devel@gnu.org; Sat, 21 Feb 2009 08:01:12 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LarTj-0001b2-5c
	for grub-devel@gnu.org; Sat, 21 Feb 2009 08:01:12 -0500
Received: from [199.232.76.173] (port=45063 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LarTi-0001ar-Rc
	for grub-devel@gnu.org; Sat, 21 Feb 2009 08:01:10 -0500
Received: from aybabtu.com ([69.60.117.155]:57465)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1LarTi-00053x-CD
	for grub-devel@gnu.org; Sat, 21 Feb 2009 08:01:10 -0500
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>)
	id 1LarNC-0006wE-9R; Sat, 21 Feb 2009 13:54:26 +0100
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>)
	id 1LarTf-0004CU-HU; Sat, 21 Feb 2009 14:01:07 +0100
Date: Sat, 21 Feb 2009 14:01:07 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20090221130107.GB16068@thorin>
References: <1233040781.5108.98.camel@thor.local> <20090207194859.GC988@thorin>
	<20090207233836.1yh2s7te1ccgo0wc-cebfxv@webmail.spamcop.net>
	<1234259695.5081.680.camel@thor.local>
	<20090210144733.GC25305@thorin>
	<1234344297.5081.849.camel@thor.local>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <1234344297.5081.849.camel@thor.local>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Cc: Michel =?utf-8?Q?D=C3=A4nzer?= <michel@daenzer.net>
Subject: Re: hfs patch (Re: State of GRUB on PowerPC)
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
X-List-Received-Date: Sat, 21 Feb 2009 13:01:13 -0000

On Wed, Feb 11, 2009 at 10:24:57AM +0100, Michel Dänzer wrote:
> > So if the table is basicaly storing values that enumerate something, why are
> > we using hex to represent them?  Hex gives the impression they're an opaque
> > sort of thing, like code, bitmasks or magic numbers.
> 
> Your guess is as good as mine.
> [...]
> 
> > We'd also need to know what are these "'casefold' and 'order' tables from
> > ARDI's code", and what exactly means this is a "composition" of them.
> 
> Your guess is as good as mine.

My impression so far is that this is a confusing mess (which can probably
be fixed with a little effort), that this situation doesn't bother you at
all, and that you want to make it clear to us how all of this is irrelevant
to you.

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


