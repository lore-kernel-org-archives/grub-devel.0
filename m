Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mfL90-0007LT-BS
	for mharc-grub-devel@gnu.org; Tue, 26 Oct 2021 08:01:30 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:43906)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1mfL8q-0007Hv-1G
 for grub-devel@gnu.org; Tue, 26 Oct 2021 08:01:21 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:52195)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1mfL8m-0001Fy-F0
 for grub-devel@gnu.org; Tue, 26 Oct 2021 08:01:18 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:40982 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2094985AbhJZMBK (ORCPT <rfc822;grub-devel@gnu.org>);
 Tue, 26 Oct 2021 14:01:10 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Tue, 26 Oct 2021 14:01:00 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Michael Chang <mchang@suse.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH] Filter out POSIX locale for translation
Message-ID: <20211026120100.y7rpyr577c2ft6rt@tomti.i.net-space.pl>
References: <20211026071100.29357-1-mchang@suse.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20211026071100.29357-1-mchang@suse.com>
User-Agent: NeoMutt/20170113 (1.7.2)
Received-SPF: pass client-ip=84.10.22.86; envelope-from=dkiper@net-space.pl;
 helo=dibed.net-space.pl
X-Spam_score_int: 0
X-Spam_score: 0.0
X-Spam_bar: /
X-Spam_report: (0.0 / 5.0 requ) SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Tue, 26 Oct 2021 12:01:22 -0000

On Tue, Oct 26, 2021 at 03:11:00PM +0800, Michael Chang via Grub-devel wrote:
> The POSIX locale is default or native operating system's locale
> identical to the C locale, so no translation to human speaking languages
> provided.
>
> For this reason we should filter out LANG=POSIX as well as LANG=C upon
> generating grub.cfg to avoid looking up for it's gettext's message
> catalogs that will consequently result in the unpleasant message.
>
> error: file `/boot/grub/locale/POSIX.gmo' not found
>
> Signed-off-by: Michael Chang <mchang@suse.com>

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel

