Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1HHQMz-0005jA-7Q
	for mharc-grub-devel@gnu.org; Wed, 14 Feb 2007 15:04:49 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1HHQMy-0005j5-3d
	for grub-devel@gnu.org; Wed, 14 Feb 2007 15:04:48 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1HHQMv-0005it-Ay
	for grub-devel@gnu.org; Wed, 14 Feb 2007 15:04:46 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1HHQMv-0005iq-67
	for grub-devel@gnu.org; Wed, 14 Feb 2007 15:04:45 -0500
Received: from [212.85.152.101] (helo=kotoba.storever.com)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1HHQMu-0002dY-GL
	for grub-devel@gnu.org; Wed, 14 Feb 2007 15:04:44 -0500
Received: from kotoba.oasis.nexedi.com (kotoba.oasis.nexedi.com
	[212.85.152.101])
	by kotoba.storever.com (Postfix) with ESMTP id 2004F3CDCA0C3
	for <grub-devel@gnu.org>; Thu, 15 Feb 2007 00:29:28 +0100 (CET)
Received: from [??1] (localhost [127.0.0.1])
	by kotoba.storever.com (Postfix) with ESMTP id E5EE13CDCA0B8
	for <grub-devel@gnu.org>; Thu, 15 Feb 2007 00:29:27 +0100 (CET)
From: "Yoshinori K. Okuji" <okuji@enbug.org>
Organization: enbug.org
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Wed, 14 Feb 2007 21:04:39 +0100
User-Agent: KMail/1.8.2
References: <9f50a7a00702112342n1fcac32dxe159527f6f0fcc43@mail.gmail.com>
In-Reply-To: <9f50a7a00702112342n1fcac32dxe159527f6f0fcc43@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain;
  charset="iso-8859-6"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
Message-Id: <200702142104.40157.okuji@enbug.org>
X-Bogosity: No, tests=bogofilter, spamicity=0.494046, version=0.17.2
X-detected-kernel: Linux 2.6, seldom 2.4 (older, 4)
Subject: Re: [PATCH] Fix probing for root on i386-pc where grub files are on
	same file system as root filesystem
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
X-List-Received-Date: Wed, 14 Feb 2007 20:04:48 -0000

On Monday 12 February 2007 08:42, Jerone Young wrote:
> This patch fixes the situation with i386-pc where grub-probe &
> grube-setup are searching for the root fs for grub files  and they
> happen to be on the same file system as the root ("/") filesystem. If
> this is the case if when probing /dev , if the partition is a sd* it
> will not find it because it will find /dev/root first (this is a
> mistake).

I don't understand. In my system, /dev/root is a symlink, and find_root_device 
skips symlinks. Why does any problem happen?

Thanks,
Okuji


