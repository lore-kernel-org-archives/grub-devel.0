Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1oDnUj-0007gP-6m
	for mharc-grub-devel@gnu.org; Tue, 19 Jul 2022 09:42:37 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:45806)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1oDnUi-0007eF-3X
 for grub-devel@gnu.org; Tue, 19 Jul 2022 09:42:36 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:37037)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1oDnUg-0000Ww-EY
 for grub-devel@gnu.org; Tue, 19 Jul 2022 09:42:35 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:60548 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2097517AbiGSNmb (ORCPT <rfc822;grub-devel@gnu.org>);
 Tue, 19 Jul 2022 15:42:31 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Tue, 19 Jul 2022 15:42:28 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Robbie Harwood <rharwood@redhat.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH v1 0/3] FAT: fix mtime 0 breaking updates
Message-ID: <20220719134228.pdspc6bxbl2mcjvv@tomti.i.net-space.pl>
References: <20220715201302.16108-1-rharwood@redhat.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20220715201302.16108-1-rharwood@redhat.com>
User-Agent: NeoMutt/20170113 (1.7.2)
Received-SPF: pass client-ip=84.10.22.86; envelope-from=dkiper@net-space.pl;
 helo=dibed.net-space.pl
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001, T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Tue, 19 Jul 2022 13:42:36 -0000

On Fri, Jul 15, 2022 at 04:12:59PM -0400, Robbie Harwood wrote:
> The first two commits are to make debugging grub-probe failures easier, while
> the third is the actual fix.
>
> A Fedora user reported a problem with grub2-mkconfig failing on their system.
> This was caused by a grub2-probe failure probing the ESP.  It transpired that
> some files on the ESP had mtime of 0, which was a fatal error for fs/fat.
> While this is not the first time we have encountered 0 mtimes on the ESP, it's
> not clear what causes it at this time.

For all patches Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>...

Daniel

