Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jP1C7-0008WN-KM
	for mharc-grub-devel@gnu.org; Thu, 16 Apr 2020 05:52:27 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:58340)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <dkiper@net-space.pl>) id 1jP1C4-0008Vd-RD
 for grub-devel@gnu.org; Thu, 16 Apr 2020 05:52:25 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <dkiper@net-space.pl>) id 1jP1C3-0007Vp-O7
 for grub-devel@gnu.org; Thu, 16 Apr 2020 05:52:24 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:42478)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
 (Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1jP1C3-0007Uw-Dh
 for grub-devel@gnu.org; Thu, 16 Apr 2020 05:52:23 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:59312 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S1931489AbgDPJwU (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 16 Apr 2020 11:52:20 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 16 Apr 2020 11:52:17 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Patrick Steinhardt <ps@pks.im>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH 1/2] luks2: Improve error reporting when
 decrypting/verifying key
Message-ID: <20200416095217.cmjdbxtg4h4at2xo@tomti.i.net-space.pl>
References: <cover.1586274919.git.ps@pks.im>
 <fdee16fa3fb46032772c5cf0a454b9e175dc4c62.1586274919.git.ps@pks.im>
 <20200414181222.dfbb7gjryewarcw2@tomti.i.net-space.pl>
 <20200415205253.GA4561@xps.pks.im>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20200415205253.GA4561@xps.pks.im>
User-Agent: NeoMutt/20170113 (1.7.2)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
 [fuzzy]
X-Received-From: 84.10.22.86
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
X-List-Received-Date: Thu, 16 Apr 2020 09:52:26 -0000

On Wed, Apr 15, 2020 at 10:52:53PM +0200, Patrick Steinhardt wrote:
> On Tue, Apr 14, 2020 at 08:12:22PM +0200, Daniel Kiper wrote:
> > On Tue, Apr 07, 2020 at 06:02:23PM +0200, Patrick Steinhardt wrote:
> > > While we already set up error messages in both `luks2_verify_key()` and
> > > `luks2_decrypt_key()`, we do not ever print them. This makes it really
> > > hard to discover why a given key actually failed to decrypt a disk.
> > >
> > > Improve this by including the error message in the user-visible output.
> > > ---
> > >  grub-core/disk/luks2.c | 8 +++++---
> > >  1 file changed, 5 insertions(+), 3 deletions(-)
> > >
> > > diff --git a/grub-core/disk/luks2.c b/grub-core/disk/luks2.c
> > > index 65c4f0aac..58ac7bae1 100644
> > > --- a/grub-core/disk/luks2.c
> > > +++ b/grub-core/disk/luks2.c
> > > @@ -487,7 +487,7 @@ luks2_decrypt_key (grub_uint8_t *out_key,
> > >    ret = grub_disk_read (disk, 0, k->area.offset, k->area.size, split_key);
> > >    if (ret)
> > >      {
> > > -      grub_dprintf ("luks2", "Read error: %s\n", grub_errmsg);
> > > +      grub_error (GRUB_ERR_IO, "luks2", "Read error: %s\n", grub_errmsg);
> >
> > I think that you should drop "luks2" here.
>
> Oops, yes, obviously.
>
> > >        goto err;
> > >      }
> > >
> > > @@ -610,14 +610,16 @@ luks2_recover_key (grub_disk_t disk,
> > >  			       (const grub_uint8_t *) passphrase, grub_strlen (passphrase));
> > >        if (ret)
> > >  	{
> > > -	  grub_dprintf ("luks2", "Decryption with keyslot %"PRIuGRUB_SIZE" failed\n", i);
> > > +	  grub_dprintf ("luks2", "Decryption with keyslot %"PRIuGRUB_SIZE" failed: %s\n",
> > > +			i, grub_errmsg);
> > >  	  continue;
> > >  	}
> > >
> > >        ret = luks2_verify_key (&digest, candidate_key, keyslot.key_size);
> > >        if (ret)
> > >  	{
> > > -	  grub_dprintf ("luks2", "Could not open keyslot %"PRIuGRUB_SIZE"\n", i);
> > > +	  grub_dprintf ("luks2", "Could not open keyslot %"PRIuGRUB_SIZE": %s\n",
> > > +			i, grub_errmsg);
> >
> > This messages will be printed only if debugging is enabled. Is it what
> > you expect?
>
> Well, I'm honestly not quite sure. The thing is that we potentially have
> a number of different keyslots, not only one. So when we try keyslots in
> turn, it's not unexpected for the first n-1 keyslots to not work if the
> nth keyslot is the one we're trying to unlock.
>
> The above is probably just an edge case as I expect most users to use a
> single keyslot, only. And in that case it would probably we useful to
> always print those messages, not only in case debugging is turned on.
>
> What do you think?

Should not we print an error unconditionally if all n slots failed?
Then user will know that decryption is not possible but will not be
bothered by subsequent keyslot failures. However, I would still print
error for each keyslot if debugging is enabled. Then if you have some
problems you can enable debugging and see which keyslots fail. Does it
make sense?

Daniel

