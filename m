Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1q4ezy-0006TZ-FS
	for mharc-grub-devel@gnu.org; Thu, 01 Jun 2023 05:53:38 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1q4ezw-0006Rk-He
 for grub-devel@gnu.org; Thu, 01 Jun 2023 05:53:36 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1q4ezu-00066r-T2
 for grub-devel@gnu.org; Thu, 01 Jun 2023 05:53:36 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:38562 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S170183AbjFAJxX (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 1 Jun 2023 11:53:23 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 1 Jun 2023 11:53:19 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Ard Biesheuvel <ardb@kernel.org>
Cc: Glenn Washburn <development@efficientek.com>, grub-devel@gnu.org
Subject: Re: [PATCH v2 0/2] EFI chainloader improvement
Message-ID: <20230601095319.dxpuk2jxk2fiofvr@tomti.i.net-space.pl>
References: <cover.1685592596.git.development@efficientek.com>
 <CAMj1kXEw5+L3MYiR9dt1rqBdRSgWNe4pePRgSYT1zfU36Zn7RQ@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAMj1kXEw5+L3MYiR9dt1rqBdRSgWNe4pePRgSYT1zfU36Zn7RQ@mail.gmail.com>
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
X-List-Received-Date: Thu, 01 Jun 2023 09:53:36 -0000

On Thu, Jun 01, 2023 at 09:33:25AM +0200, Ard Biesheuvel wrote:
> On Thu, 1 Jun 2023 at 06:17, Glenn Washburn <development@efficientek.com> wrote:
> >
> > Changes since v1:
> >  * Rebase onto latest master
> >  * Change logic: The device path argument to image load changed back to the way
> >    it was originally where the argument is set to the device path that $root
> >    resolves to. If $root does not resolve or is not a device, the argument
> >    will be NULL as allowed for in the spec. By setting $root to the device of
> >    the chainloaded file, v1 behavior can be had. So this is more versatile
> >    behavior.
> >  * Minor rewording of metadata.
> >
> > This series improves the EFI chainloader. I've noticed for a while now that
> > chainloading would fail when root=memdisk. It didn't really make sense because
> > I was specifying the image to chainload as device+path, so why would it care
> > about what my root was. But I noticed that if I changed the root to the device
> > the image file was located on, then chainloading worked. The second patch
> > fixes this by removing some previous assumptions that I don't believe are
> > valid (eg. that LoadImage needs a valid device path).
> >
>
> I don't think it ultimately matters that much what the device path is
> when you provide the image via buffer+size, but I will note that the
> generic EFI linux loader handles this case by constructing a 'memory
> mapped' device path (in grub_arch_efi_linux_boot_image()), which just
> describes a range of memory.
>
> However, given that the device path in question is not installed on a
> handle, I'm not even sure whether creating that memory mapped device
> path serves any purpose tbh.
>
> So this approach seems perfectly reasonable to me.
>
> Reviewed-by: Ard Biesheuvel <ardb@kernel.org>

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Thank you for fixing this issue!

Daniel

