Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NXNGx-0007xT-GY
	for mharc-grub-devel@gnu.org; Tue, 19 Jan 2010 18:14:07 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NXNGw-0007x6-33
	for grub-devel@gnu.org; Tue, 19 Jan 2010 18:14:06 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NXNGr-0007wd-J8
	for grub-devel@gnu.org; Tue, 19 Jan 2010 18:14:05 -0500
Received: from [199.232.76.173] (port=50167 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NXNGr-0007wW-ES
	for grub-devel@gnu.org; Tue, 19 Jan 2010 18:14:01 -0500
Received: from xvm-190-8.ghst.net ([217.70.190.8]:47796 helo=aybabtu.com)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh-ml@aybabtu.com>) id 1NXNGr-0001sr-1m
	for grub-devel@gnu.org; Tue, 19 Jan 2010 18:14:01 -0500
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh-ml@aybabtu.com>) id 1NXNGp-0000FK-74
	for grub-devel@gnu.org; Wed, 20 Jan 2010 00:13:59 +0100
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh-ml@aybabtu.com>) id 1NXNGi-0002YD-Ai
	for grub-devel@gnu.org; Wed, 20 Jan 2010 00:13:52 +0100
Date: Wed, 20 Jan 2010 00:13:52 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Message-ID: <20100119231352.GJ8599@thorin>
References: <d019d53c1001180745g7deb2d02n51b371b0f2b6d5d@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <d019d53c1001180745g7deb2d02n51b371b0f2b6d5d@mail.gmail.com>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: [PATCH] [RESEND] GRUB script lexer rewrite using flex
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 19 Jan 2010 23:14:06 -0000

On Mon, Jan 18, 2010 at 09:15:49PM +0530, BVK Chaitanya wrote:
> Hi,
> 
> 
> 
> Attached patch is the rewritten GRUB script lexer using flex lexical
> analyzer generator script, along with some unit tests.

This can go to experimental if Vladimir finds it suitable; however, note
that in principle it shouldn't go in trunk untill after next release (1.98).

-- 
Robert Millan

  "Be the change you want to see in the world" -- Gandhi


