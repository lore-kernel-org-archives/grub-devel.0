Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1kJO5T-0007gt-4a
	for mharc-grub-devel@gnu.org; Fri, 18 Sep 2020 17:38:35 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:59004)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1kJO5R-0007bE-7y
 for grub-devel@gnu.org; Fri, 18 Sep 2020 17:38:33 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:33713)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1kJO5P-0003pG-Gz
 for grub-devel@gnu.org; Fri, 18 Sep 2020 17:38:32 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:52158 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S1895490AbgIRVi2 (ORCPT <rfc822;grub-devel@gnu.org>);
 Fri, 18 Sep 2020 23:38:28 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Fri, 18 Sep 2020 23:38:24 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Tianjia Zhang <tianjia.zhang@linux.alibaba.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH] shim_lock: Enable module for all EFI platforms
Message-ID: <20200918213824.o6pqpiitrcwvz5pt@tomti.i.net-space.pl>
References: <20200729071109.48906-1-tianjia.zhang@linux.alibaba.com>
 <20200917145857.u5zo5h74qyraimvn@tomti.i.net-space.pl>
 <feaa72ad-f2cd-61df-ee46-1dd3fc3c6a8f@linux.alibaba.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <feaa72ad-f2cd-61df-ee46-1dd3fc3c6a8f@linux.alibaba.com>
User-Agent: NeoMutt/20170113 (1.7.2)
Received-SPF: pass client-ip=84.10.22.86; envelope-from=dkiper@net-space.pl;
 helo=dibed.net-space.pl
X-detected-operating-system: by eggs.gnu.org: First seen = 2020/09/18 17:38:28
X-ACL-Warn: Detected OS   = Linux 2.2.x-3.x [generic] [fuzzy]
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
X-List-Received-Date: Fri, 18 Sep 2020 21:38:33 -0000

On Fri, Sep 18, 2020 at 01:08:15PM +0800, Tianjia Zhang wrote:
> Hi,
>
> On 9/17/20 10:58 PM, Daniel Kiper wrote:
> > On Wed, Jul 29, 2020 at 03:11:09PM +0800, Tianjia Zhang wrote:
> > > Like tpm, the module is only enabled for x86_64, but there's nothing
> > > specific to x86_64 in the implementation and can be enabled for all
> > > EFI platforms.
> > >
> > > Signed-off-by: Tianjia Zhang <tianjia.zhang@linux.alibaba.com>
> > > ---
> > >   grub-core/Makefile.core.def | 2 +-
> > >   1 file changed, 1 insertion(+), 1 deletion(-)
> > >
> > > diff --git a/grub-core/Makefile.core.def b/grub-core/Makefile.core.def
> > > index 166b444c7..b5f47fc41 100644
> > > --- a/grub-core/Makefile.core.def
> > > +++ b/grub-core/Makefile.core.def
> > > @@ -950,7 +950,7 @@ module = {
> > >   module = {
> > >     name = shim_lock;
> > >     common = commands/efi/shim_lock.c;
> > > -  enable = x86_64_efi;
> > > +  enable = efi;
> >
> > Did you test this with x86 32-bit EFI builds and e.g. ARM64 EFI builds?
> >
> > Daniel
>
> It is tested on x86_64-efi and arm64-efi platforms. I don’t have an
> environment for x86 32-bit EFI, and I haven’t tested on this platform.

It looks that this patch does not break any builds. So, I took it.

Have a nice weekend,

Daniel

