Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MAWPn-0001YW-Fi
	for mharc-grub-devel@gnu.org; Sat, 30 May 2009 17:48:31 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MAWPl-0001WK-Iw
	for grub-devel@gnu.org; Sat, 30 May 2009 17:48:29 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MAWPg-0001RZ-Vw
	for grub-devel@gnu.org; Sat, 30 May 2009 17:48:29 -0400
Received: from [199.232.76.173] (port=46374 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MAWPg-0001RF-Je
	for grub-devel@gnu.org; Sat, 30 May 2009 17:48:24 -0400
Received: from c60.cesmail.net ([216.154.195.49]:11429)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_ARCFOUR_SHA1:16)
	(Exim 4.60) (envelope-from <proski@gnu.org>) id 1MAWPg-0001Bq-0p
	for grub-devel@gnu.org; Sat, 30 May 2009 17:48:24 -0400
Received: from unknown (HELO smtprelay1.cesmail.net) ([192.168.1.111])
	by c60.cesmail.net with ESMTP; 30 May 2009 17:48:22 -0400
Received: from [192.168.0.22] (static-72-92-88-10.phlapa.fios.verizon.net
	[72.92.88.10])
	by smtprelay1.cesmail.net (Postfix) with ESMTPSA id 966F834C6D
	for <grub-devel@gnu.org>; Sat, 30 May 2009 17:48:21 -0400 (EDT)
From: Pavel Roskin <proski@gnu.org>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <d7ead6de0905300803w393f6e14x9e33048a129437e5@mail.gmail.com>
References: <d7ead6de0905300803w393f6e14x9e33048a129437e5@mail.gmail.com>
Content-Type: text/plain
Date: Sat, 30 May 2009 17:48:21 -0400
Message-Id: <1243720101.26819.3.camel@mj>
Mime-Version: 1.0
X-Mailer: Evolution 2.26.1 (2.26.1-2.fc11) 
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [PATH 13/18] Don't use aliases when compiled with Apple's CC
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
X-List-Received-Date: Sat, 30 May 2009 21:48:30 -0000

On Sat, 2009-05-30 at 17:03 +0200, Vladimir 'phcoder' Serbinenko wrote:
> Apple's toolchain has troubles handling aliases. Disable them when
> Apple's toolchain detected.

The patch does some other things.  In particular, it introduces
grub_macho2img.

> +      printf ("Invalid Mach-O fle\n");

I think you mean "file".

-- 
Regards,
Pavel Roskin


