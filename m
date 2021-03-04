Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lHwnl-0007XB-0u
	for mharc-grub-devel@gnu.org; Thu, 04 Mar 2021 17:50:37 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:59672)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1lHwnh-0007UM-JN
 for grub-devel@gnu.org; Thu, 04 Mar 2021 17:50:33 -0500
Received: from mail-ot1-x331.google.com ([2607:f8b0:4864:20::331]:33241)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1lHwnf-0005L3-Nl
 for grub-devel@gnu.org; Thu, 04 Mar 2021 17:50:33 -0500
Received: by mail-ot1-x331.google.com with SMTP id j8so3560664otc.0
 for <grub-devel@gnu.org>; Thu, 04 Mar 2021 14:50:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20150623.gappssmtp.com; s=20150623;
 h=date:from:to:cc:subject:message-id:in-reply-to:references:reply-to
 :mime-version:content-transfer-encoding;
 bh=/toHACvd3KPw/On/pTzkFdsAaGlE2P/FXLX/lgjVrk0=;
 b=TDJHJzq9Vq2tVTjsflGu9i8AcZ/DwYhE+0H7FRDBxhbrIs9jKbf4h3ai6z61AZk9pI
 36rJt5PoMROoarUqkpyvhoKzG5Ah74GHKpl0hg8vqXUKdQbEu4UIlaI3hDrz6h2/TOYd
 8toalAnRYvR956mB2IpgXlbskamzpQem6CWe3CluIyOL1JohdnLZeJg35OsCXrOuerp5
 ikpLr9aRQEHXw3t0+HrEOUsT+hijdCv3H5TJ0NeO9R5GbVQqmAz+1BazToWqe2vRbMqv
 UbtH3rfPKuU6xOhHMIGt5b5qtEG6zv4ZbXxtc82hzKWy2BdKedazTiXrWkO9eHZzjS+o
 u2wA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:date:from:to:cc:subject:message-id:in-reply-to
 :references:reply-to:mime-version:content-transfer-encoding;
 bh=/toHACvd3KPw/On/pTzkFdsAaGlE2P/FXLX/lgjVrk0=;
 b=B2F6U795Dq3IrqAF0T0YsDlYfby74S+Ze/w3E6qMxzFYdm6ZPX3XyLeZqam+s5fadk
 eR3JFk5o5WPZ/hni89nvydd5oE8c2dBHWCdOAWgyeV+kycjEecuIQ1TccqYQEKPuurFe
 +Bzg8H+JZpGUgCpDASQCQtbomjKAymLUrK4tRNy3nlD5hmGm5Pmr2zvo8n8Mmju545Ih
 n+eaVELyN/72OlV3TNXoxBzY48+Ifhyegwka6/pr4gRge5r1yg2p3nrkzOKaPg4BmaZa
 W/6RYVQVa0uwMOlWjljILkQ4+86UGbHXilXN/LwnhmO2zLi2VmRWwswxH5DBmEAnDjUD
 n4Og==
X-Gm-Message-State: AOAM531kadDdXzQUelwvha7vgFvPyvO25PEHZ3tLrxAE2KiAkLnOGiYW
 pdmKGh4+rXA4yGogePJveGmszTnyEP9BfQ==
X-Google-Smtp-Source: ABdhPJxCBFZqlOOQvHvg/FcYv+rFtCtWMRYgyehUXR29KiNCVuJ1xRk2D3yKy3+w4FNpxoxOyUtq/A==
X-Received: by 2002:a9d:3f75:: with SMTP id m108mr5519411otc.42.1614898230500; 
 Thu, 04 Mar 2021 14:50:30 -0800 (PST)
Received: from crass-HP-ZBook-15-G2 ([2605:a601:aac5:3700:9763:81c2:19e4:8a8f])
 by smtp.gmail.com with ESMTPSA id l11sm197530otd.16.2021.03.04.14.50.30
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 04 Mar 2021 14:50:30 -0800 (PST)
Date: Thu, 4 Mar 2021 16:50:27 -0600
From: Glenn Washburn <development@efficientek.com>
To: Daniel Kiper <daniel.kiper@oracle.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH v5 12/13] error: Use format code llu for 64-bit uint
 bp->blk_prop in grub_error
Message-ID: <20210304165027.4a85824d@crass-HP-ZBook-15-G2>
In-Reply-To: <20210304175953.kk2n5nucubqjchei@tomti.i.net-space.pl>
References: <cover.1613700218.git.development@efficientek.com>
 <cover.1614820843.git.development@efficientek.com>
 <1dfc86c840fdefa3ab94a97d8e8fb63c788b9999.1614820843.git.development@efficientek.com>
 <20210304175953.kk2n5nucubqjchei@tomti.i.net-space.pl>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 3.17.4 (GTK+ 2.24.32; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::331;
 envelope-from=development@efficientek.com; helo=mail-ot1-x331.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Thu, 04 Mar 2021 22:50:34 -0000

On Thu, 4 Mar 2021 18:59:53 +0100
Daniel Kiper <daniel.kiper@oracle.com> wrote:

> On Wed, Mar 03, 2021 at 07:29:17PM -0600, Glenn Washburn wrote:
> > For some reason PRIuGRUB_UINT64_T is not expanding to llu, but to
> > lu, which causes the format string check to fail. Use literal and
> > force cast until this is debugged.
> 
> We know the problem and how to fix it at this point. Though we do not
> want to fix it because... So, please fix the commit message and
> explain everything in it.
>
> Additionally, I will take this and #13 patch if you provide now
> another patchset on top of this one which properly fixes the issue as
> we discussed earlier. This way I will be sure that we have a proper
> fix for the issue ready for apply after 2.06 release.

Will do.

> By the way, if you rework this patchset please fix PRIx* and cast
> formatting in all patches as I asked for in earlier comments.

Ok, I didn't check all the patches but did fix the ones you explicitly
mentioned. I'll review the rest.

> ...and I am OK with lines a bit longer than 80 chars if this increases
> readability. So, do not hesitate to use that...

Thank you for the guidance.

Glenn

> 
> Daniel
> 
> > Signed-off-by: Glenn Washburn <development@efficientek.com>
> > ---
> >  grub-core/fs/zfs/zfs.c | 4 ++--
> >  1 file changed, 2 insertions(+), 2 deletions(-)
> >
> > diff --git a/grub-core/fs/zfs/zfs.c b/grub-core/fs/zfs/zfs.c
> > index b6e1e178d..a3691d220 100644
> > --- a/grub-core/fs/zfs/zfs.c
> > +++ b/grub-core/fs/zfs/zfs.c
> > @@ -1869,8 +1869,8 @@ zio_read (blkptr_t *bp, grub_zfs_endian_t
> > endian, void **buf, {
> >        if (BPE_GET_ETYPE(bp) != BP_EMBEDDED_TYPE_DATA)
> >  	return grub_error (GRUB_ERR_NOT_IMPLEMENTED_YET,
> > -			   "unsupported embedded BP (type=%u)\n",
> > -			   BPE_GET_ETYPE(bp));
> > +			   "unsupported embedded BP (type=%llu)\n",
> > +			   (long long unsigned
> > int)BPE_GET_ETYPE(bp)); lsize = BPE_GET_LSIZE(bp);
> >        psize = BF64_GET_SB(grub_zfs_to_cpu64 ((bp)->blk_prop,
> > endian), 25, 7, 0, 1); }

