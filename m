Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NANbp-0006r6-KD
	for mharc-grub-devel@gnu.org; Tue, 17 Nov 2009 07:56:37 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NANbm-0006q6-V2
	for grub-devel@gnu.org; Tue, 17 Nov 2009 07:56:34 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NANbi-0006nx-6B
	for grub-devel@gnu.org; Tue, 17 Nov 2009 07:56:34 -0500
Received: from [199.232.76.173] (port=59866 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NANbh-0006nk-N4
	for grub-devel@gnu.org; Tue, 17 Nov 2009 07:56:29 -0500
Received: from xvm-190-8.ghst.net ([217.70.190.8]:49704 helo=aybabtu.com)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1NANbg-0006au-Mp
	for grub-devel@gnu.org; Tue, 17 Nov 2009 07:56:28 -0500
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1NANbe-0006hv-Qr
	for grub-devel@gnu.org; Tue, 17 Nov 2009 13:56:27 +0100
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1NANbe-0003D0-9D
	for grub-devel@gnu.org; Tue, 17 Nov 2009 13:56:26 +0100
Date: Tue, 17 Nov 2009 13:56:26 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Message-ID: <20091117125626.GA12325@thorin>
References: <4B015812.3040808@gmail.com> <20091117122107.GA11991@thorin>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20091117122107.GA11991@thorin>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: [PATCH] Cryptography
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 17 Nov 2009 12:56:35 -0000

On Tue, Nov 17, 2009 at 01:21:07PM +0100, Robert Millan wrote:
> On Mon, Nov 16, 2009 at 02:48:02PM +0100, Vladimir 'phcoder' Serbinenko wrote:
> > === added file 'include/grub/cipher_wrap.h'
> > --- include/grub/cipher_wrap.h	1970-01-01 00:00:00 +0000
> > +++ include/grub/cipher_wrap.h	2009-11-13 16:51:09 +0000
> 
> Can we avoid cluttering the grub/ namespace with glue code?

Sorry, what I said is confusing.  I didn't mean the grub/ namespace, I mean
the "default" namespace (in which grub/* is included but also multiboot.h).

lib-linux has its own namespace where we put things like linux/* and asm/*,
I think a similar approach would be desireable for consistency.

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


