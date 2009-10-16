Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MynVX-0004CR-QA
	for mharc-grub-devel@gnu.org; Fri, 16 Oct 2009 10:10:15 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MynVR-0004BG-LQ
	for grub-devel@gnu.org; Fri, 16 Oct 2009 10:10:09 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MynVM-000449-GM
	for grub-devel@gnu.org; Fri, 16 Oct 2009 10:10:08 -0400
Received: from [199.232.76.173] (port=39937 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MynVM-00043t-9y
	for grub-devel@gnu.org; Fri, 16 Oct 2009 10:10:04 -0400
Received: from c60.cesmail.net ([216.154.195.49]:18662)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_ARCFOUR_SHA1:16)
	(Exim 4.60) (envelope-from <proski@gnu.org>) id 1MynVL-0003Zb-ON
	for grub-devel@gnu.org; Fri, 16 Oct 2009 10:10:03 -0400
Received: from unknown (HELO delta2) ([192.168.1.50])
	by c60.cesmail.net with ESMTP; 16 Oct 2009 10:10:03 -0400
Received: from c-76-117-212-247.hsd1.pa.comcast.net
	(c-76-117-212-247.hsd1.pa.comcast.net [76.117.212.247]) by
	webmail.spamcop.net (Horde MIME library) with HTTP; Fri, 16 Oct 2009
	10:10:02 -0400
Message-ID: <20091016101002.i37z2i13400cow44-cebfxv@webmail.spamcop.net>
Date: Fri, 16 Oct 2009 10:10:02 -0400
From: Pavel Roskin <proski@gnu.org>
To: David Miller <davem@davemloft.net>
References: <20091012.032838.82254107.davem@davemloft.net>
	<4AD70E53.80004@gmail.com> <1255646501.13480.32.camel@mj>
	<20091016.054440.193711272.davem@davemloft.net>
In-Reply-To: <20091016.054440.193711272.davem@davemloft.net>
MIME-Version: 1.0
Content-Type: text/plain;
	charset=ISO-8859-1;
	DelSp="Yes";
	format="flowed"
Content-Disposition: inline
Content-Transfer-Encoding: 7bit
User-Agent: Internet Messaging Program (IMP) H3 (4.1.4)
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Cc: phcoder@gmail.com, bean123ch@gmail.com, grub-devel@gnu.org
Subject: Re: powerpc/sparc problems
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
X-List-Received-Date: Fri, 16 Oct 2009 14:10:11 -0000

Quoting David Miller <davem@davemloft.net>:

> From: Pavel Roskin <proski@gnu.org>
> Date: Thu, 15 Oct 2009 18:41:41 -0400
>
>> This makes me think that checks for __bswapsi2 and  __bswapdi2 will fail
>> on Sparc64, even if those functions are present and even if
>> --disable-werror is used.
>
> They worked perfectly fine for me on a real system with
> a real compiler and glibc.

I don't think we can rely on testing done months ago.  Now that we use  
-Werror by default, the checks would fail even natively.  It they  
don't, I'd like to see the relevant excerpt from your config.log.

I'm going to test the native PowerPC build later today.

-- 
Regards,
Pavel Roskin


