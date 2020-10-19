Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1kUY0G-00051H-Mm
	for mharc-grub-devel@gnu.org; Mon, 19 Oct 2020 12:27:20 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:60370)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1kUY0F-000516-7k
 for grub-devel@gnu.org; Mon, 19 Oct 2020 12:27:19 -0400
Received: from mail-io1-xd44.google.com ([2607:f8b0:4864:20::d44]:45206)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1kUY0D-0004vY-2l
 for grub-devel@gnu.org; Mon, 19 Oct 2020 12:27:18 -0400
Received: by mail-io1-xd44.google.com with SMTP id n6so256772ioc.12
 for <grub-devel@gnu.org>; Mon, 19 Oct 2020 09:27:16 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20150623.gappssmtp.com; s=20150623;
 h=date:from:to:cc:subject:message-id:in-reply-to:references:reply-to
 :mime-version:content-transfer-encoding;
 bh=FRtBV/UFeqJF3pS6rNVlNriyaWQvxvWnktvo+iVSBrY=;
 b=E54rzYbxFc5xdTgmnElSmBuNjZgPUkEqPYm96RhK6fl5O+6z5YCi+YmziqomwlcQLA
 niUHFLvIH5tUFbtoaRE6/pKOwnd085UD6y/iGcJ7yn5j61gtcZZh9cWO6h+6q2nRBQK5
 b4MUnlyBSaF4j2hbKQnyC2LqDST42CLztCKcKrNgyR5w6+/T9ao0/xF6LvIsdJuAuhF6
 pd20XZYAr8UIdDKYTJf2CdzTIPUaU0dQxf+HwW2W+RedmpYq8xr4AZQp+CQ3Nf2yUGY8
 1rYlezmRwaTs5XjoLkMrdarNRONPzKWaRDlbzsy6+DcARIP5/8Z7melbAfFWjSu/XMUe
 eXXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:date:from:to:cc:subject:message-id:in-reply-to
 :references:reply-to:mime-version:content-transfer-encoding;
 bh=FRtBV/UFeqJF3pS6rNVlNriyaWQvxvWnktvo+iVSBrY=;
 b=Yk2gndRlbev+QE4chrzDg37f8/XIWurEq9brxTr/d8ytlLBQXuIZmBUZJPskRuY95N
 HH6gPLitpSI5Qs6/WJ3j288qHiyXyXhSriXrnJz+Vx7KUJBdkOG9Dl4sDEE9HefaBJak
 R4PCKTAGnKW+wtRp5DHjuDS2PjFJeS2GY9jL+lOu1xXsKHf0eJj8x2nkO7pD7fJoWvM9
 eGqKTmm1AG/K15sZ2IduMYyAdlZDJm4uBvzRVg3AWrkjvjzgsHdeLjEb1d5pvOxrG8TA
 csONCCZrWWXEvJ55jkdJo8u8Z4UuXqye79fTxDzVVtMEmPKq5legXm+vYVbXMPt709D7
 9RGQ==
X-Gm-Message-State: AOAM5330vOXMtFUgH5AGlNnZ2QjT7KWBEDsLLjP4CrSPVzRCKJsFiMFz
 /QF6ASsqw/OqgOCPUqUkePXjLMniRObXWg==
X-Google-Smtp-Source: ABdhPJx2J2R3r0a4DDjeGh2ViPOzO0vrxbvbpXWKxF6+adPN7GCEqPtuSWFSxr6A8NPPRN9Xh6cJiQ==
X-Received: by 2002:a02:cb0c:: with SMTP id j12mr683331jap.54.1603124835573;
 Mon, 19 Oct 2020 09:27:15 -0700 (PDT)
Received: from crass-HP-ZBook-15-G2
 (47-218-232-180.bcstcmtk03.res.dyn.suddenlink.net. [47.218.232.180])
 by smtp.gmail.com with ESMTPSA id r3sm203696iog.55.2020.10.19.09.27.14
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 19 Oct 2020 09:27:15 -0700 (PDT)
Date: Mon, 19 Oct 2020 11:27:12 -0500
From: Glenn Washburn <development@efficientek.com>
To: Patrick Steinhardt <ps@pks.im>
Cc: grub-devel@gnu.org, Daniel Kiper <dkiper@net-space.pl>
Subject: Re: [PATCH v2 10/10] luks2: Rename source disk variabled named
 'disk' to 'source' as in luks.c.
