Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MIgjU-0004rF-8O
	for mharc-grub-devel@gnu.org; Mon, 22 Jun 2009 06:26:36 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MIgjS-0004qR-SP
	for grub-devel@gnu.org; Mon, 22 Jun 2009 06:26:34 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MIgjN-0004o4-UO
	for grub-devel@gnu.org; Mon, 22 Jun 2009 06:26:34 -0400
Received: from [199.232.76.173] (port=33830 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MIgjN-0004nn-DQ
	for grub-devel@gnu.org; Mon, 22 Jun 2009 06:26:29 -0400
Received: from aybabtu.com ([69.60.117.155]:49412)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1MIgjN-0001EI-1Q
	for grub-devel@gnu.org; Mon, 22 Jun 2009 06:26:29 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1MIfgO-0006yX-7R
	for grub-devel@gnu.org; Mon, 22 Jun 2009 11:19:20 +0200
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1MIgjK-0005ML-0v
	for grub-devel@gnu.org; Mon, 22 Jun 2009 12:26:26 +0200
Date: Mon, 22 Jun 2009 12:26:26 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20090622102626.GE8969@thorin>
References: <20090621181748.GA21152@thorin> <20090621225332.GB2360@thorin>
	<1245633761.9864.34.camel@mj>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <1245633761.9864.34.camel@mj>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 1)
Subject: about Apple compiler (Re: [PATCH] access gdtdesc on segment 0
	unconditionally (Re: [PATCH] i386-qemu port))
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
X-List-Received-Date: Mon, 22 Jun 2009 10:26:35 -0000

On Sun, Jun 21, 2009 at 09:22:41PM -0400, Pavel Roskin wrote:
> 
> Then I guess the Apple compiler won't accepted %ds: either, so if we
> want to use %ds, we should omit it.

Btw, it's Apple assembler that matters here.  AFAIK their compiler is GCC.

I think those checks would need some adjustment, or it'll be a mess when
we want to support GNU binutils on MacOS.

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


