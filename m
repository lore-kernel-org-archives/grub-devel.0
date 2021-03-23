Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lOku7-0007UM-Kd
	for mharc-grub-devel@gnu.org; Tue, 23 Mar 2021 13:33:20 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:40624)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1lOku3-0007OJ-Dr
 for grub-devel@gnu.org; Tue, 23 Mar 2021 13:33:16 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:38667)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1lOku1-0007eL-BG
 for grub-devel@gnu.org; Tue, 23 Mar 2021 13:33:15 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:44012 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S1116721AbhCWRc7 (ORCPT <rfc822;grub-devel@gnu.org>);
 Tue, 23 Mar 2021 18:32:59 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Tue, 23 Mar 2021 18:32:56 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Colin Watson <cjwatson@debian.org>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH] buffer: Sync up out-of-range error message
Message-ID: <20210323173256.ejtrpvdaocfarywd@tomti.i.net-space.pl>
References: <20210319235438.GA14754@riva.ucam.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20210319235438.GA14754@riva.ucam.org>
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
X-List-Received-Date: Tue, 23 Mar 2021 17:33:17 -0000

On Fri, Mar 19, 2021 at 11:54:38PM +0000, Colin Watson wrote:
> The messages associated with other similar GRUB_ERR_OUT_OF_RANGE errors
> were lacking the trailing full stop.  Syncing up the strings saves a
> small amount of precious core image space on i386-pc.
>
>   DOWN: obj/i386-pc/grub-core/kernel.img (31740 > 31708) - change: -32
>   DOWN: i386-pc core image (biosdisk ext2 part_msdos) (27453 > 27452) - change: -1
>   DOWN: i386-pc core image (biosdisk ext2 part_msdos diskfilter mdraid09) (32367 > 32359) - change: -8
>
> Signed-off-by: Colin Watson <cjwatson@debian.org>

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel

