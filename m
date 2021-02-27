Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lFymb-00039y-MH
	for mharc-grub-devel@gnu.org; Sat, 27 Feb 2021 07:33:17 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:36624)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1lFyma-00039d-Af
 for grub-devel@gnu.org; Sat, 27 Feb 2021 07:33:16 -0500
Received: from dibed.net-space.pl ([84.10.22.86]:44143)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1lFymY-0004Tw-AX
 for grub-devel@gnu.org; Sat, 27 Feb 2021 07:33:15 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:60248 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S1983712AbhB0MdJ (ORCPT <rfc822;grub-devel@gnu.org>);
 Sat, 27 Feb 2021 13:33:09 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Sat, 27 Feb 2021 13:33:07 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Yi Zhao <yi.zhao@windriver.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH V2] fs/ext2: fix the file not found error when symlink
 filesize is 60
Message-ID: <20210227123307.rns7xa5v7b5h2cxa@tomti.i.net-space.pl>
References: <20210108003947.78950-1-yi.zhao@windriver.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20210108003947.78950-1-yi.zhao@windriver.com>
User-Agent: NeoMutt/20170113 (1.7.2)
Received-SPF: pass client-ip=84.10.22.86; envelope-from=dkiper@net-space.pl;
 helo=dibed.net-space.pl
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.23
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sat, 27 Feb 2021 12:33:16 -0000

On Fri, Jan 08, 2021 at 08:39:47AM +0800, Yi Zhao wrote:
> We encountered a file not found error when the symlink filesize is 60:
> $ ls -l initrd
> lrwxrwxrwx 1 root root 60 Jan  6 16:37 initrd -> secure-core-image-initramfs-5.10.2-yoctodev-standard.cpio.gz
>
> When booting, we got the following error in grub:
> error: file `/initrd' not found
>
> The root cause is although the size of diro->inode.symlink is 60, it
> includes the trailing '\0'. So if the symlink filesize is exactly 60, it
> is also stored in a separate block rather than in the inode.
>
> Signed-off-by: Yi Zhao <yi.zhao@windriver.com>

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel

