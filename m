Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OyTO0-0004QJ-3f
	for mharc-grub-devel@gnu.org; Wed, 22 Sep 2010 13:45:40 -0400
Received: from [140.186.70.92] (port=38686 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OyTNx-0004OI-RM
	for grub-devel@gnu.org; Wed, 22 Sep 2010 13:45:38 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1OyTNt-0007DR-9e
	for grub-devel@gnu.org; Wed, 22 Sep 2010 13:45:37 -0400
Received: from caffeine.csclub.uwaterloo.ca ([129.97.134.17]:41902)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1OyTNt-0007DJ-67
	for grub-devel@gnu.org; Wed, 22 Sep 2010 13:45:33 -0400
Received: from caffeine.csclub.uwaterloo.ca (localhost [127.0.0.1])
	by caffeine.csclub.uwaterloo.ca (Postfix) with ESMTP id C0CA07FB6
	for <grub-devel@gnu.org>; Wed, 22 Sep 2010 13:45:32 -0400 (EDT)
Received: by caffeine.csclub.uwaterloo.ca (Postfix, from userid 20367)
	id B62957FC3; Wed, 22 Sep 2010 13:45:32 -0400 (EDT)
Date: Wed, 22 Sep 2010 13:45:32 -0400
To: The development of GNU GRUB <grub-devel@gnu.org>
Message-ID: <20100922174532.GY8579@caffeine.csclub.uwaterloo.ca>
References: <4C9A249E.2060100@miray.de>
	<20100922161446.GU8579@caffeine.csclub.uwaterloo.ca>
	<AANLkTinrEhKnOnFNvcF84YJxWfPOYmRETQ5n9LsjxO5a@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <AANLkTinrEhKnOnFNvcF84YJxWfPOYmRETQ5n9LsjxO5a@mail.gmail.com>
User-Agent: Mutt/1.5.18 (2008-05-17)
From: lsorense@csclub.uwaterloo.ca (Lennart Sorensen)
X-Virus-Scanned: ClamAV using ClamSMTP
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: [PATCH] Workaround for usb boot failure on some mainboards
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 22 Sep 2010 17:45:39 -0000

On Wed, Sep 22, 2010 at 06:52:46PM +0200, Thomas Frauendorfer wrote:
> Well, I think I didn't state the problem clearly enough:
> The bios doesn't write to the disk, it just changes the value on the
> fly when the bootloader is reading the bpb through a bios method.
> The workaroud also doesn't change the disk, it only reads the
> necessary information from a region the bios doesn't mess up on the
> fly...

Still a bug.  It can NOT assume things about what is being booted.
Don't assume FAT16 unless you checked explicitly that it is FAT16.

-- 
Len Sorensen

