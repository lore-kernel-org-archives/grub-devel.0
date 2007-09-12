Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1IVXJX-0008Rh-Jd
	for mharc-grub-devel@gnu.org; Wed, 12 Sep 2007 14:51:51 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1IVXJV-0008OL-2B
	for grub-devel@gnu.org; Wed, 12 Sep 2007 14:51:49 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1IVXJT-0008N5-IP
	for grub-devel@gnu.org; Wed, 12 Sep 2007 14:51:48 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1IVXJT-0008Mx-FI
	for grub-devel@gnu.org; Wed, 12 Sep 2007 14:51:47 -0400
Received: from mta3.srv.hcvlny.cv.net ([167.206.4.198])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <vze26m98@optonline.net>) id 1IVXJT-0004ZM-4l
	for grub-devel@gnu.org; Wed, 12 Sep 2007 14:51:47 -0400
Received: from [192.168.1.101] (ool-45740b1c.dyn.optonline.net [69.116.11.28])
	by mta3.srv.hcvlny.cv.net
	(Sun Java System Messaging Server 6.2-8.04 (built Feb 28 2007))
	with ESMTP id <0JO9000I8R29CGE0@mta3.srv.hcvlny.cv.net> for
	grub-devel@gnu.org; Wed, 12 Sep 2007 14:51:46 -0400 (EDT)
Date: Wed, 12 Sep 2007 14:51:45 -0400
From: Charles Turner <vze26m98@optonline.net>
In-reply-to: <20070912183908.GA21153@thorin>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-id: <20070912145145826371.043520a1@optonline.net>
MIME-version: 1.0
X-Mailer: GyazMail version 1.5.5
Content-type: text/plain; charset=us-ascii
Content-transfer-encoding: 7BIT
References: <20070912183908.GA21153@thorin>
X-Detected-Kernel: Solaris 10 (beta)
Subject: Re: GRUB 2 used in Debian win32-loader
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
X-List-Received-Date: Wed, 12 Sep 2007 18:51:49 -0000

On Wed, 12 Sep 2007 20:39:08 +0200, Robert Millan wrote:
> Ah, and it's also making its way to official Debian CDs.  Expect it to be
> there for lenny.

The specifics are lost in my personal troubles with EFI, but as I 
remember, the current AMD64 or i386 Debian netinst dailies use Grub2 if 
a GPT partition is found, elsewise legacy Grub if an MBR is found...

Best, Charles



