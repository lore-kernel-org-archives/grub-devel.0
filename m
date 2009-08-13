Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MbhJW-0007dV-Rl
	for mharc-grub-devel@gnu.org; Thu, 13 Aug 2009 16:54:22 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MbhJU-0007cy-Vn
	for grub-devel@gnu.org; Thu, 13 Aug 2009 16:54:21 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MbhJQ-0007bG-Er
	for grub-devel@gnu.org; Thu, 13 Aug 2009 16:54:20 -0400
Received: from [199.232.76.173] (port=54113 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MbhJQ-0007bC-5V
	for grub-devel@gnu.org; Thu, 13 Aug 2009 16:54:16 -0400
Received: from xvm-190-8.ghst.net ([217.70.190.8]:38262 helo=aybabtu.com)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1MbhJP-00017c-Kt
	for grub-devel@gnu.org; Thu, 13 Aug 2009 16:54:15 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1MbhJM-0000X8-U1
	for grub-devel@gnu.org; Thu, 13 Aug 2009 22:54:14 +0200
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1MbhJH-00061X-Ks
	for grub-devel@gnu.org; Thu, 13 Aug 2009 22:54:07 +0200
Date: Thu, 13 Aug 2009 22:54:07 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20090813205407.GN22130@thorin>
References: <20090812231214.2f6ecac3@shiva.selfip.org>
	<d7ead6de0908121312u602c1e13i95551ed63054667d@mail.gmail.com>
	<5277f7fa0908130230w3e307b85q7f4c4d1605a60af5@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <5277f7fa0908130230w3e307b85q7f4c4d1605a60af5@mail.gmail.com>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: Is it possible to boot Syslinux com32 module from grub2 ?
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
X-List-Received-Date: Thu, 13 Aug 2009 20:54:21 -0000

On Thu, Aug 13, 2009 at 03:00:51PM +0530, J.Bakshi wrote:
> 
> Rather than porting, I like to boot it from grub but it is a syslinux
> module and I don't know if it works at all. Can I use the chainloader
> to boot syslinux and let it do the rest of the thing ?

Why don't you port it to Multiboot instead?  Multiboot is very simple to
generate, since it doesn't impose any object format (generally, ELF is
used).

Check docs/kernel.c in GRUB Legacy for an example.

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


