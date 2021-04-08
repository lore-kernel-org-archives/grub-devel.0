Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lUXuy-0004Ko-FX
	for mharc-grub-devel@gnu.org; Thu, 08 Apr 2021 12:54:08 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:53658)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1lUXux-0004Kg-5Q
 for grub-devel@gnu.org; Thu, 08 Apr 2021 12:54:07 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:36040)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1lUXuu-0005sd-WB
 for grub-devel@gnu.org; Thu, 08 Apr 2021 12:54:06 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:58856 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2099571AbhDHQxv (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 8 Apr 2021 18:53:51 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 8 Apr 2021 18:53:49 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Glenn Washburn <development@efficientek.com>
Cc: grub-devel@gnu.org, Daniel Kiper <daniel.kiper@oracle.com>
Subject: Re: [PATCH 0/2] Misc doc changes
Message-ID: <20210408165349.otipx6gohm64bsud@tomti.i.net-space.pl>
References: <cover.1617235760.git.development@efficientek.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <cover.1617235760.git.development@efficientek.com>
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
X-List-Received-Date: Thu, 08 Apr 2021 16:54:07 -0000

On Wed, Mar 31, 2021 at 07:11:51PM -0500, Glenn Washburn wrote:
> The first patch adds a long overdue note to the cryptomount command that UUIDs
> should be specified without dash, differently than how fs uuids are specified.
>
> The second patch makes the indentation of command description text for cutmem
> and badmem conform with the indentation of the rest of the commands.
>
> Glenn
>
> Glenn Washburn (2):
>   docs: Add note to cryptomount that UUIDs should be specified without
>     dashes
>   docs: Conform badmem and cutmem description indentations with other
>     commands

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel

