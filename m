Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mAZiS-0002oX-16
	for mharc-grub-devel@gnu.org; Mon, 02 Aug 2021 11:18:56 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:36204)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1mAZiQ-0002nL-4y
 for grub-devel@gnu.org; Mon, 02 Aug 2021 11:18:54 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:38579)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1mAZiO-0007X4-H2
 for grub-devel@gnu.org; Mon, 02 Aug 2021 11:18:53 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:49220 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2110861AbhHBPSo (ORCPT <rfc822;grub-devel@gnu.org>);
 Mon, 2 Aug 2021 17:18:44 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Mon, 2 Aug 2021 17:18:42 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Heinrich Schuchardt <heinrich.schuchardt@canonical.com>
Cc: Daniel Kiper <daniel.kiper@oracle.com>, Leif Lindholm <leif@nuviainc.com>,
 Grant Likely <grant.likely@arm.com>, grub-devel@gnu.org,
 Heinrich Schuchardt <xypron.glpk@gmx.de>
Subject: Re: [PATCH 0/2] efi: device tree fix-up
Message-ID: <20210802151842.2ycunjvbuulvwb34@tomti.i.net-space.pl>
References: <20210204131558.1048-1-xypron.glpk@gmx.de>
 <175518e1-9d7a-0f69-41c7-042ba55bf87d@canonical.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <175518e1-9d7a-0f69-41c7-042ba55bf87d@canonical.com>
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
X-List-Received-Date: Mon, 02 Aug 2021 15:18:54 -0000

Hi Heinrich,

On Mon, Aug 02, 2021 at 03:00:55PM +0200, Heinrich Schuchardt wrote:
> Hello Daniel,
>
> I sent this series when you were in the middle of getting GRUB-2.06 out.
> Unfortunately I did not see any feedback yet. Could you, please, share your
> thoughts.

Sure, I will try to do that next week.

Daniel

