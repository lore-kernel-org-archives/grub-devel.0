Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Mh0xx-00052U-Kn
	for mharc-grub-devel@gnu.org; Fri, 28 Aug 2009 08:54:05 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Mh0xv-0004zn-Mw
	for grub-devel@gnu.org; Fri, 28 Aug 2009 08:54:03 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Mh0xq-0004tu-Ne
	for grub-devel@gnu.org; Fri, 28 Aug 2009 08:54:03 -0400
Received: from [199.232.76.173] (port=42561 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Mh0xq-0004tT-8N
	for grub-devel@gnu.org; Fri, 28 Aug 2009 08:53:58 -0400
Received: from xvm-190-8.ghst.net ([217.70.190.8]:57773 helo=aybabtu.com)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1Mh0xp-0008V0-QV
	for grub-devel@gnu.org; Fri, 28 Aug 2009 08:53:58 -0400
Received: from [192.168.10.10] (helo=localhost)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1Mh0xo-0002VK-C4
	for grub-devel@gnu.org; Fri, 28 Aug 2009 14:53:56 +0200
Received: from rmh by localhost with local (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1Mh0xn-0003x9-Ro
	for grub-devel@gnu.org; Fri, 28 Aug 2009 14:53:55 +0200
Date: Fri, 28 Aug 2009 14:53:55 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20090828125355.GF15030@thorin>
References: <1251394427.2664.28.camel@fz.local>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <1251394427.2664.28.camel@fz.local>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: [Fwd: Bug#543950: grub-pc(GNU/kFreeBSD): wrong root fs type]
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
X-List-Received-Date: Fri, 28 Aug 2009 12:54:03 -0000

On Thu, Aug 27, 2009 at 07:33:47PM +0200, Felix Zielcke wrote:
> Seems like the ufs split breaks seting the root for FreeBSD:

I have a pending rewrite of 10_freebsd.in (there was a thread about this),
which is waiting on a portable "make path relative to its root" method.

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


