Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MPK1p-00069i-Gj
	for mharc-grub-devel@gnu.org; Fri, 10 Jul 2009 13:36:57 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MPK1n-00067u-5z
	for grub-devel@gnu.org; Fri, 10 Jul 2009 13:36:55 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MPK1i-00062G-9p
	for grub-devel@gnu.org; Fri, 10 Jul 2009 13:36:54 -0400
Received: from [199.232.76.173] (port=40527 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MPK1i-000626-5W
	for grub-devel@gnu.org; Fri, 10 Jul 2009 13:36:50 -0400
Received: from aybabtu.com ([69.60.117.155]:36652)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1MPK1h-0007uf-PH
	for grub-devel@gnu.org; Fri, 10 Jul 2009 13:36:49 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1MPIx2-0001yI-BW
	for grub-devel@gnu.org; Fri, 10 Jul 2009 18:27:56 +0200
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1MPK1f-0004Wd-BN
	for grub-devel@gnu.org; Fri, 10 Jul 2009 19:36:47 +0200
Date: Fri, 10 Jul 2009 19:36:47 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20090710173647.GH17114@thorin>
References: <4A55AE37.1060605@zetam.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <4A55AE37.1060605@zetam.org>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 1)
Subject: Re: [PATCH] unused constants in i386/boot.h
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
X-List-Received-Date: Fri, 10 Jul 2009 17:36:55 -0000

On Thu, Jul 09, 2009 at 10:45:43AM +0200, Yves Blusseau wrote:
> <!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN">
> <html>
> <head>
> </head>
> <body bgcolor="#ffffff" text="#000000">
> <div class="moz-text-flowed"
>  style="font-family: -moz-fixed; font-size: 13px;" lang="x-western">Here's
> the patch to remove unused constants.<br>
> The real constants used are GRUB_BOOT_MACHINE_KERNEL_ADDR and
> GRUB_BOOT_MACHINE_KERNEL_SEG.<br>

Hi,

As long as boot/i386/pc/boot.S has the variables whose offset these macros
are describing, I think it's fine to keep them.

Btw, please include a non-HTML version in your emails :-)

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


