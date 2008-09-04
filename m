Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KbFKX-000407-Lg
	for mharc-grub-devel@gnu.org; Thu, 04 Sep 2008 09:57:01 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KbFKV-0003zT-5G
	for grub-devel@gnu.org; Thu, 04 Sep 2008 09:56:59 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KbFKR-0003yF-1v
	for grub-devel@gnu.org; Thu, 04 Sep 2008 09:56:58 -0400
Received: from [199.232.76.173] (port=47744 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KbFKQ-0003y7-PB
	for grub-devel@gnu.org; Thu, 04 Sep 2008 09:56:54 -0400
Received: from c60.cesmail.net ([216.154.195.49]:14441)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_ARCFOUR_SHA1:16)
	(Exim 4.60) (envelope-from <proski@gnu.org>) id 1KbFKQ-0000BZ-Hb
	for grub-devel@gnu.org; Thu, 04 Sep 2008 09:56:54 -0400
Received: from unknown (HELO relay.cesmail.net) ([192.168.1.81])
	by c60.cesmail.net with ESMTP; 04 Sep 2008 09:57:58 -0400
Received: from [192.168.0.21] (static-72-92-88-10.phlapa.fios.verizon.net
	[72.92.88.10])
	by relay.cesmail.net (Postfix) with ESMTP id E92C04F186A
	for <grub-devel@gnu.org>; Thu,  4 Sep 2008 09:56:52 -0400 (EDT)
From: Pavel Roskin <proski@gnu.org>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <1220530928.4167.49.camel@fz.local>
References: <1220530928.4167.49.camel@fz.local>
Content-Type: text/plain
Date: Thu, 04 Sep 2008 09:56:51 -0400
Message-Id: <1220536611.16992.1.camel@dv>
Mime-Version: 1.0
X-Mailer: Evolution 2.22.3.1 (2.22.3.1-1.fc9) 
Content-Transfer-Encoding: 7bit
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [RFC] rename update-grub to update-grubcfg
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
X-List-Received-Date: Thu, 04 Sep 2008 13:56:59 -0000

On Thu, 2008-09-04 at 14:22 +0200, Felix Zielcke wrote:
> There was already the topic to rename update-grub to grub-update[0]
> 
> On Debian such things are always called update-something not
> something-update[1]
> 
> I just told again in a Debian Bugreport to use grub-install to update
> grub in real.
> 
> So I suggest to rename update-grub to something like update-grubcfg or
> update-grub-cfg in the hope this makes it more clear for people that
> this is mainly for /boot/grub/grub.cfg and not for updating everything
> else for grub too.

If you are going to rename it, please use a name starting with "grub",
not with "update".  Debian is free to provide a wrapper starting with
"update".

-- 
Regards,
Pavel Roskin


