Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mYToj-0003tN-Nw
	for mharc-grub-devel@gnu.org; Thu, 07 Oct 2021 09:52:13 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:40438)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1mYToh-0003p5-LO
 for grub-devel@gnu.org; Thu, 07 Oct 2021 09:52:11 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:44389)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1mYTof-0007yh-Pv
 for grub-devel@gnu.org; Thu, 07 Oct 2021 09:52:11 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:39518 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2106108AbhJGNvz (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 7 Oct 2021 15:51:55 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 7 Oct 2021 15:51:53 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Qu Wenruo <wqu@suse.com>
Cc: dja@axtens.net, lsorense@csclub.uwaterloo.ca, hch@infradead.org,
 Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>, grub-devel@gnu.org
Subject: Re: About the code style requirement
Message-ID: <20211007135153.oswizoynjygobzjn@tomti.i.net-space.pl>
References: <d7af6d9d-7178-f950-1934-3179e001e291@suse.com>
 <CAEaD8JMqOKwh4WByCjcxe-G65_V_t=ohaJ6FFGy2LeCpZ+SfGg@mail.gmail.com>
 <f512cad6-dff7-8a84-a971-10ea7b75d73c@suse.com>
 <20210929153823.GQ6676@csclub.uwaterloo.ca>
 <9b9583b0-4bf3-f1e7-3f05-6cd1eb23c4a7@suse.com>
 <CAEaD8JNeNV-8frJeA5qCig=SMsT3WOtBySZ1aBL0Vnm+Qa2YYw@mail.gmail.com>
 <be1bdb41-6541-3810-b36b-26231317ddef@suse.com>
 <ef50b770-442c-3f96-73b0-730c6ac5bd04@suse.com>
 <CAEaD8JMhWpVs2LS2PYO5isgsTh3BokGhRNuEK1L15=USNQa-Cw@mail.gmail.com>
 <62ca7c49-7c33-13e8-ddb2-f44248a42a8b@suse.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <62ca7c49-7c33-13e8-ddb2-f44248a42a8b@suse.com>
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
X-List-Received-Date: Thu, 07 Oct 2021 13:52:11 -0000

On Fri, Oct 01, 2021 at 03:14:02PM +0800, Qu Wenruo via Grub-devel wrote:
> On 2021/10/1 14:08, Vladimir 'phcoder' Serbinenko wrote:

[...]

> > GRUB already has a btrfs implementation. Writing new one from scratch
> > instead of existing one is unwelcome. From scratch means new bugs.
> > Do you have problems with existing implementation?
>
> In fact, quite some:
>
> - Can't read shared data extents of reflinked files
>   This can be fixed without a big refactor.
>
> - No csum verification
> - No support for extra checksums (xxhash/sha256/blake2)
> - No very basic tree block sanity check
>   The only sanity check is bytenr and fsid, which is far from ideal.
>   The most deadly case like parent-child tree block level mismatch is
>   not handled at all.
>   (which can easily cause a dead loop,
>    e.g. tree_block1 -> tree_block2 -> tree_block 1)
>
> > If so I prefer you
> > to fix the exact bugs rather than attempt to rewrite the entire thing
> > from scratch
>
> If only for the read failure of the reflinked files, I'd be pretty happy
> just to fix that bug.
>
> But for the long run, I really prefer to have a more-or-less common base
> which every btrfs developer can easily start their work easily.
>
> Your work on the existing grub btrfs code is very appreciated, but I'm not
> sure if it is the best solution in the long run.
>
> Thus please let us btrfs developers to contribute our experience to make a
> better and more unified implementation.
> (Although still less unified due to license conflicts)

I think it would be nice to have a kind of library which could be
imported into the GRUB source code in the similar way how it is done
e.g. for gnulib or JSON. Please take a look at grub-core/lib directory
and e.g. commit 528938d50 (json: Import upstream jsmn-1.1.0). Of course
it has to have compatible license with the GRUB. You can find more info
about licensing here [1].

WRT coding style, it is described here [2]. As Daniel A. said it is GNU
coding style with some (minor) exceptions. However, we do not enforce
this coding style for the code which is imported into the GRUB as libraries.

Anyway, we want to have support for latest Btrfs features in the GRUB.
So, I think your proposal is interesting. However, we have to get more
details how to solve various problems. So, if you could consider various
options and present their pros and cons then I think we can continue
discussion how to make Btrfs development for GRUB easier.

Daniel

[1] https://www.gnu.org/licenses/licenses.html.en
[2] https://www.gnu.org/software/grub/manual/grub-dev/grub-dev.html

