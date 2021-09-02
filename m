Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mLmSo-0004oa-6M
	for mharc-grub-devel@gnu.org; Thu, 02 Sep 2021 09:09:07 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:42022)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1mLmSm-0004hQ-3w
 for grub-devel@gnu.org; Thu, 02 Sep 2021 09:09:04 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:37260)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1mLmSk-0001O5-Cd
 for grub-devel@gnu.org; Thu, 02 Sep 2021 09:09:03 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:50434 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2105241AbhIBNFt (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 2 Sep 2021 15:05:49 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 2 Sep 2021 15:05:47 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Heinrich Schuchardt <xypron.glpk@gmx.de>
Cc: Tomasz Kramkowski <tk@the-tk.com>,
 =?iso-8859-1?Q?Na=EFm?= Favier <n+grub@monade.li>,
 The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH] fat: Allow out-of-range FAT modification timestamps
Message-ID: <20210902130547.ck6c2igdtjxmkzkm@tomti.i.net-space.pl>
References: <20210816145928.10518-1-tk@the-tk.com>
 <1a0f8d22-49e6-be03-6315-5ebcfff277b8@gmx.de>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <1a0f8d22-49e6-be03-6315-5ebcfff277b8@gmx.de>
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
X-List-Received-Date: Thu, 02 Sep 2021 13:09:04 -0000

On Wed, Aug 25, 2021 at 08:51:09AM +0200, Heinrich Schuchardt wrote:
> On 8/16/21 4:59 PM, Tomasz Kramkowski via Grub-devel wrote:
> > 20def1a3c introduced support for file modification times to allow
> > comparison of file ages on EFI systems. This patch used
> > grub_datetime2unixtime which uses a 32 bit unix timestamp and as a
> > result did not allow the full range of times that FAT timestamps do.
> >
> > In some situations a file with a timestamp of 1970-01-01 gets
> > transferred to a FAT partition, the timestamp ends up as 2098-01-01
> > because of FAT's use of the 1980-01-01 DOS epoch and lack of negative
> > timestamps.
> >
> > Since 2098 is after 2038, this date cannot fit in a 32 bit timestamp.
> >
> > Ideally grub should use 64 bit timestamps but I have not investigated
> > what kind of work would be required to support this.
>
> Field mtime of struct grub_dirhook_info is already 64bit. See commit
> 81f1962393f4 ("fs: Use 64-bit type for filesystem timestamp"). Function
> grub_datetime2unixtime needs to be fixed: The 2037 check should be
> removed and the code has to be adjusted to correctly treat year 2100.
>
> grub_unixtime2datetime already handles 64bit timestamps but ignores that
> year 2100 is not a leap year:
>
> grub_unixtime2datetime(4107585600) = 2100-02-29 12:00:00
>
> >
> > This fixes bug #60565.
> >
> > Reported-by: Naïm Favier <n+grub@monade.li>
> > Tested-by: Naïm Favier <n+grub@monade.li>
> > Signed-off-by: Tomasz Kramkowski <tk@the-tk.com>
> > ---
> >   grub-core/fs/fat.c | 7 ++++---
> >   1 file changed, 4 insertions(+), 3 deletions(-)
> >
> > diff --git a/grub-core/fs/fat.c b/grub-core/fs/fat.c
> > index dd82e4ee3..34589d7db 100644
> > --- a/grub-core/fs/fat.c
> > +++ b/grub-core/fs/fat.c
> > @@ -1020,16 +1020,17 @@ grub_fat_dir (grub_device_t device, const char *path, grub_fs_dir_hook_t hook,
> >         info.mtimeset = grub_exfat_timestamp (grub_le_to_cpu32 (ctxt.entry.type_specific.file.m_time),
> >   					    ctxt.entry.type_specific.file.m_time_tenth,
> >   					    &info.mtime);
> > +      if (info.mtimeset == 0)
> > +	grub_dprintf("exfat", "invalid modification timestamp for %s\n", path);
>
> According to the commit message there is nothing invalid about the
> modification timestamp. It is a GRUB deficiency that it cannot handle
> the same date range as FAT and exFAT.
>
> So the message could be:
> "GRUB cannot handle the modification timestamp for %s".
>
> >   #else
> >         if (ctxt.dir.attr & GRUB_FAT_ATTR_VOLUME_ID)
> >   	continue;
> >         info.mtimeset = grub_fat_timestamp (grub_le_to_cpu16 (ctxt.dir.w_time),
> >   					  grub_le_to_cpu16 (ctxt.dir.w_date),
> >   					  &info.mtime);
> > -#endif
> >         if (info.mtimeset == 0)
> > -	grub_error (GRUB_ERR_OUT_OF_RANGE,
> > -		    "invalid modification timestamp for %s", path);
> > +	grub_dprintf("fat", "invalid modification timestamp for %s\n", path);
>
> I suggest to use grub_error() for both messages.

Tomasz, I agree with Heinrich. I am happy to take updated patch.
Could you make it?

Daniel

