Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JyXtq-0004xl-ME
	for mharc-grub-devel@gnu.org; Tue, 20 May 2008 15:53:30 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JyXtp-0004vD-BC
	for grub-devel@gnu.org; Tue, 20 May 2008 15:53:29 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JyXtn-0004sS-Oh
	for grub-devel@gnu.org; Tue, 20 May 2008 15:53:28 -0400
Received: from [199.232.76.173] (port=38626 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JyXtn-0004sE-J6
	for grub-devel@gnu.org; Tue, 20 May 2008 15:53:27 -0400
Received: from c60.cesmail.net ([216.154.195.49]:24285)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_ARCFOUR_SHA1:16)
	(Exim 4.60) (envelope-from <proski@gnu.org>) id 1JyXtm-0002xh-Tl
	for grub-devel@gnu.org; Tue, 20 May 2008 15:53:27 -0400
Received: from unknown (HELO relay.cesmail.net) ([192.168.1.81])
	by c60.cesmail.net with ESMTP; 20 May 2008 15:53:24 -0400
Received: from [192.168.1.21] (static-72-92-88-10.phlapa.fios.verizon.net
	[72.92.88.10])
	by relay.cesmail.net (Postfix) with ESMTP id 4BF47619058
	for <grub-devel@gnu.org>; Tue, 20 May 2008 15:53:24 -0400 (EDT)
From: Pavel Roskin <proski@gnu.org>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <b6a2187b0805200937v51a4b53ake64463fde48cd8cc@mail.gmail.com>
References: <200805080454.54578.isaacmarcos100010@gmail.com>
	<200805081153.24513.isaacmarcos100010@gmail.com>
	<1210284927.9311.9.camel@dv>
	<200805120946.44036.isaacmarcos100010@gmail.com>
	<b6a2187b0805200937v51a4b53ake64463fde48cd8cc@mail.gmail.com>
Content-Type: text/plain
Date: Tue, 20 May 2008 15:53:23 -0400
Message-Id: <1211313203.31009.8.camel@dv>
Mime-Version: 1.0
X-Mailer: Evolution 2.22.1 (2.22.1-2.fc9) 
Content-Transfer-Encoding: 7bit
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: grub-probe gets a segfault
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
X-List-Received-Date: Tue, 20 May 2008 19:53:29 -0000

On Wed, 2008-05-21 at 00:37 +0800, Jeff Chua wrote:

> I'm seeing a similar segmentation fault today on a new Dell R200
> (quad-core). The same version (everything the same) works on my
> dual-core X60s.
> 
> Command is 'grub-probe -d /dev/sda14'
> 
> Using an older CVS version from February works fine. I'll need to
> verify further as the older grub version is run on 2.6.25-rc and now
> I'm in 2.6.26-rc3. Don't know whether that makes a difference. And
> partition is reiserfs.

The original report was about a segfault due to a RAID partition
mistaken for an LVM partition.  I don't see any information in your
report suggesting that your case is similar.

-- 
Regards,
Pavel Roskin


