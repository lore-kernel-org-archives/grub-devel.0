Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LatIr-0003yb-Cr
	for mharc-grub-devel@gnu.org; Sat, 21 Feb 2009 09:58:05 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LatIp-0003xC-Ks
	for grub-devel@gnu.org; Sat, 21 Feb 2009 09:58:03 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LatIo-0003va-Gw
	for grub-devel@gnu.org; Sat, 21 Feb 2009 09:58:03 -0500
Received: from [199.232.76.173] (port=44641 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LatIo-0003vJ-AL
	for grub-devel@gnu.org; Sat, 21 Feb 2009 09:58:02 -0500
Received: from aybabtu.com ([69.60.117.155]:58039)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1LatIn-0005zU-TC
	for grub-devel@gnu.org; Sat, 21 Feb 2009 09:58:02 -0500
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1LatCH-0007Yk-MP
	for grub-devel@gnu.org; Sat, 21 Feb 2009 15:51:18 +0100
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1LatIl-0004W9-7f
	for grub-devel@gnu.org; Sat, 21 Feb 2009 15:57:59 +0100
Date: Sat, 21 Feb 2009 15:57:59 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20090221145759.GB16851@thorin>
References: <4991C150.3090504@student.ethz.ch>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <4991C150.3090504@student.ethz.ch>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [PATCH] Long linux kernel command lines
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
X-List-Received-Date: Sat, 21 Feb 2009 14:58:03 -0000

On Tue, Feb 10, 2009 at 07:02:56PM +0100, Jan Alsenz wrote:
> Hello!
> 
> I just noticed, that the pc linux loader (loader/i386/pc/linux.c) always
> truncates the kernel command line to less than 256 characters.
> Well since I needed a longer command line, I fixed this problem.

Hi,

Thanks for your effort, but note that this can't be changed carelessly.  It's
possible we have this limit for backward compatibility.

If newer versions of Linux allow a longer cmdline, our code should check for
that instead.

Also, would be cool if you can check whether loader/i386/linux.c also has
this problem.

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


