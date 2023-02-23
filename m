Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1pVBgu-0005Rp-Ud
	for mharc-grub-devel@gnu.org; Thu, 23 Feb 2023 08:31:20 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1pVBgs-0005Q4-5M
 for grub-devel@gnu.org; Thu, 23 Feb 2023 08:31:18 -0500
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1pVBgp-0004Wh-Dt
 for grub-devel@gnu.org; Thu, 23 Feb 2023 08:31:16 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:48968 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2126242AbjBWNbJ (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 23 Feb 2023 14:31:09 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 23 Feb 2023 14:31:07 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>,
 grub-devel@gnu.org, debian-hurd@lists.debian.org
Subject: Re: [PATCH v2] osdep/hurd/getroot: Remove unused variables in
 grub_util_find_hurd_root_device()
Message-ID: <20230223133107.ppdsudq7kawzm7g5@tomti.i.net-space.pl>
References: <20230222084301.13780-1-glaubitz@physik.fu-berlin.de>
 <20230222085844.ahr3lncwzpok2xla@begin>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20230222085844.ahr3lncwzpok2xla@begin>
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
X-List-Received-Date: Thu, 23 Feb 2023 13:31:18 -0000

On Wed, Feb 22, 2023 at 09:58:44AM +0100, Samuel Thibault wrote:
> John Paul Adrian Glaubitz, le mer. 22 févr. 2023 09:43:02 +0100, a ecrit:
> > Found during a test build on Debian/hurd-i386 with --disable-werror enabled:
> >
> > In file included from grub-core/osdep/getroot.c:12:
> > grub-core/osdep/hurd/getroot.c: In function ‘grub_util_find_hurd_root_device’:
> > grub-core/osdep/hurd/getroot.c:126:13: error: unused variable ‘next’ [-Werror=unused-variable]
> >   126 |       char *next;
> >       |             ^~~~
> > grub-core/osdep/hurd/getroot.c:125:14: error: unused variable ‘size’ [-Werror=unused-variable]
> >   125 |       size_t size;
> >       |              ^~~~
> >
> > Fixes: e981b0a24 (osdep/hurd/getroot: Use "part:" qualifier)
> >
> > Signed-off-by: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>
>
> Reviewed-by: Samuel Thibault <samuel.thibault@ens-lyon.org>

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel

