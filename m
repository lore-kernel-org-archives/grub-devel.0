Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1klAId-0000YL-3s
	for mharc-grub-devel@gnu.org; Fri, 04 Dec 2020 07:34:59 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:56388)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1klAIb-0000Xz-AU
 for grub-devel@gnu.org; Fri, 04 Dec 2020 07:34:57 -0500
Received: from dibed.net-space.pl ([84.10.22.86]:39948)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1klAIS-0008Qz-Ui
 for grub-devel@gnu.org; Fri, 04 Dec 2020 07:34:56 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:45586 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2086545AbgLDMeq (ORCPT <rfc822;grub-devel@gnu.org>);
 Fri, 4 Dec 2020 13:34:46 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Fri, 4 Dec 2020 13:34:44 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Glenn Washburn <development@efficientek.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH v2] loopback: Do not automaticaly replace existing
 loopback dev, error instead
Message-ID: <20201204123444.2oclma3xxycg4tue@tomti.i.net-space.pl>
References: <20201127083624.3482953-1-development@efficientek.com>
 <20201204015711.4102520-1-development@efficientek.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20201204015711.4102520-1-development@efficientek.com>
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
X-List-Received-Date: Fri, 04 Dec 2020 12:34:57 -0000

On Thu, Dec 03, 2020 at 07:57:11PM -0600, Glenn Washburn wrote:
> If there is a loopback device with the same name as the one to be created,
> instead of closing the old one and replacing it with the new one, return an
> error instead. If the loopback device was created, its probably being used
> by something and just replacing it may cause grub to crash unexpectedly.
> This fixes obvious problems like `loopback d (d)/somefile'. Its not too
> onerous to force the user to delete the loopback first with the `-d' switch.
>
> Signed-off-by: Glenn Washburn <development@efficientek.com>

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel

PS May I ask you to create new thread for new version of the patches
   instead of attaching them to previous threads?

