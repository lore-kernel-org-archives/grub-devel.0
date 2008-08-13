Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KTPqS-0004U7-9t
	for mharc-grub-devel@gnu.org; Wed, 13 Aug 2008 19:33:36 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KTPqP-0004P2-Pt
	for grub-devel@gnu.org; Wed, 13 Aug 2008 19:33:33 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KTPqN-0004L0-KE
	for grub-devel@gnu.org; Wed, 13 Aug 2008 19:33:33 -0400
Received: from [199.232.76.173] (port=33839 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KTPqN-0004Kn-Gt
	for grub-devel@gnu.org; Wed, 13 Aug 2008 19:33:31 -0400
Received: from aybabtu.com ([69.60.117.155]:58824)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1KTPqN-0001IH-5u
	for grub-devel@gnu.org; Wed, 13 Aug 2008 19:33:31 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.69) (envelope-from <rmh@aybabtu.com>) id 1KTPiD-0006zK-L7
	for grub-devel@gnu.org; Thu, 14 Aug 2008 01:25:06 +0200
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1KTPpB-0007Lx-HG
	for grub-devel@gnu.org; Thu, 14 Aug 2008 01:32:17 +0200
Date: Thu, 14 Aug 2008 01:32:17 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080813233217.GB23069@thorin>
References: <1218558487.19045.8.camel@fz.local>
	<1218558734.19045.10.camel@fz.local> <87fxp9di59.fsf@xs4all.nl>
	<20080812224041.GB3141@thorin>
	<1218606980.4008.9.camel@fz.local> <87abfhb60p.fsf@xs4all.nl>
	<1218659496.25595.7.camel@fz.local> <20080813215023.GA23069@thorin>
	<1218667156.4010.5.camel@fz.local>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <1218667156.4010.5.camel@fz.local>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [PATCH] kern/err.c + disk/raid.c error handling fixes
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
X-List-Received-Date: Wed, 13 Aug 2008 23:33:34 -0000

On Thu, Aug 14, 2008 at 12:39:16AM +0200, Felix Zielcke wrote:
> --- util/err.c	(Revision 0)
> +++ util/err.c	(Revision 0)
> @@ -0,0 +1,41 @@
> +/* err.c - util error printing routine */
> +/*
> + *  GRUB  --  GRand Unified Bootloader
> + *  Copyright (C) 2002,2005,2007  Free Software Foundation, Inc.

Remember to update copyright headers (in modified files as well)

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


