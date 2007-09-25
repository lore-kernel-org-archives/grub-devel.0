Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1IaH8q-0007B5-Dj
	for mharc-grub-devel@gnu.org; Tue, 25 Sep 2007 16:36:24 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1IaH8o-00079t-R6
	for grub-devel@gnu.org; Tue, 25 Sep 2007 16:36:22 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1IaH8m-00078j-Vb
	for grub-devel@gnu.org; Tue, 25 Sep 2007 16:36:21 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1IaH8m-00078e-L6
	for grub-devel@gnu.org; Tue, 25 Sep 2007 16:36:20 -0400
Received: from smtp02.maxnet.net.nz ([202.89.32.10])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <daniel@centurion.net.nz>) id 1IaH8l-0006nY-PM
	for grub-devel@gnu.org; Tue, 25 Sep 2007 16:36:20 -0400
Received: from [192.168.0.50] (202-78-151-54.cable.telstraclear.net
	[202.78.151.54])
	by smtp02.maxnet.net.nz (Postfix) with ESMTP id 36E996EFF3F
	for <grub-devel@gnu.org>; Wed, 26 Sep 2007 08:36:10 +1200 (NZST)
From: "Centurion Computer Technology (2005) Ltd" <daniel@centurion.net.nz>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <1180306435.19258.22.camel@localhost.localdomain>
References: <1180306435.19258.22.camel@localhost.localdomain>
Content-Type: text/plain
Organization: Centurion Computer Technology (2005) Ltd
Date: Wed, 26 Sep 2007 08:36:09 +1200
Message-Id: <1190752569.14391.8.camel@localhost.localdomain>
Mime-Version: 1.0
X-Mailer: Evolution 2.10.3 
Content-Transfer-Encoding: 7bit
X-Detected-Kernel: Linux 2.4-2.6
Subject: Re: Grub2 won't install on partitionable raid 1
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
X-List-Received-Date: Tue, 25 Sep 2007 20:36:23 -0000

Hi Guys,

Grub-pc still won't detect a partitionable raided disk array.  Using
Debian lenny (amd64) with the grub-pc 1.95+2007828.

Is this easily fixable??

Thanks

On Mon, 2007-05-28 at 10:53 +1200, Centurion Computer Technology (2005)
Ltd wrote:
> Hi,
> 
> Using debian unstable grub2-1.95+20070520 (the current cvs version) on
> AMD64
> 
> If I run 'grub-install /dev/md_d0'
> I get 'grub-setup: error: Can't open /dev/md0: No such file or
> directory'
> 
> If I run 'grub-install /dev/md/d0'
> grub-setup: error: Unknown kind of RAID device `/dev/md/d0'
> 
> If I run grub-probe for /dev/md_d0 or /dev/md/d0 I get:
> cannot find a device for /dev/md[_/]d0
> 
> It looks to me like the detection code doesn't recognize the
> partitionable raid devices.
> 
-- 
Daniel Reurich

Centurion Computer Technology (2005) Limited.
Ph: 021 797 722



