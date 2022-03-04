Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nQEUp-00023b-OB
	for mharc-grub-devel@gnu.org; Fri, 04 Mar 2022 15:25:51 -0500
Received: from eggs.gnu.org ([209.51.188.92]:41994)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1nQEUo-00023C-Hw
 for grub-devel@gnu.org; Fri, 04 Mar 2022 15:25:50 -0500
Received: from dibed.net-space.pl ([84.10.22.86]:45374)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1nQEUm-000775-Rz
 for grub-devel@gnu.org; Fri, 04 Mar 2022 15:25:50 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:45604 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2124143AbiCDUZn (ORCPT <rfc822;grub-devel@gnu.org>);
 Fri, 4 Mar 2022 21:25:43 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Fri, 4 Mar 2022 21:25:41 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Robbie Harwood <rharwood@redhat.com>
Cc: development@efficientek.com, grub-devel@gnu.org
Subject: Re: Minimum compiler version (was: Re: [PATCH v5 0/4] Update gnulib
 and drop some patches)
Message-ID: <20220304202541.kfft7ewz764nurjv@tomti.i.net-space.pl>
References: <20220225195046.62895cec@crass-HP-ZBook-15-G2>
 <jlgh78ilx99.fsf@redhat.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <jlgh78ilx99.fsf@redhat.com>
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
X-List-Received-Date: Fri, 04 Mar 2022 20:25:50 -0000

On Mon, Feb 28, 2022 at 12:24:50PM -0500, Robbie Harwood wrote:
> Glenn Washburn <development@efficientek.com> writes:
>
> > GCC 5.1.0 looks like it came out on April 22, 2015[1] and 5.2 was used
> > in Ubuntu Xenial from 2016 (which is no longer supported). At what
> > point do we bump up the minimum supported version? And doing so
> > wouldn't mean that GRUB can't be compiled with eariler versions of
> > GCC, it just means we don't test that. I also think it would be
> > acceptable to accept patches that fix issues with compiling on GCC
> > versions less than the stated minimum supported version (with in
> > reason and subject to discretion).
> >
> > One idea is to update the minimum supported version every release cycle
> > to the lowest GCC version that is about 5 years old (that's artitrary
> > but seems reasonable).

I think we should support a given minimum compiler version until it does
not require a lot of effort from our side. So, as long as possible...

> > I'm interested in this because it seems to imply that for the testing
> > system it should do two compilations for every target, one for the
> > munimum supported GCC and one for a somewhat recent version.

I fully agree with this.

> I support raising the minimum compiler version.
>
> Looking at https://www.gnu.org/software/gcc/releases.html , a five-year
> proposal would raise to gcc-7.

I am OK with this because as it was pointed out in other places older
compilers do not support RISC-V builds. Of course if I do not hear
a lot of complaints... :-)

So, I am looking forward for an INSTALL file patch...

Daniel

