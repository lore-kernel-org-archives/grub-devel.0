Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1p5StL-0008Ms-6S
	for mharc-grub-devel@gnu.org; Wed, 14 Dec 2022 09:37:52 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1p5StH-0008JZ-A4
 for grub-devel@gnu.org; Wed, 14 Dec 2022 09:37:47 -0500
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1p5StE-00061M-FZ
 for grub-devel@gnu.org; Wed, 14 Dec 2022 09:37:46 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:50098 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2159786AbiLNOhi (ORCPT <rfc822;grub-devel@gnu.org>);
 Wed, 14 Dec 2022 15:37:38 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Wed, 14 Dec 2022 15:37:35 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Stefan Berger <stefanb@linux.ibm.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>,
 development@efficientek.com, diegodo@linux.vnet.ibm.com,
 dja@axtens.net, sudhakar@linux.ibm.com, nasastry@in.ibm.com,
 zhangboyang.id@gmail.com
Subject: Re: [PATCH v2 3/6] ieee1275: support runtime memory claiming
Message-ID: <20221214143735.gmoveycu4muoy23w@tomti.i.net-space.pl>
References: <20221201211201.2915206-1-stefanb@linux.ibm.com>
 <20221201211201.2915206-4-stefanb@linux.ibm.com>
 <20221213161403.zqxqvcm7nbwhxtkz@tomti.i.net-space.pl>
 <413c897b-69b1-dc01-08c0-39db2e1ac49a@linux.ibm.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <413c897b-69b1-dc01-08c0-39db2e1ac49a@linux.ibm.com>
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
X-List-Received-Date: Wed, 14 Dec 2022 14:37:48 -0000

Adding Zhang...

On Tue, Dec 13, 2022 at 02:10:01PM -0500, Stefan Berger wrote:
> On 12/13/22 11:14, Daniel Kiper wrote:
> > On Thu, Dec 01, 2022 at 04:11:58PM -0500, Stefan Berger wrote:
> > > From: Daniel Axtens <dja@axtens.net>
> > >
> > > On powerpc-ieee1275, we are running out of memory trying to verify
> > > anything. This is because:
> > >
> > >   - we have to load an entire file into memory to verify it. This is
> > >     difficult to change with appended signatures.
> > >   - We only have 32MB of heap.
> > >   - Distro kernels are now often around 30MB.
> > >
>
> > > +
> > > +  if (flags & GRUB_MM_ADD_REGION_CONSECUTIVE)
> > > +    {
> > > +      /* first try rounding up hard for the sake of speed */
> > > +      total = grub_max (ALIGN_UP(size, 1024 * 1024) + 1024 * 1024, 32 * 1024 * 1024);
> >
> > s/ALIGN_UP(/ALIGN_UP (/
> >
> > > +      total = grub_min (free_memory - RUNTIME_MIN_SPACE, total);
> > > +
> > > +      grub_dprintf ("ieee1275", "looking for %x bytes of memory (%x requested)\n", total, size);
> > > +
> > > +      grub_machine_mmap_iterate (region_claim, &total);
> > > +      grub_dprintf ("ieee1275", "get memory from fw %s\n", total == 0 ? "succeeded" : "failed");
> > > +
> > > +      /* fallback: requested size + padding for a grub_mm_header_t and region */
> >
> > This...
>
> With 'this' you mean the comment above or which exact part?

Yes, exactly...

> > > +      if (total != 0)
> > > +        {
> > > +          total = size + 48;
> >
> > ... and this should be dropped. I think this patch set, [1], [2], solves
>
> You mean adding 48 to it can be dropped?

Yep... Sorry for being imprecise...

> > this kinds of problems in general. Please take a look...
>
> I looked at them and I don't know how they are related.

If I do not miss anything your patch set does not take into account size
needed for *grub_mm_region_t and *grub_mm_header structs. They are
needed for mm mgmt. So, grub_mm_add_region_fn() can be called twice to
fulfill request or memory addition may fail. The "mm: Preallocate some
space when adding new regions" patch extends the region size further to
not call firmware too often to fulfill small allocations. Due to that
I think your series should be merged into master together with Zhang one.
I hope he will repost updated mm series soon.

> > > +          total = grub_min (free_memory - RUNTIME_MIN_SPACE, total);
> > > +
> > > +          grub_dprintf ("ieee1275", "fallback for %x bytes of memory (%x requested)\n", total, size);
> > > +
> > > +          grub_machine_mmap_iterate (region_claim, &total);
> > > +          grub_dprintf ("ieee1275", "fallback from fw %s\n", total == 0 ? "succeeded" : "failed");
> > > +        }
> > > +    }
> > > +  else
> > > +    {
> > > +      /* provide padding for a grub_mm_header_t and region */
> > > +      total = size + 48;
> >
> > Ditto... And then probably total can be dropped too...
>
> Don't we need a parameter to grub_machine_mmap_iterate (region_claim, &total) ?

I think you can use size variable instead of total then.

Daniel

