Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1pQ7UC-0005ev-9Z
	for mharc-grub-devel@gnu.org; Thu, 09 Feb 2023 09:01:16 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1pQ7UA-0005e9-4b
 for grub-devel@gnu.org; Thu, 09 Feb 2023 09:01:14 -0500
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1pQ7U7-00074I-Io
 for grub-devel@gnu.org; Thu, 09 Feb 2023 09:01:13 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:34950 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2167453AbjBIOBI (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 9 Feb 2023 15:01:08 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 9 Feb 2023 15:01:06 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Mukesh Kumar Chaurasiya <mchauras@linux.vnet.ibm.com>
Cc: grub-devel@gnu.org, avnish.chouhan@ibm.com,
	mamatha4@linux.vnet.ibm.com
Subject: Re: [PATCH V2] grub-core: modify sector by sysfs as disk sector
Message-ID: <20230209140106.24d3kocjffjuh3ew@tomti.i.net-space.pl>
References: <0230203044043.343097-1-mchauras@linux.vnet.ibm.com>
 <20230209073914.2388627-1-mchauras@linux.vnet.ibm.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20230209073914.2388627-1-mchauras@linux.vnet.ibm.com>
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
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 09 Feb 2023 14:01:14 -0000

On Thu, Feb 09, 2023 at 01:09:16PM +0530, Mukesh Kumar Chaurasiya wrote:
> The disk sector size provided by sysfs file system considers the
> sector size of 512 irrespective of disk sector size, Thus
> causing the read by grub to an incorrect offset from what was
> originally intended.
>
> Considering the 512 sector size of sysfs data the actual sector
> needs to be modified corresponding to disk sector size.
>
> Signed-off-by: Mukesh Kumar Chaurasiya <mchauras@linux.vnet.ibm.com>

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel

