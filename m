Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1k1Fic-0002Gu-Ej
	for mharc-grub-devel@gnu.org; Thu, 30 Jul 2020 17:04:02 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:52086)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1k1Fia-0002GB-AA
 for grub-devel@gnu.org; Thu, 30 Jul 2020 17:04:00 -0400
Received: from mail-pl1-x644.google.com ([2607:f8b0:4864:20::644]:41737)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1k1FiY-0000hO-5l
 for grub-devel@gnu.org; Thu, 30 Jul 2020 17:03:59 -0400
Received: by mail-pl1-x644.google.com with SMTP id d1so15304456plr.8
 for <grub-devel@gnu.org>; Thu, 30 Jul 2020 14:03:57 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20150623.gappssmtp.com; s=20150623;
 h=date:from:to:cc:subject:message-id:in-reply-to:references:reply-to
 :mime-version:content-transfer-encoding;
 bh=Jxp6+cVv3JbHrR/cL7lqGwIpijfpZb5ePTj2LYgSVYk=;
 b=ATl44ArYfNkfNC1NdkYAQaKMfv6ESTQtmqjLRxD3gOkwRUJMY7nsjysT9dFuBQuTK4
 yxG2KT+XPwwJsMB+zywBAhZ3OO9YEHH8aSDItDEhd8F7c1uNPY1WaqmioPk4CJAN17z0
 sVw5YUF+P+1k8taYOSIGlcRZr0wlStCZgGD3PUbtgULwhL4ugE91QEdQfBuVWxDl8hY5
 AT0RvNcPW2n5dGaR1Tga13NjcGkyYCSyiiglwhOUEAS6v8Op72xLjOMdVBXRSAJs0J9k
 khTHA+3f5mSbMiMuyjtwkiWFmlREF2RLgGYHfzA4KzPDdnRy8RTQp0o26buFlpHi8PHY
 1bqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:date:from:to:cc:subject:message-id:in-reply-to
 :references:reply-to:mime-version:content-transfer-encoding;
 bh=Jxp6+cVv3JbHrR/cL7lqGwIpijfpZb5ePTj2LYgSVYk=;
 b=JELntLY1thkiWJ9PiYnHbAqzy/aGeVAWcIDJ/goiKXJFG06nHz1tjYU1qN55EXtEP/
 8+5FtPBgIifU3IQtNyAMrEhe1P2g0W+3j7zZSQ8uJnYZ1OZzurmVQ+RhuOsJMK2iVtBk
 DtsqJCdxdoT68rU0xXZlxA/dTaKcQnj2mQbPJJRfVLX+5epVOzwv+IQco4znsAUMKUYs
 FnyY1Um8AniStgSCuTABsXrhx/Ockmo4+M/c+KHuObwlerWENYP0wEt7SwoVlcUUKt4c
 iFpife2Mtm9WrboXAPW5OjQXq75ONiYF8kOyQMEnTRgyKxawxBuXLzCmYvKHsLkdnbnv
 lpVA==
X-Gm-Message-State: AOAM532uSsc2GND5g5apWqiBNTyxeKlwWen25esdMPh7i5Eov6YhmUSA
 6USTmQkb8cJfvue+TdrVFD+0cg==
X-Google-Smtp-Source: ABdhPJzkFVI2RmuXXrYq6brazj0+SMle23NGq1cv2soPZdEouzew9g93wN1ioiD83/rGe+kh0Kqh5A==
X-Received: by 2002:a17:902:6acc:: with SMTP id
 i12mr850745plt.75.1596143036516; 
 Thu, 30 Jul 2020 14:03:56 -0700 (PDT)
