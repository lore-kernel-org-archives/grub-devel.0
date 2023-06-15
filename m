Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1q9kvq-0002G4-0k
	for mharc-grub-devel@gnu.org; Thu, 15 Jun 2023 07:14:26 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1q9kvp-0002Fs-0E
 for grub-devel@gnu.org; Thu, 15 Jun 2023 07:14:25 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1q9kvn-0002Ww-H7
 for grub-devel@gnu.org; Thu, 15 Jun 2023 07:14:24 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:32980 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2181823AbjFOLOK (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 15 Jun 2023 13:14:10 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 15 Jun 2023 13:14:08 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Julian Andres Klode <julian.klode@canonical.com>,
 Daniel Axtens <dja@axtens.net>
Subject: Re: [PATCH] Generalize MD_MAX_DISKS to GRUB_MDRAID_MAX_DISKS
Message-ID: <20230615111408.267uffi3gcctb6u6@tomti.i.net-space.pl>
References: <20230613125448.2099443-1-julian.klode@canonical.com>
 <202306131233.AFBB8FF7C@keescook>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <202306131233.AFBB8FF7C@keescook>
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
X-List-Received-Date: Thu, 15 Jun 2023 11:14:25 -0000

On Tue, Jun 13, 2023 at 12:33:36PM -0700, Kees Cook wrote:
> On Tue, Jun 13, 2023 at 02:54:48PM +0200, Julian Andres Klode wrote:
> > Move the constant from getroot.c to disk.h and then reuse
> > it place of the hardcoded 1024 limit in diskfilter.
> >
> > Fixes: 2a5e3c1f2 (disk/diskfilter: Don't make a RAID array with more than 1024 disks)
> > Cc: Daniel Axtens <dja@axtens.net>
> > Cc: Kees Cook <keescook@chromium.org>
>
> Yup, looks good to me. Thanks!
>
> Reviewed-by: Kees Cook <keescook@chromium.org>

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Thank you for fixing this issue.

Daniel

