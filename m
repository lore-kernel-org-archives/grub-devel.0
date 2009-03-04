Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LepSe-0003NO-Vw
	for mharc-grub-devel@gnu.org; Wed, 04 Mar 2009 06:40:29 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LepSc-0003Ly-Hq
	for grub-devel@gnu.org; Wed, 04 Mar 2009 06:40:26 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LepSa-0003LL-F8
	for grub-devel@gnu.org; Wed, 04 Mar 2009 06:40:26 -0500
Received: from [199.232.76.173] (port=47042 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LepSa-0003LF-Ao
	for grub-devel@gnu.org; Wed, 04 Mar 2009 06:40:24 -0500
Received: from mta-out.inet.fi ([195.156.147.13]:38443 helo=jenni2.inet.fi)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <chaac@nic.fi>) id 1LepSZ-0003P7-Q9
	for grub-devel@gnu.org; Wed, 04 Mar 2009 06:40:24 -0500
Received: from [192.168.1.102] (84.248.105.254) by jenni2.inet.fi (8.5.014)
	id 49ACEB21000FBE5F for grub-devel@gnu.org;
	Wed, 4 Mar 2009 13:40:23 +0200
Message-ID: <49AE68A4.1050406@nic.fi>
Date: Wed, 04 Mar 2009 13:40:20 +0200
From: =?ISO-8859-1?Q?Vesa_J=E4=E4skel=E4inen?= <chaac@nic.fi>
User-Agent: Thunderbird 2.0.0.19 (Windows/20081209)
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <20090303.181521.232154830.davem@davemloft.net>
In-Reply-To: <20090303.181521.232154830.davem@davemloft.net>
X-Enigmail-Version: 0.95.7
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: [PATCH 3/7]: Implement proper sparc64 kern startup.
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
X-List-Received-Date: Wed, 04 Mar 2009 11:40:26 -0000

David Miller wrote:
> This replaces the C implementation with a proper assembler
> one.  Also add missing grub_prefix[] declaration to
> kernel.h
> 
> 2009-03-03  David S. Miller  <davem@davemloft.net>
> 
> 	* kern/sparc64/ieee1275/init.c: Delete, replace with...
> 	* kern/sparc64/ieee1275/crt0.S: assembler implementation.
> 	* include/grub/sparc64/ieee1275/kernel.h: Declare grub_prefix[].

I must say that I am not familiar with sparc. But there were lots of
functions inside of init.c. Are those all not needed at all?

And if this is true. This patch is missing matching .rmk modifications...

Please have a look at other archs how it is done there.