Received: from crass-HP-ZBook-15-G2 ([189.216.105.24])
 by smtp.gmail.com with ESMTPSA id o19sm2347673pjs.8.2020.07.30.14.03.55
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 30 Jul 2020 14:03:56 -0700 (PDT)
Date: Thu, 30 Jul 2020 16:03:47 -0500
From: Glenn Washburn <development@efficientek.com>
To: Patrick Steinhardt <ps@pks.im>
Cc: grub-devel@gnu.org, Daniel Kiper <daniel.kiper@oracle.com>
Subject: Re: [PATCH 06/17] luks2: grub_cryptodisk_t->total_length is the max
 number of device native sectors.
Message-ID: <20200730160347.0ad4d174@crass-HP-ZBook-15-G2>
In-Reply-To: <20200730152116.GB39309@tanuki.pks.im>
References: <cover.1596056714.git.development@efficientek.com>
 <1435ab49fdbac61ad4c189982724f8ef25c533a2.1596056714.git.development@efficientek.com>
 <20200730152116.GB39309@tanuki.pks.im>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 3.17.4 (GTK+ 2.24.32; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::644;
 envelope-from=development@efficientek.com; helo=mail-pl1-x644.google.com
X-detected-operating-system: by eggs.gnu.org: No matching host in p0f cache.
 That's all we know.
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
X-List-Received-Date: Thu, 30 Jul 2020 21:04:00 -0000

On Thu, 30 Jul 2020 17:21:16 +0200
Patrick Steinhardt <ps@pks.im> wrote:

> On Wed, Jul 29, 2020 at 04:50:11PM -0500, development@efficientek.com
> wrote:
> > From: Glenn Washburn <development@efficientek.com>
> > 
> > The total_length field is named confusingly because length usually
> > refers to bytes, whereas in this case its really the total number
> > of sectors on the device. Also counter-intuitively,
> > grub_disk_get_size returns the total number of device native
> > sectors sectors. We need to convert the sectors from the size of
> > the underlying device to the cryptodisk sector size. And
> > segment.size is in bytes which need to be converted to cryptodisk
> > sectors.
> > 
> > Signed-off-by: Glenn Washburn <development@efficientek.com>
> > ---
> >  grub-core/disk/luks2.c | 7 ++++---
> >  1 file changed, 4 insertions(+), 3 deletions(-)
> > 
> > diff --git a/grub-core/disk/luks2.c b/grub-core/disk/luks2.c
> > index e3ff7c83d..632309e3c 100644
> > --- a/grub-core/disk/luks2.c
> > +++ b/grub-core/disk/luks2.c
> > @@ -416,7 +416,7 @@ luks2_decrypt_key (grub_uint8_t *out_key,
> >    grub_uint8_t salt[GRUB_CRYPTODISK_MAX_KEYLEN];
> >    grub_uint8_t *split_key = NULL;
> >    grub_size_t saltlen = sizeof (salt);
> > -  char cipher[32], *p;;
> > +  char cipher[32], *p;
> >    const gcry_md_spec_t *hash;
> >    gcry_err_code_t gcry_ret;
> >    grub_err_t ret;
> > @@ -602,9 +602,10 @@ luks2_recover_key (grub_disk_t disk,
> >        crypt->log_sector_size = sizeof (unsigned int) * 8
> >  		- __builtin_clz ((unsigned int)
> > segment.sector_size) - 1; if (grub_strcmp (segment.size, "dynamic")
> > == 0)
> > -	crypt->total_length = grub_disk_get_size (disk) -
> > crypt->offset;
> > +	crypt->total_length = (grub_disk_get_size (disk) >>
> > (crypt->log_sector_size - disk->log_sector_size)) 
> > +			       - crypt->offset;
> 
> Oops, thanks for catching this. Could you maybe add a comment wrt to
> the magic going on with `(crypt->log_sector_size -
> disk->log_sector_size)`? I didn't think too hard about it and am in a
> hurry, but the conversion isn't that obvious to me.

I'm adding an extra patch to the patch set to change the name of "disk"
to "source" like it is in luks.c for clarity.  Since we're getting the
size of the source disk in source disk sector sizes, we need to convert
it to cryptodisk sector sizes, which is what offset and total_length
are in.  I'll add a comment.

