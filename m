Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mpaMu-0001W4-4i
	for mharc-grub-devel@gnu.org; Tue, 23 Nov 2021 13:18:12 -0500
Received: from eggs.gnu.org ([209.51.188.92]:33398)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1mpaMt-0001Vg-8D
 for grub-devel@gnu.org; Tue, 23 Nov 2021 13:18:11 -0500
Received: from dibed.net-space.pl ([84.10.22.86]:41774)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1mpaMr-000227-4r
 for grub-devel@gnu.org; Tue, 23 Nov 2021 13:18:11 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:41922 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2121981AbhKWSSD (ORCPT <rfc822;grub-devel@gnu.org>);
 Tue, 23 Nov 2021 19:18:03 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Tue, 23 Nov 2021 19:18:01 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Glenn Washburn <development@efficientek.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH 0/4] Documentation improvements and fixes
Message-ID: <20211123181801.2bqo4xhp6qwy4ng5@tomti.i.net-space.pl>
References: <cover.1636139441.git.development@efficientek.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <cover.1636139441.git.development@efficientek.com>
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
X-List-Received-Date: Tue, 23 Nov 2021 18:18:11 -0000

On Fri, Nov 05, 2021 at 02:12:54PM -0500, Glenn Washburn wrote:
> These patches are pretty self explanatory. The first patch was requested by
> Daniel and Daniel suggested the link to the INSTALL file from the git web
> repo.
>
> Glenn
>
> Glenn Washburn (4):
>   docs: Add sentence on where Debian packages can be searched for online
>   docs: Update development docs to include information on running test
>     suite
>   docs: Fix broken links in development docs
>   docs: Add documentation on packages for building documentation

One nit, we should use "https://" instead of "http://" today.
I will fix it before push. Otherwise for all patches
Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel

