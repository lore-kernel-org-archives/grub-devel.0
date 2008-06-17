Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1K8ddV-0007BI-I5
	for mharc-grub-devel@gnu.org; Tue, 17 Jun 2008 12:02:21 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1K8ddQ-0007Ad-I3
	for grub-devel@gnu.org; Tue, 17 Jun 2008 12:02:16 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1K8ddP-0007A9-Nr
	for grub-devel@gnu.org; Tue, 17 Jun 2008 12:02:15 -0400
Received: from [199.232.76.173] (port=48724 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1K8ddO-00079v-Pt
	for grub-devel@gnu.org; Tue, 17 Jun 2008 12:02:15 -0400
Received: from c60.cesmail.net ([216.154.195.49]:7808)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_ARCFOUR_SHA1:16)
	(Exim 4.60) (envelope-from <proski@gnu.org>) id 1K8ddO-0003O8-9l
	for grub-devel@gnu.org; Tue, 17 Jun 2008 12:02:14 -0400
Received: from unknown (HELO relay.cesmail.net) ([192.168.1.81])
	by c60.cesmail.net with ESMTP; 17 Jun 2008 12:02:13 -0400
Received: from [192.168.0.21] (static-72-92-88-10.phlapa.fios.verizon.net
	[72.92.88.10])
	by relay.cesmail.net (Postfix) with ESMTP id 6099C619058
	for <grub-devel@gnu.org>; Tue, 17 Jun 2008 12:02:13 -0400 (EDT)
From: Pavel Roskin <proski@gnu.org>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <ca0f59980806170844g2e67b35bt5f76b732ee170d2e@mail.gmail.com>
References: <ca0f59980806170844g2e67b35bt5f76b732ee170d2e@mail.gmail.com>
Content-Type: text/plain
Date: Tue, 17 Jun 2008 12:02:12 -0400
Message-Id: <1213718532.11567.28.camel@dv>
Mime-Version: 1.0
X-Mailer: Evolution 2.22.2 (2.22.2-2.fc9) 
Content-Transfer-Encoding: 7bit
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [PATCH] Patch for the open hackware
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
X-List-Received-Date: Tue, 17 Jun 2008 16:02:16 -0000

On Tue, 2008-06-17 at 23:44 +0800, Bean wrote:
> Hi,
> 
> This patch fix a few problem regarding the open hackware
> implementation of qemu-ppc:
> 
> 1, halts when calling grub_ieee1275_interpret
> Add new flag GRUB_IEEE1275_FLAG_CANNOT_INTERPRET
> 
> 2, no memory map, which cause out of memory error
> Add new flag GRUB_IEEE1275_FLAG_FORCE_CLAIM, just claim what we need.
> 
> 3. Can't understand ansi sequence.
> Add new flag GRUB_IEEE1275_FLAG_NO_ANSI

Looks good to me!

-- 
Regards,
Pavel Roskin


