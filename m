Received: from mailman by lists.gnu.org with archive (Exim 4.33)
	id 1CIAfg-0007bl-W5
	for mharc-grub-devel@gnu.org; Thu, 14 Oct 2004 14:49:53 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.33)
	id 1CIAff-0007bc-OR
	for grub-devel@gnu.org; Thu, 14 Oct 2004 14:49:51 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.33)
	id 1CIAff-0007bI-5H
	for grub-devel@gnu.org; Thu, 14 Oct 2004 14:49:51 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.33) id 1CIAff-0007b8-16
	for grub-devel@gnu.org; Thu, 14 Oct 2004 14:49:51 -0400
Received: from [32.97.110.133] (helo=e35.co.us.ibm.com)
	by monty-python.gnu.org with esmtp (TLSv1:DES-CBC3-SHA:168)
	(Exim 4.34) id 1CIAYR-0006dj-BS
	for grub-devel@gnu.org; Thu, 14 Oct 2004 14:42:23 -0400
Received: from northrelay02.pok.ibm.com (northrelay02.pok.ibm.com
	[9.56.224.150])
	by e35.co.us.ibm.com (8.12.10/8.12.9) with ESMTP id i9EIfTNX567632
	for <grub-devel@gnu.org>; Thu, 14 Oct 2004 14:41:35 -0400
Received: from basalt.austin.ibm.com (d01av02.pok.ibm.com [9.56.224.216])
	by northrelay02.pok.ibm.com (8.12.10/NCO/VER6.6) with ESMTP id
	i9EIgha0090122
	for <grub-devel@gnu.org>; Thu, 14 Oct 2004 14:42:43 -0400
From: Hollis Blanchard <hollis@penguinppc.org>
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Thu, 14 Oct 2004 13:38:04 +0000
User-Agent: KMail/1.7
References: <D718362E-1C05-11D9-AD2F-000A95A0560C@penguinppc.org>
	<17BF93EC-1DF0-11D9-84B9-000A95A0560C@penguinppc.org>
	<200410141849.41635.okuji@enbug.org>
In-Reply-To: <200410141849.41635.okuji@enbug.org>
MIME-Version: 1.0
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
Message-Id: <200410141338.04535.hollis@penguinppc.org>
Subject: Re: [ppc] ASFLAGS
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
X-List-Received-Date: Thu, 14 Oct 2004 18:49:51 -0000

On Thursday 14 October 2004 16:49, Yoshinori K. Okuji wrote:
> On Thursday 14 October 2004 16:48, Hollis Blanchard wrote:
> > Okujisan, do you know why genmk.rb isn't using ASFLAGS?
>
> Yes, it is a bug. Please fix it.

I don't know Ruby...

I did see code in genmk.rb that tried to distinguish between .c and .S files, 
but apparently it's not working.

> BTW, why does the ppc port use sbin_UTILITIES for grubof? This must be a
> wrong use. It should use pkgdata_IMAGES or something.

I think Marco mentioned that is a known problem.

-Hollis