Message-ID: <20201019112712.480076e5@crass-HP-ZBook-15-G2>
In-Reply-To: <20201009100047.GG2088@tanuki>
References: <cover.1601765266.git.development@efficientek.com>
 <86beb5be81a77d201f1b4151f2c0ec26b2c63fd5.1601765266.git.development@efficientek.com>
 <20201009100047.GG2088@tanuki>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 3.17.4 (GTK+ 2.24.32; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::d44;
 envelope-from=development@efficientek.com; helo=mail-io1-xd44.google.com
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
X-List-Received-Date: Mon, 19 Oct 2020 16:27:19 -0000

On Fri, 9 Oct 2020 12:00:47 +0200
Patrick Steinhardt <ps@pks.im> wrote:

> On Sat, Oct 03, 2020 at 05:55:34PM -0500, Glenn Washburn wrote:
> > This makes it more obvious to the reader that the disk referred to
> > is the source disk, as opposed to say the disk holding the
> > cryptodisk.
> 
> Hum. I'm not sure this actually helps readability, mostly because I
> think that the distinction here is not that helpful in the context of
> encryption or decryption of the device. In the end we are trying to
> encrypt or decrypt the disk in order to create the new cryptodisk.
> 
> Anyway, I don't particularly care, so take this just as my two cents.
> The patch itself looks good to me.
> 
> Patrick

If I'm following you, you're saying that because encryption is
reversible, `source` is not helpful because either plaintext or
encrypted data can be the source depending on if you're encrypting or
decrypting.

In our case here, I think its intuitive to call the disk `source`
because it is where the data is coming from and to distinguish it from
the cryptodisk grub_disk_t. So its not called source because of the
(encrypted) contents of the disk, as I think you're suggesting. I think
this patch makes more sense in the context of some cryptodisk.c and
luks.c code.

Note that in grub_cryptodisk_scan_device_real in cryptodisk.c
which calls luks2_recover_key the grub_disk_t passed is named `source`.
And in in grub_cryptodisk_open, the parameter `disk` refers to a
grub_disk_t that can be read to decrypt an associated encrypted
grub_disk_t (ie. the cryptodisk grub_disk_t). The grub_cryptodisk_t
associated in disk->data has a member named "source_disk" which points
to the associated grub_disk_t and member "source" which is the name of
the associated disk. In both luks2_decrypt_key and luks2_recover_key the
grub_disk_t argument refers to the encrypted grub_disk_t which can be
accessed as (unencrypted disk)->data->source_disk on the opened crypto
disk. So I think its consistent with cryptodisk.c naming conventions to
call the grub_disk_t argument "source". Also as the subject line says,
this creates consistency with luks.c in its luks2_decrypt_key, which I
suspect is named "source" for the reasons I outlined above. 

I'm a little confused by "In the end we are trying to encrypt or
decrypt the disk in order to create the new cryptodisk." Where does
"encrypt" fit in to creating the new cryptodisk?

> 
> > Signed-off-by: Glenn Washburn <development@efficientek.com>
> > ---
> >  grub-core/disk/luks2.c | 22 +++++++++++-----------
> >  1 file changed, 11 insertions(+), 11 deletions(-)
> > 
> > diff --git a/grub-core/disk/luks2.c b/grub-core/disk/luks2.c
> > index 46abc96ef..f918f5a52 100644
> > --- a/grub-core/disk/luks2.c
> > +++ b/grub-core/disk/luks2.c
> > @@ -416,7 +416,7 @@ luks2_verify_key (grub_luks2_digest_t *d,
> > grub_uint8_t *candidate_key, 
> >  static grub_err_t
> >  luks2_decrypt_key (grub_uint8_t *out_key,
> > -		   grub_disk_t disk, grub_cryptodisk_t crypt,
> > +		   grub_disk_t source, grub_cryptodisk_t crypt,
> >  		   grub_luks2_keyslot_t *k,
> >  		   const grub_uint8_t *passphrase, grub_size_t
> > passphraselen) {
> > @@ -492,7 +492,7 @@ luks2_decrypt_key (grub_uint8_t *out_key,
> >      }
> >  
> >    grub_errno = GRUB_ERR_NONE;
> > -  ret = grub_disk_read (disk, 0, k->area.offset, k->area.size,
> > split_key);
> > +  ret = grub_disk_read (source, 0, k->area.offset, k->area.size,
> > split_key); if (ret)
> >      {
> >        grub_error (GRUB_ERR_IO, "Read error: %s\n", grub_errmsg);
> > @@ -536,7 +536,7 @@ luks2_decrypt_key (grub_uint8_t *out_key,
> >  }
> >  
> >  static grub_err_t
> > -luks2_recover_key (grub_disk_t disk,
> > +luks2_recover_key (grub_disk_t source,
> >  		   grub_cryptodisk_t crypt)
> >  {
> >    grub_uint8_t candidate_key[GRUB_CRYPTODISK_MAX_KEYLEN];
> > @@ -551,7 +551,7 @@ luks2_recover_key (grub_disk_t disk,
> >    grub_json_t *json = NULL, keyslots;
> >    grub_err_t ret;
> >  
> > -  ret = luks2_read_header (disk, &header);
> > +  ret = luks2_read_header (source, &header);
> >    if (ret)
> >      return ret;
> >  
> > @@ -560,7 +560,7 @@ luks2_recover_key (grub_disk_t disk,
> >        return GRUB_ERR_OUT_OF_MEMORY;
> >  
> >    /* Read the JSON area. */
> > -  ret = grub_disk_read (disk, 0, grub_be_to_cpu64
> > (header.hdr_offset) + sizeof (header),
> > +  ret = grub_disk_read (source, 0, grub_be_to_cpu64
> > (header.hdr_offset) + sizeof (header), grub_be_to_cpu64
> > (header.hdr_size) - sizeof (header), json_header); if (ret)
> >        goto err;
> > @@ -577,10 +577,10 @@ luks2_recover_key (grub_disk_t disk,
> >      }
> >  
> >    /* Get the passphrase from the user. */
> > -  if (disk->partition)
> > -    part = grub_partition_get_name (disk->partition);
> > -  grub_printf_ (N_("Enter passphrase for %s%s%s (%s): "),
> > disk->name,
> > -		disk->partition ? "," : "", part ? : "",
> > +  if (source->partition)
> > +    part = grub_partition_get_name (source->partition);
> > +  grub_printf_ (N_("Enter passphrase for %s%s%s (%s): "),
> > source->name,
> > +		source->partition ? "," : "", part ? : "",
> >  		crypt->uuid);
> >    if (!grub_password_get (passphrase, MAX_PASSPHRASE))
> >      {
> > @@ -616,12 +616,12 @@ luks2_recover_key (grub_disk_t disk,
> >        crypt->log_sector_size = sizeof (unsigned int) * 8
> >  		- __builtin_clz ((unsigned int)
> > segment.sector_size) - 1; if (grub_strcmp (segment.size, "dynamic")
> > == 0)
> > -	crypt->total_sectors = (grub_disk_get_size (disk) >>
> > (crypt->log_sector_size - disk->log_sector_size))
> > +	crypt->total_sectors = (grub_disk_get_size (source) >>
> > (crypt->log_sector_size - source->log_sector_size))
> >  			       - crypt->offset_sectors;
> >        else
> >  	crypt->total_sectors = grub_strtoull (segment.size, NULL,
> > 10) >> crypt->log_sector_size; 
> > -      ret = luks2_decrypt_key (candidate_key, disk, crypt,
> > &keyslot,
> > +      ret = luks2_decrypt_key (candidate_key, source, crypt,
> > &keyslot, (const grub_uint8_t *) passphrase, grub_strlen
> > (passphrase)); if (ret)
> >  	{
> > -- 
> > 2.27.0
> > 

