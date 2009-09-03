Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MjFjt-00042i-Iu
	for mharc-grub-devel@gnu.org; Thu, 03 Sep 2009 13:04:49 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MjFjs-00041W-4v
	for grub-devel@gnu.org; Thu, 03 Sep 2009 13:04:48 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MjFjn-0003wn-3k
	for grub-devel@gnu.org; Thu, 03 Sep 2009 13:04:47 -0400
Received: from [199.232.76.173] (port=38198 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MjFjm-0003wU-TW
	for grub-devel@gnu.org; Thu, 03 Sep 2009 13:04:42 -0400
Received: from xvm-190-8.ghst.net ([217.70.190.8]:57009 helo=aybabtu.com)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1MjFjm-0003mX-As
	for grub-devel@gnu.org; Thu, 03 Sep 2009 13:04:42 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1MjFjk-0005VV-M0
	for grub-devel@gnu.org; Thu, 03 Sep 2009 19:04:40 +0200
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1MjFjk-0000gf-0E
	for grub-devel@gnu.org; Thu, 03 Sep 2009 19:04:40 +0200
Date: Thu, 3 Sep 2009 19:04:40 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20090903170439.GA2611@thorin>
References: <d7ead6de0907230238n7b1d3515t6dd2b692e802f96e@mail.gmail.com>
	<1248384717.2661.109.camel@mj> <20090725162438.GI12326@thorin>
	<d7ead6de0908281221h5fa35634k774abf2fa6006d82@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <d7ead6de0908281221h5fa35634k774abf2fa6006d82@mail.gmail.com>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: [PATCH] zero-fill entry before asking BIOS for memory map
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
X-List-Received-Date: Thu, 03 Sep 2009 17:04:48 -0000

On Fri, Aug 28, 2009 at 09:21:02PM +0200, Vladimir 'phcoder' Serbinenko wrote:
> >> +     /* clear the request area, buggy BIOSes may not clear it */
> >> +     xor     %edi, %edi
> >> +     movl    %edi, 4(%eax)
> >> +     movl    %edi, 8(%eax)
> >> +     movl    %edi, 12(%eax)
> >> +     movl    %edi, 16(%eax)
> >> +     movl    %edi, 20(%eax)
> >
> > This effectively hardcodes sizeof(entry).  Can we avoid it?
> Can one or another version be merge for release?

Pavel's point is right.  I don't like hardcoding sizeof(entry), but the
alternatives seem worse.

Please, could you at least add a comment to clarify that 20 aka sizeof(entry)
is implicit here ?

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


