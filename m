Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jYqy3-0004Fj-KN
	for mharc-grub-devel@gnu.org; Wed, 13 May 2020 08:58:35 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:41546)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1jYqy2-0004Fc-WE
 for grub-devel@gnu.org; Wed, 13 May 2020 08:58:35 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:38885)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1jYqy1-0003Ut-W5
 for grub-devel@gnu.org; Wed, 13 May 2020 08:58:34 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:54624 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S82923AbgEMM6c (ORCPT <rfc822;grub-devel@gnu.org>);
 Wed, 13 May 2020 14:58:32 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Wed, 13 May 2020 14:58:30 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Hans Ulrich Niedermann <hun@n-dimensional.de>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH v4 3/3] docs: Remove docs for non-existing uppermem command
Message-ID: <20200513125830.koy3z5zsh555s7fc@tomti.i.net-space.pl>
References: <20200510231232.269459-1-hun@n-dimensional.de>
 <20200510231232.269459-4-hun@n-dimensional.de>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20200510231232.269459-4-hun@n-dimensional.de>
User-Agent: NeoMutt/20170113 (1.7.2)
Received-SPF: pass client-ip=84.10.22.86; envelope-from=dkiper@net-space.pl;
 helo=dibed.net-space.pl
X-detected-operating-system: by eggs.gnu.org: First seen = 2020/05/13 08:38:22
X-ACL-Warn: Detected OS   = Linux 2.2.x-3.x [generic] [fuzzy]
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, SPF_PASS=-0.001,
 URIBL_BLOCKED=0.001 autolearn=_AUTOLEARN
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
X-List-Received-Date: Wed, 13 May 2020 12:58:35 -0000

On Mon, May 11, 2020 at 01:12:31AM +0200, Hans Ulrich Niedermann wrote:
> Remove all documentation of and mentions of the uppermem
> command from the docs/grub.texi file.
>
> The uppermem command is not implemented in the GRUB source
> at all and appears to never have been implemented despite
> former plans to add an uppermem command.
>
> To reduce user confusion, this even removes the paragraph
> describing how GRUB's uppermem command was supposed to
> complement the Linux kernel's mem= parameter.
>
> Signed-off-by: Hans Ulrich Niedermann <hun@n-dimensional.de>

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel

