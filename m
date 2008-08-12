Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KSw1Z-0005IK-2O
	for mharc-grub-devel@gnu.org; Tue, 12 Aug 2008 11:43:05 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KSw1Y-0005HI-1E
	for grub-devel@gnu.org; Tue, 12 Aug 2008 11:43:04 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KSw1V-0005El-3c
	for grub-devel@gnu.org; Tue, 12 Aug 2008 11:43:03 -0400
Received: from [199.232.76.173] (port=52136 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KSw1U-0005Ea-To
	for grub-devel@gnu.org; Tue, 12 Aug 2008 11:43:00 -0400
Received: from aybabtu.com ([69.60.117.155]:51177)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1KSw1U-0002bC-I9
	for grub-devel@gnu.org; Tue, 12 Aug 2008 11:43:00 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.69) (envelope-from <rmh@aybabtu.com>) id 1KSvtU-000274-0U
	for grub-devel@gnu.org; Tue, 12 Aug 2008 17:34:44 +0200
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1KSw0L-0006b0-UF
	for grub-devel@gnu.org; Tue, 12 Aug 2008 17:41:49 +0200
Date: Tue, 12 Aug 2008 17:41:49 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080812154149.GB24956@thorin>
References: <1218555015.1604.6.camel@fz.local>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <1218555015.1604.6.camel@fz.local>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [PATCH] change grub_print_error to use stderr for the utils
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
X-List-Received-Date: Tue, 12 Aug 2008 15:43:04 -0000

On Tue, Aug 12, 2008 at 05:30:15PM +0200, Felix Zielcke wrote:
> 
> 2008-08-12  Felix Zielcke <fzielcke@z-51.de>
> 
>         * kern/err.c [GRUB_UTIL]: Include <stdio.h>.
>           (grub_print_error) [GRUB_UTIL]: Use fprintf (stderr, ...) instead of 
>           grub_printf.

IIRC we usually put the [FOO] before the (bar).

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


