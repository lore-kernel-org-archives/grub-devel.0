Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KbI1k-0008PL-Ih
	for mharc-grub-devel@gnu.org; Thu, 04 Sep 2008 12:49:48 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KbI1i-0008PD-Sz
	for grub-devel@gnu.org; Thu, 04 Sep 2008 12:49:46 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KbI1h-0008Oz-GJ
	for grub-devel@gnu.org; Thu, 04 Sep 2008 12:49:45 -0400
Received: from [199.232.76.173] (port=55593 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KbI1h-0008Ow-Bp
	for grub-devel@gnu.org; Thu, 04 Sep 2008 12:49:45 -0400
Received: from c60.cesmail.net ([216.154.195.49]:23300)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_ARCFOUR_SHA1:16)
	(Exim 4.60) (envelope-from <proski@gnu.org>) id 1KbI1g-0005rY-Tq
	for grub-devel@gnu.org; Thu, 04 Sep 2008 12:49:45 -0400
Received: from unknown (HELO relay.cesmail.net) ([192.168.1.81])
	by c60.cesmail.net with ESMTP; 04 Sep 2008 12:50:53 -0400
Received: from [192.168.0.21] (static-72-92-88-10.phlapa.fios.verizon.net
	[72.92.88.10])
	by relay.cesmail.net (Postfix) with ESMTP id E819A4F1869
	for <grub-devel@gnu.org>; Thu,  4 Sep 2008 12:49:42 -0400 (EDT)
From: Pavel Roskin <proski@gnu.org>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <1220514312.4167.9.camel@fz.local>
References: <1220448464.4164.53.camel@fz.local> <1220485402.5868.8.camel@dv>
	<1220514312.4167.9.camel@fz.local>
Content-Type: text/plain
Date: Thu, 04 Sep 2008 12:49:41 -0400
Message-Id: <1220546981.16992.35.camel@dv>
Mime-Version: 1.0
X-Mailer: Evolution 2.22.3.1 (2.22.3.1-1.fc9) 
Content-Transfer-Encoding: 7bit
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [PATCH] update configure.ac to autoconf 2.61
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
X-List-Received-Date: Thu, 04 Sep 2008 16:49:47 -0000

On Thu, 2008-09-04 at 09:45 +0200, Felix Zielcke wrote:

> > Okuji wrote that he uses Autoconf 2.59, so it would be nice to check
> > that your changes would still work with that version.
> 
> Luckly it's still avaible in Debian oldstable (sarge)
> newest CentOS 5.2 even still has autoconf 2.59
> Changes are the same as with 2.61 so 2.59 seems to be fine.

I'm fine with the shorter patch, but I'd like you to wait a couple of
days in case there are any objections.

By the way, config.h.in is a generated file, so changes to it don't need
to be published.  The same applies to configure and *.mk files.

-- 
Regards,
Pavel Roskin


