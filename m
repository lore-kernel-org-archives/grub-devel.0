Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KNS4X-00017Q-6U
	for mharc-grub-devel@gnu.org; Mon, 28 Jul 2008 08:43:29 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KNS4V-00016u-8m
	for grub-devel@gnu.org; Mon, 28 Jul 2008 08:43:27 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KNS4T-00016W-Jq
	for grub-devel@gnu.org; Mon, 28 Jul 2008 08:43:25 -0400
Received: from [199.232.76.173] (port=35797 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KNS4T-00016T-AS
	for grub-devel@gnu.org; Mon, 28 Jul 2008 08:43:25 -0400
Received: from aybabtu.com ([69.60.117.155]:45363)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1KNS4S-0001mz-VP
	for grub-devel@gnu.org; Mon, 28 Jul 2008 08:43:25 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.69) (envelope-from <rmh@aybabtu.com>) id 1KNRxu-0005vN-6i
	for grub-devel@gnu.org; Mon, 28 Jul 2008 14:36:38 +0200
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1KNS3Q-0003rS-PS
	for grub-devel@gnu.org; Mon, 28 Jul 2008 14:42:20 +0200
Date: Mon, 28 Jul 2008 14:42:20 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080728124220.GA14789@thorin>
References: <20080728093122.GD30681@nexus.edgeofthenet.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20080728093122.GD30681@nexus.edgeofthenet.org>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: Boot from LVM2 on RAID1 on 2xRAID5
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
X-List-Received-Date: Mon, 28 Jul 2008 12:43:27 -0000

On Mon, Jul 28, 2008 at 05:31:22AM -0400, Richard Michael wrote:
> Hello list,
> 
> Apologies if this is a "support" question that doesn't belong on the
> devel list.  (I've been looking into RAID/LVM improvements in grub2 and
> thought this list might be appropriate, however.)
> 
> I have a linux system with 8 disks.  I would like to divide them into
> groups of 4 and create 2 RAID5 arrays; then run a RAID1 array across the
> two RAID5 arrays; and finally LVM2 on top of the RAID1 array.
> 
> Can grub2 boot such a nested configuration?  If so, what special steps
> must I take to install the bootloader?  (I'll install the system with
> grub-legacy using Fedora or another distro, then migrate to grub2.)
> 
> For maximum simplicity and elegance, can I avoid a special /boot
> partition?  If not, I suppose I would create a RAID1 across a small
> partition on all 8 disks for /boot.

Using a /boot partition is recommended.  It should still work without it,
but it's less tested.

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What good is a phone call… if you are unable to speak?
(as seen on /.)


