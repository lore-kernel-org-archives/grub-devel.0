Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MIpnN-0006hq-GH
	for mharc-grub-devel@gnu.org; Mon, 22 Jun 2009 16:07:13 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MIpnM-0006hh-IE
	for grub-devel@gnu.org; Mon, 22 Jun 2009 16:07:12 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MIpnI-0006g9-0x
	for grub-devel@gnu.org; Mon, 22 Jun 2009 16:07:12 -0400
Received: from [199.232.76.173] (port=47129 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MIpnH-0006g6-Rw
	for grub-devel@gnu.org; Mon, 22 Jun 2009 16:07:07 -0400
Received: from c60.cesmail.net ([216.154.195.49]:44026)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_ARCFOUR_SHA1:16)
	(Exim 4.60) (envelope-from <proski@gnu.org>) id 1MIpnH-0000fQ-C9
	for grub-devel@gnu.org; Mon, 22 Jun 2009 16:07:07 -0400
Received: from unknown (HELO smtprelay1.cesmail.net) ([192.168.1.111])
	by c60.cesmail.net with ESMTP; 22 Jun 2009 16:07:05 -0400
Received: from [192.168.0.22] (static-72-92-88-10.phlapa.fios.verizon.net
	[72.92.88.10])
	by smtprelay1.cesmail.net (Postfix) with ESMTPSA id B4C8234C69
	for <grub-devel@gnu.org>; Mon, 22 Jun 2009 16:07:04 -0400 (EDT)
From: Pavel Roskin <proski@gnu.org>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <ca0f59980906221250g6912ce6fh3cde605cffbac08d@mail.gmail.com>
References: <ca0f59980906210433j1d89d0a6td3a9add7a427ae11@mail.gmail.com>
	<20090622094429.GB8969@thorin>
	<ca0f59980906220326i37739672y4c5150abe830257c@mail.gmail.com>
	<20090622105959.GI8969@thorin>
	<ca0f59980906221037i7d8af6ma17e27683d6c3488@mail.gmail.com>
	<1245695500.1926.10.camel@mj>
	<ca0f59980906221149r57871fa8t42552bedcffc40f8@mail.gmail.com>
	<1245697145.1926.11.camel@mj>
	<ca0f59980906221215v62b5cdf9x2dfd1a95ca5abcd8@mail.gmail.com>
	<1245698882.24040.1.camel@mj>
	<ca0f59980906221250g6912ce6fh3cde605cffbac08d@mail.gmail.com>
Content-Type: text/plain
Date: Mon, 22 Jun 2009 16:06:50 -0400
Message-Id: <1245701210.2754.12.camel@mj>
Mime-Version: 1.0
X-Mailer: Evolution 2.26.2 (2.26.2-1.fc11) 
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [PATCH] File access library for lua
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
X-List-Received-Date: Mon, 22 Jun 2009 20:07:12 -0000

On Tue, 2009-06-23 at 03:50 +0800, Bean wrote:

> strange, it's working here, what's the device list ?

My mistake.  I installed an unpatched GRUB.

The entries are created now.  However, the initrd is not picked up.  The
old kernel (vmlinuz-2.6.30-wl.old) goes before the new one
(vmlinuz-2.6.30-wl).  And most importantly, the syntax for the root
command is wrong.

"root hd0,3" has not effect.  "root (hd0,3)" and "root=hd0,3" work.
Yes, that's a bug in the root command.

-- 
Regards,
Pavel Roskin


