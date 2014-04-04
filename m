Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1WWCSR-0007V7-KV
	for mharc-grub-devel@gnu.org; Fri, 04 Apr 2014 18:19:31 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:48511)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <linuxram@us.ibm.com>) id 1WWCSI-0007Uu-Iy
	for grub-devel@gnu.org; Fri, 04 Apr 2014 18:19:30 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <linuxram@us.ibm.com>) id 1WWCSA-0003KE-O8
	for grub-devel@gnu.org; Fri, 04 Apr 2014 18:19:22 -0400
Received: from e36.co.us.ibm.com ([32.97.110.154]:42068)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <linuxram@us.ibm.com>) id 1WWCSA-0003JZ-HQ
	for grub-devel@gnu.org; Fri, 04 Apr 2014 18:19:14 -0400
Received: from /spool/local
	by e36.co.us.ibm.com with IBM ESMTP SMTP Gateway: Authorized Use Only!
	Violators will be prosecuted
	for <grub-devel@gnu.org> from <linuxram@us.ibm.com>;
	Fri, 4 Apr 2014 16:19:11 -0600
Received: from d03dlp02.boulder.ibm.com (9.17.202.178)
	by e36.co.us.ibm.com (192.168.1.136) with IBM ESMTP SMTP Gateway:
	Authorized Use Only! Violators will be prosecuted; 
	Fri, 4 Apr 2014 16:19:08 -0600
Received: from b03cxnp08028.gho.boulder.ibm.com
	(b03cxnp08028.gho.boulder.ibm.com [9.17.130.20])
	by d03dlp02.boulder.ibm.com (Postfix) with ESMTP id 591093E4003F
	for <grub-devel@gnu.org>; Fri,  4 Apr 2014 16:19:08 -0600 (MDT)
Received: from d03av05.boulder.ibm.com (d03av05.boulder.ibm.com [9.17.195.85])
	by b03cxnp08028.gho.boulder.ibm.com (8.13.8/8.13.8/NCO v10.0) with
	ESMTP id s34MJ8Gq2097480
	for <grub-devel@gnu.org>; Sat, 5 Apr 2014 00:19:08 +0200
Received: from d03av05.boulder.ibm.com (localhost [127.0.0.1])
	by d03av05.boulder.ibm.com (8.14.4/8.14.4/NCO v10.0 AVout) with ESMTP
	id s34MJ725019380
	for <grub-devel@gnu.org>; Fri, 4 Apr 2014 16:19:08 -0600
Received: from ram.oc3035372033.ibm.com (dyn9050019135.mts.ibm.com
	[9.50.19.135] (may be forged))
	by d03av05.boulder.ibm.com (8.14.4/8.14.4/NCO v10.0 AVin) with ESMTP id
	s34MJ3qX019275
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES128-SHA bits=128 verify=NO);
	Fri, 4 Apr 2014 16:19:06 -0600
Date: Fri, 4 Apr 2014 15:19:03 -0700
From: Ram Pai <linuxram@us.ibm.com>
To: Dinar Valeev <dvaleev@suse.de>
Subject: Re: [RFC PATCH 21/23] powerpc64 is not necessarily BigEndian
	anymore! :)
Message-ID: <20140404221903.GQ29218@ram.oc3035372033.ibm.com>
References: <20140403230329.06d61900@opensuse.site>
	<20140403192657.GM29218@ram.oc3035372033.ibm.com>
	<20140403235446.2c69a649@opensuse.site>
	<20140403203222.GO29218@ram.oc3035372033.ibm.com>
	<20140404062851.1228cd3b@opensuse.site>
	<20140404174735.GB16534@ram.oc3035372033.ibm.com>
	<20140404221744.1ac39311@opensuse.site>
	<1396635898.2170.12.camel@petersburg.suse.cz>
	<20140404231223.371fd610@opensuse.site>
	<1396643353.14361.4.camel@petersburg.suse.cz>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <1396643353.14361.4.camel@petersburg.suse.cz>
User-Agent: Mutt/1.5.20 (2009-12-10)
X-TM-AS-MML: disable
X-Content-Scanned: Fidelis XPS MAILER
x-cbid: 14040422-3532-0000-0000-000000D46F98
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x
X-Received-From: 32.97.110.154
Cc: Andrey Borzenkov <arvidjaar@gmail.com>,
	The development of GNU GRUB <grub-devel@gnu.org>,
	pfsmorigo@br.ibm.com, phcoder@gmail.com
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 04 Apr 2014 22:19:30 -0000

On Fri, Apr 04, 2014 at 10:29:13PM +0200, Dinar Valeev wrote:
> On Fri, 2014-04-04 at 23:12 +0400, Andrey Borzenkov wrote:
> > В Fri, 04 Apr 2014 20:24:58 +0200
> > Dinar Valeev <dvaleev@suse.de> пишет:
> > 
> > > 
> > > Right, my mistake. I recall a message message with 64bit LE patches. But
> > > seems that came from somewhere else.
> > > 
> > > Long story short. With 32Bit BE stage one I had several issues like
> > > accessing btrfs and booting from media. I gave up on my hack, and now
> > > use proposed patches (64Bit LE).
> > >
> > 
> > Well, then this is the real bug that has to be fixed. btrfs driver is
> > supposed to be endian-clean.
> > 
> > Did you try to disable SUSE btrfs patch to verify? There is at least one
> > suspicious place
> > 
> > +  tree = grub_le_to_cpu64(data->sblock.root_tree);
> > +  err = get_fs_root(data, tree, grub_cpu_to_le64(GRUB_BTRFS_FS_TREE_OBJECTID),
> > +                    0, &fs_root);
> > 
> > get_fs_root expects "tree" in on-disk format, not in CPU format.
> > 
> > +get_fs_root(struct grub_btrfs_data *data, grub_uint64_t tree,
> > +            grub_uint64_t objectid, grub_uint64_t offset,
> > +            grub_uint64_t *fs_root)
> > ...
> > 
> > +  err = lower_bound(data, &key_in, &key_out, tree,
> > +                    &elemaddr, &elemsize, &desc, 0);
> > 
> > and lower_bound converts fourth argument again
> > 
> > lower_bound (struct grub_btrfs_data *data,
> >              const struct grub_btrfs_key *key_in,
> >              struct grub_btrfs_key *key_out,
> >              grub_uint64_t root
> > ...
> >   grub_disk_addr_t addr = grub_le_to_cpu64 (root);
> Huh... I can give it a try, if time permits.

If this works; assuming all the libgcc calls have been replaced
appropriately with native code, there is no strong reason; that I 
can think off, to do 64bit LE grub.  May the best solution win.

However in the long run, it does constrain grub bootloader from using
any libgcc calls, thus impeding easy extensibility in the future for
this architecture.

RP


