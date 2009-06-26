Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MKHTx-0002jV-6i
	for mharc-grub-devel@gnu.org; Fri, 26 Jun 2009 15:53:09 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MKHTv-0002jQ-W0
	for grub-devel@gnu.org; Fri, 26 Jun 2009 15:53:08 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MKHTr-0002ZM-GY
	for grub-devel@gnu.org; Fri, 26 Jun 2009 15:53:07 -0400
Received: from [199.232.76.173] (port=57375 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MKHTr-0002Yy-Az
	for grub-devel@gnu.org; Fri, 26 Jun 2009 15:53:03 -0400
Received: from c60.cesmail.net ([216.154.195.49]:28062)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_ARCFOUR_SHA1:16)
	(Exim 4.60) (envelope-from <proski@gnu.org>) id 1MKHTq-0005ws-FY
	for grub-devel@gnu.org; Fri, 26 Jun 2009 15:53:03 -0400
Received: from unknown (HELO smtprelay2.cesmail.net) ([192.168.1.112])
	by c60.cesmail.net with ESMTP; 26 Jun 2009 15:53:00 -0400
Received: from [192.168.0.22] (static-72-92-88-10.phlapa.fios.verizon.net
	[72.92.88.10])
	by smtprelay2.cesmail.net (Postfix) with ESMTPSA id EF64C34C6D
	for <grub-devel@gnu.org>; Fri, 26 Jun 2009 15:59:44 -0400 (EDT)
From: Pavel Roskin <proski@gnu.org>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <20090626174333.GA23300@thorin>
References: <20090623121325.GA3130@thorin> <20090624010032.GA19305@thorin>
	<20090624231005.GA30986@thorin> <1245959608.18261.64.camel@mj>
	<20090625203108.GB4344@thorin> <1245963071.3196.6.camel@mj>
	<20090626144107.GA21789@thorin> <1246034647.1036.39.camel@mj>
	<20090626170339.GA22854@thorin> <1246036617.6207.6.camel@mj>
	<20090626174333.GA23300@thorin>
Content-Type: text/plain
Date: Fri, 26 Jun 2009 15:52:58 -0400
Message-Id: <1246045978.17739.9.camel@mj>
Mime-Version: 1.0
X-Mailer: Evolution 2.26.2 (2.26.2-1.fc11) 
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [PATCH] fix for loading modules from read-only memory area
 (Re: clean patch for i386-qemu port (Re: [PATCH] i386-qemu port))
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
X-List-Received-Date: Fri, 26 Jun 2009 19:53:08 -0000

On Fri, 2009-06-26 at 19:43 +0200, Robert Millan wrote:

> Ok, I don't mind.  Unless you have any objections, I'll merge your two
> patches with mine and commit that.

Please let me try to do it in a nicer way.

-- 
Regards,
Pavel Roskin


