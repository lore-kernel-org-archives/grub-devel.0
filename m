Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1kZcCi-0002Yr-S2
	for mharc-grub-devel@gnu.org; Mon, 02 Nov 2020 10:57:08 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:34228)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1kZcCg-0002V1-Nc
 for grub-devel@gnu.org; Mon, 02 Nov 2020 10:57:06 -0500
Received: from dibed.net-space.pl ([84.10.22.86]:57109)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1kZcCe-0004Jt-4X
 for grub-devel@gnu.org; Mon, 02 Nov 2020 10:57:06 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:55152 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S151590AbgKBP44 (ORCPT <rfc822;grub-devel@gnu.org>);
 Mon, 2 Nov 2020 16:56:56 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Mon, 2 Nov 2020 16:56:52 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Glenn Washburn <development@efficientek.com>
Cc: grub-devel@gnu.org, Patrick Steinhardt <ps@pks.im>
Subject: Re: [PATCH v3 00/10] Cryptodisk fixes for v2.06 redux
Message-ID: <20201102155652.hlzlj3ywjmp47azb@tomti.i.net-space.pl>
References: <20201009100122.GH2088@tanuki>
 <cover.1603148098.git.development@efficientek.com>
 <20201027192513.gtrjl5koqgf5gxca@tomti.i.net-space.pl>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20201027192513.gtrjl5koqgf5gxca@tomti.i.net-space.pl>
User-Agent: NeoMutt/20170113 (1.7.2)
Received-SPF: pass client-ip=84.10.22.86; envelope-from=dkiper@net-space.pl;
 helo=dibed.net-space.pl
X-detected-operating-system: by eggs.gnu.org: First seen = 2020/11/02 10:56:59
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
X-List-Received-Date: Mon, 02 Nov 2020 15:57:07 -0000

On Tue, Oct 27, 2020 at 08:25:13PM +0100, Daniel Kiper wrote:
> On Mon, Oct 19, 2020 at 06:09:48PM -0500, Glenn Washburn wrote:
> > Heres an updated patch series which addresses comment from Patrick. The only
> > code change is adding a slot_key member to grub_luks2_keyslot and using that
> > instead of an extra out parameter to luks2_get_keyslot.
> >
> > Glenn Washburn (10):
> >   luks2: Fix use of incorrect index and some grub_error() messages.
> >   luks2: Improve readability in luks2_get_keyslot.
> >   luks2: Use more intuitive keyslot key instead of index when naming
> >     keyslot.
> >   luks2: grub_cryptodisk_t->total_length is the max number of device
> >     native sectors
> >   cryptodisk: Fix cipher IV mode 'plain64' always being set as 'plain'.
> >   cryptodisk: Properly handle non-512 byte sized sectors.
> >   cryptodisk: Replace some literals with constants in
> >     grub_cryptodisk_endecrypt.
> >   cryptodisk: Rename total_length field in grub_cryptodisk_t to
> >     total_sectors.
> >   cryptodisk: Rename offset in grub_cryptodisk_t to offset_sectors.
> >   luks2: Rename source disk variabled named 'disk' to 'source' as in
> >     luks.c.
>
> Most of LUKS2 patches require rework. The rest which got Patrick's and
> my RB I will push into the GRUB git repo by the end of this week. Of
> course if there are no objections...

I was only able to take 'cryptodisk: Fix cipher IV mode "plain64" always
being set as "plain"' patch. The other patches depend on some changes in
earlier patches in the series. So, feel free to add my RB to the patches
which got it from me.

Daniel

