Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1q9kuU-0001ly-3E
	for mharc-grub-devel@gnu.org; Thu, 15 Jun 2023 07:13:02 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1q9kuR-0001li-SE
 for grub-devel@gnu.org; Thu, 15 Jun 2023 07:12:59 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1q9kuM-000160-Lh
 for grub-devel@gnu.org; Thu, 15 Jun 2023 07:12:59 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:32978 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2192234AbjFOLMv (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 15 Jun 2023 13:12:51 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 15 Jun 2023 13:12:49 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Xiaotian Wu <wuxiaotian@loongson.cn>
Cc: The development of GNU GRUB <grub-devel@gnu.org>,
 Xi Ruoyao <xry111@xry111.site>, git@xen0n.name,
 chenhuacai@kernel.org, mengqinggang@loongson.cn
Subject: Re: [PATCH v3 5/5] loongarch: Use the -mno-relax cflags for gcc
Message-ID: <20230615111249.idtuq2ktec34hf3r@tomti.i.net-space.pl>
References: <20230613090634.21834-1-wuxiaotian@loongson.cn>
 <20230613090634.21834-6-wuxiaotian@loongson.cn>
 <20230613113932.wihsyi35hdsbhpbx@tomti.i.net-space.pl>
 <bb3582b5120d595d945b96f44c8edd9595f6d673.camel@xry111.site>
 <570a20a56d7db3dbd81d36ac5a72124cb881fe71.camel@loongson.cn>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <570a20a56d7db3dbd81d36ac5a72124cb881fe71.camel@loongson.cn>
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
X-List-Received-Date: Thu, 15 Jun 2023 11:13:00 -0000

On Thu, Jun 15, 2023 at 10:04:23AM +0800, Xiaotian Wu wrote:
> 在 2023-06-13星期二的 20:09 +0800，Xi Ruoyao via Grub-devel写道：
> > On Tue, 2023-06-13 at 13:39 +0200, Daniel Kiper wrote:
> > > On Tue, Jun 13, 2023 at 05:06:35PM +0800, Xiaotian Wu wrote:
> > > > Because the binutils of the loongarch architecture adds
> > > > relaxation
> > > > support [1],
> > > > the next version of binutils will not be able to build grub.
> > > >
> > > > So we use the -mno-relax cflags to disable gcc to generate
> > > > relaxation
> > > > relocations to enhance the compatibility of grub.
> > > >
> > > > [1]:
> > > > https://sourceware.org/git/?p=binutils-gdb.git;a=commit;h=56576f4a722b7398d35802ecf7d4185c27d6d69b
> > > >
> > > > Signed-off-by: Xiaotian Wu <wuxiaotian@loongson.cn>
> > > > ---
> > > >  configure.ac | 12 ++++++++++++
> > > >  1 file changed, 12 insertions(+)
> > > >
> > > > diff --git a/configure.ac b/configure.ac
> > > > index d9f088d12..cd3cc6ba8 100644
> > > > --- a/configure.ac
> > > > +++ b/configure.ac
> > > > @@ -874,6 +874,18 @@ if test "x$target_cpu" = xloongarch64; then
> > > >      TARGET_CFLAGS="$TARGET_CFLAGS -mno-explicit-relocs -fno-plt"
> > > >      TARGET_CCASFLAGS="$TARGET_CCASFLAGS -mno-explicit-relocs -
> > > > fno-
> > > > plt"
> > > >    fi
> > > > +
> > > > +  AC_CACHE_CHECK([whether _mno_relax works],
> > > > [grub_cv_cc_mno_relax], [
> > > > +    CFLAGS="$TARGET_CFLAGS -mno-relax -Werror"
> > > > +    AC_COMPILE_IFELSE([AC_LANG_PROGRAM([[]], [[]])],
> > > > +       [grub_cv_cc_mno_relax=yes],
> > > > +       [grub_cv_cc_mno_relax=no])
> > > > +  ])
> > > > +  if test "x$grub_cv_cc_mno_relax" = xyes; then
> > > > +    TARGET_CFLAGS="$TARGET_CFLAGS -mno-relax"
> > > > +    TARGET_CCASFLAGS="$TARGET_CCASFLAGS -mno-relax"
> > > > +  fi
> > >
> > > Could not you reuse sparc64 code which is ~100 lines below? If not
> > > please make loongarch code as similar as possible to the sparc64
> > > one.
> >
> > More important reason is we need to try -Wa,-mno-relax along with -
> > mno-
> > relax, like SPARC64.  GCC 13 and earlier does not accept -mno-relax,
> > but
> > the assembler itself can still generate R_LARCH_RELAX etc.  So if a
> > distro uses GCC 13 alongside Binutils 2.41, we'll need -Wa,-mno-
> > relax.
> >
> > Note that Binutils 2.41 will be released in Feb 2024 but GCC 14 will
> > be
> > released in mid 2024 (Apr to Jun) so it can be expected that some
> > distros will really use Binutils 2.41 and GCC 13.
>
> Code for sparc64 cannot be reused.
> Because sparc64 sets LDFLAGS, and loongarch needs to set CFLAGS.
> If only LDFLAGS is used on loongarch, gcc still generates .o files with
> RELAX.

The v4 LGTM but please add this explanation or something like that to
the commit message and send v5.

Daniel

