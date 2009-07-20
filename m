Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MSz9X-0000H0-Aa
	for mharc-grub-devel@gnu.org; Mon, 20 Jul 2009 16:08:03 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MSz9V-0000Ek-Rp
	for grub-devel@gnu.org; Mon, 20 Jul 2009 16:08:01 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MSz9R-0000DO-AF
	for grub-devel@gnu.org; Mon, 20 Jul 2009 16:08:01 -0400
Received: from [199.232.76.173] (port=45479 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MSz9R-0000DL-7d
	for grub-devel@gnu.org; Mon, 20 Jul 2009 16:07:57 -0400
Received: from c60.cesmail.net ([216.154.195.49]:52590)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_ARCFOUR_SHA1:16)
	(Exim 4.60) (envelope-from <proski@gnu.org>) id 1MSz9Q-0000RX-Ld
	for grub-devel@gnu.org; Mon, 20 Jul 2009 16:07:56 -0400
Received: from unknown (HELO smtprelay2.cesmail.net) ([192.168.1.112])
	by c60.cesmail.net with ESMTP; 20 Jul 2009 16:07:55 -0400
Received: from [192.168.0.22] (static-72-92-88-10.phlapa.fios.verizon.net
	[72.92.88.10])
	by smtprelay2.cesmail.net (Postfix) with ESMTPSA id 4714B34C6A
	for <grub-devel@gnu.org>; Mon, 20 Jul 2009 16:18:11 -0400 (EDT)
From: Pavel Roskin <proski@gnu.org>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <86302AA1-0FE1-4B97-8AAE-600E78ED412B@zetam.org>
References: <86302AA1-0FE1-4B97-8AAE-600E78ED412B@zetam.org>
Content-Type: text/plain
Date: Mon, 20 Jul 2009 16:07:52 -0400
Message-Id: <1248120472.2907.34.camel@mj>
Mime-Version: 1.0
X-Mailer: Evolution 2.26.3 (2.26.3-1.fc11) 
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [PATCH] Support for OSX (replace the old one)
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
X-List-Received-Date: Mon, 20 Jul 2009 20:08:02 -0000

On Sun, 2009-07-19 at 12:46 +0200, Yves Blusseau wrote:
> Hi,
> 
> here's a patch so grub-setup can be compiled and work on MacOSX.
> 
> The only problem remaining is trampoline (nested functions), because  
> OSX don't want
> to execute code in the heap.
> 
> This patch is a rewriting of the last patch with good identation and  
> no misleading variables.

Committed with minor changes.

I was wrong to suggest using a different variable, as it would require
more preprocessor directives to avoid warnings.  "nr" is a generic
enough name to have different meanings on different OSes.

I had to rewrite the ChangeLog entry.  Please read what GNU Coding
Standards say about the ChangeLog format:

http://www.gnu.org/prep/standards/html_node/Change-Logs.html

-- 
Regards,
Pavel Roskin


