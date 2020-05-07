Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jWfI0-0006Mz-AT
	for mharc-grub-devel@gnu.org; Thu, 07 May 2020 08:06:08 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:38840)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1jWfHy-0006Jw-TZ
 for grub-devel@gnu.org; Thu, 07 May 2020 08:06:06 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:58356)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1jWfHx-0006Pz-LV
 for grub-devel@gnu.org; Thu, 07 May 2020 08:06:06 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:43752 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S1948377AbgEGMF7 (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 7 May 2020 14:05:59 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 7 May 2020 14:05:57 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Hans Ulrich Niedermann <hun@n-dimensional.de>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH 4/5 v2] gitignore: Add leading slashes where appropriate
Message-ID: <20200507120557.pt6tubzjhejadvfn@tomti.i.net-space.pl>
References: <20200430195454.96888-1-hun@n-dimensional.de>
 <20200430195454.96888-5-hun@n-dimensional.de>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20200430195454.96888-5-hun@n-dimensional.de>
User-Agent: NeoMutt/20170113 (1.7.2)
Received-SPF: pass client-ip=84.10.22.86; envelope-from=dkiper@net-space.pl;
 helo=dibed.net-space.pl
X-detected-operating-system: by eggs.gnu.org: First seen = 2020/05/07 08:06:00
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
X-List-Received-Date: Thu, 07 May 2020 12:06:07 -0000

On Thu, Apr 30, 2020 at 09:54:52PM +0200, Hans Ulrich Niedermann wrote:
> Going through the list of gitignore patterns without a leading slash,
> this adds a leading slash where it appears to have been forgotten.
>
> Also, for patterns matching directories, add a trailing slash.

I would split this patch into two. Other patches looks good. So, if you
split this patch you can add to all patches
  Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

> Some gitignore patterns like ".deps/" or "Makefile" clearly should
> match everywhere, so those definitively need no leading slash.
>
> For some patterns like "contrib" or "ascii.bitmaps", it is unclear
> where in the source tree they should match. Those patterns are
> kept as they are, matching the patterns in the whole tree of
> subdirectories.
>
> Signed-off-by: Hans Ulrich Niedermann <hun@n-dimensional.de>

Daniel

