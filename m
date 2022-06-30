Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1o70A2-0001t5-0P
	for mharc-grub-devel@gnu.org; Thu, 30 Jun 2022 15:49:10 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:56840)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1o709w-0001o7-Qs
 for grub-devel@gnu.org; Thu, 30 Jun 2022 15:49:06 -0400
Received: from mail-qk1-x731.google.com ([2607:f8b0:4864:20::731]:34765)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1o709q-0007Ns-V3
 for grub-devel@gnu.org; Thu, 30 Jun 2022 15:49:02 -0400
Received: by mail-qk1-x731.google.com with SMTP id k20so40434qkj.1
 for <grub-devel@gnu.org>; Thu, 30 Jun 2022 12:48:58 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=date:from:to:cc:subject:message-id:in-reply-to:references:reply-to
 :mime-version:content-transfer-encoding;
 bh=oWgzAjGGmwwMJ7kYLB5o5jYjKnuPAvum9Lge9adhCn8=;
 b=N3KTkLuf+Ex5mlpfsUzcsHMQNXqpWSkhHlgDKyTPqTFqgtqwCad8wrXJp0v6bVvuNw
 zBhii5xSQ5KDc4Zlwb8+o+XU6uaSzqapCwiGmLaMvJQIes/0wRegK5gFGv9tu2zMvOkW
 0yldp/vRJZ3+YAuRi+lXHX14KEnlXwliV+EKLzXd1F5j2TjLAoptyJTvfK6bGoznbQK0
 IZ9QOIivAohtUKTnSkhfY6COv8+qVSwJMGQH2sp+Hw4uWeEy+U2s0E5Fg1lTsxl9TD8f
 J9BPd1oSa7m7J0alqakS1nMmPnsCbRBWzbHlTVEZ3eEg5MHfnIAWj0nUJ/q9tEh8YWAM
 3wPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:date:from:to:cc:subject:message-id:in-reply-to
 :references:reply-to:mime-version:content-transfer-encoding;
 bh=oWgzAjGGmwwMJ7kYLB5o5jYjKnuPAvum9Lge9adhCn8=;
 b=mUisKXAPetBj8eeo6DRAfSPJiKfFoRDWkQKQ4ml+GgJ6S7HvEdw8KJzB/Jet64P5X4
 xgUWhBefF2h1dYa/UGRlpeHGKzDn73SjNktxeQUuJCmnXsAnLu/cJ3W5BA23/j/U8q43
 IZ/vWB3woSRpXfuTWYyf/OpXVoW1ogH7Qg+7iXGsjrWLClKbNEjvkGCNb1dGvN4Klmfm
 wgT1LW1D52l4auFAzmsSrT1KLmIMtOZftSRK/tGdSvIJDY043bzh7nY8BYdJvb42Bquq
 wCXTK4JWZDqkYgMiN61XmTyoh2wNn31Ujx4pSpiCgdOvHzYRYE6/86wN6YzKFW42xvZ1
 FEgA==
X-Gm-Message-State: AJIora+6Q8hlrTTm6clhYejWH7ZnHWqFnmyM+1qpnX2BEHyQaoT4pBjz
 Ogl5/nYVRw8M+P2dQJlHOzGNdGWUUW6Atg==
X-Google-Smtp-Source: AGRyM1uLZqHXfDG17qEsACDTX3kxxR6bE3zLg0Lt1TwnFDhvxhVwqeDv1OUDtRRkLXVOC+zz1r9slA==
X-Received: by 2002:a05:620a:13b4:b0:6b1:17a5:a489 with SMTP id
 m20-20020a05620a13b400b006b117a5a489mr7716969qki.144.1656618537365; 
 Thu, 30 Jun 2022 12:48:57 -0700 (PDT)
Received: from crass-HP-ZBook-15-G2 ([37.218.244.251])
 by smtp.gmail.com with ESMTPSA id
 t16-20020a37aa10000000b006a760640118sm16151657qke.27.2022.06.30.12.48.56
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 30 Jun 2022 12:48:57 -0700 (PDT)
Date: Thu, 30 Jun 2022 14:43:10 -0500
From: Glenn Washburn <development@efficientek.com>
To: Maxim Fomin <maxim@fomin.one>
Cc: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH v3 1/1] plainmount: Support plain encryption mode.
Message-ID: <20220630144310.1e6dae97@crass-HP-ZBook-15-G2>
In-Reply-To: <UzzHUUiI2hxz4naLKBn7ew1OTbB3nMFEkkPlRM_OmO5LqR5tVspEVyFusBO7NcD64gPKPIn2CJPJrFqmyoP5mhmKvtrnYSx04ZoNRZyZppk=@fomin.one>
References: <SoYjMzHStRHhg6kisVGaVuS2crh-D4eKOEv0hTJDMXqhCcYGbWeuYL6GdwEuCRbIQoIm-m-6ZCRv9j_KYJ205ly0h3W1Zx-MAvF0NmmgjUI=@fomin.one>
 <20220624195541.1bf8fd17@crass-HP-ZBook-15-G2>
 <f-FjdHBuLSYMIKzdca2JR7VzqFoH9G_KHPFSp79JXv1uMrvrXwTyMqjBdT1ojFdKgh961KOndbeF4HdMq7OwwH79EFnsLEf7usESC27oqZ4=@fomin.one>
 <20220626162028.4cec8a7a@crass-HP-ZBook-15-G2>
 <GYqdy8gJSSCnXIuLRpX9HQtQ6YQ8IXuKvHjfUa4HeQjCGgxU43MBowlYdsvz1QoHz64xjUyGiOab3Xpnm75U9gNoHcS3RG9kICkaQ6mDs-Y=@fomin.one>
 <20220628124613.21eba3cb@crass-HP-ZBook-15-G2>
 <UzzHUUiI2hxz4naLKBn7ew1OTbB3nMFEkkPlRM_OmO5LqR5tVspEVyFusBO7NcD64gPKPIn2CJPJrFqmyoP5mhmKvtrnYSx04ZoNRZyZppk=@fomin.one>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 4.1.0 (GTK 3.24.34; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::731;
 envelope-from=development@efficientek.com; helo=mail-qk1-x731.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Thu, 30 Jun 2022 19:49:06 -0000

On Tue, 28 Jun 2022 21:07:47 +0000
Maxim Fomin <maxim@fomin.one> wrote:

> ------- Original Message -------
> On Tuesday, June 28th, 2022 at 5:46 PM, Glenn Washburn <development@efficientek.com> wrote:
> > The reason that we need '-O', or keyfile offset, is because block
> > syntax is for specifying block ranges, not byte ranges. Blocks are
> > sized in the native GRUB block size, which is 512 bytes. If we do not
> > have '-O', then keyfile data must be aligned on 512-byte boundaries,
> > which I think is an unreasonable restriction.
> 
> Agreed.
> 
> > On the other hand, I don't think that a '-o' option is needed because
> > restricting plainmount encrypted data to be 512-byte aligned seems a
> > reasonable restriction. If the data is not 512-byte aligned, I suspect
> > you're going to get poorer read/write performance. This is maybe not a
> > problem for small plainmounts that may contain key material for
> > unlocking other volumes. So I'm open to this being a desirable feature,
> > and not dead-set against it.
> >
> > It would be interesting to verify that cryptsetup cannot create a
> > LUKS1/LUKS2 volume where the data offset is not 512-byte aligned. I
> > think this is true, but the LUKS2 standard has the offset in bytes, so
> > its technically possible. If cryptsetup can create a volume where the
> > encrypted data is not 512-aligned, then there's a good case for adding
> > '-o'.
> 
> cryptsetup supports only 512 byte block alignment for LUKS1 and 512-4096 alignment for LUKS2. Its offset parameter is specified in terms of the number of 512 byte blocks.

The LUKS1 payload offset is in 512-byte sectors. However, the LUKS2
segment offset is in _bytes_[1]. So my point still stands.

[1]
https://fossies.org/linux/cryptsetup/docs/on-disk-format-luks2.pdf#subsection.3.3

> > > Also, I am thinking whether it will be easier from the user perspective to support blocklist syntax (without
> > > loopback) for device argument too - having the same syntax for device and offset arguments is more clear.
> >
> >
> > Do you mean "file argument" instead of "device argument" here? Because
> > devices already support blocklist syntax.
> >
> > > However, it will works only if 'grub_file_t' provides interface to 'grub_disk_t' object which is needed for
> > > cryptodisk to read encrypted data. I didn't look at it, but if it works, the command syntax can be simplified
> > > to blocklist syntax for both device and offset argument.
> >
> >
> > I'm not sure I'm understanding this. Can you give some examples of what
> > the new command syntax that you're thinking of might look like? How
> > would blocklist syntax be used for the offset argument? That sounds
> > like it could be confusing.
> >
> > Glenn
> >
> 
> I was not saying about some new syntax for some device offset argument.
> I am speaking about this:
> 
> loopback node (hd0,gpt2)2048+
> plainmount node            -c aes-xts-plain64 -h sha512 // works
> plainmount (hd0,gpt2)2048+ -c aes-xts-plain64 -h sha512 // currently - no
> 
> Currently the second command does not work without loopback, I am thinking about removing this limitation in plainmount.

Ahh, yes, that does not work. Instead of removing this limitation for
plainmount, I think it would be better to remove this limitation for
all instances where devices are given to commands. Basically allow
grub_device_open to open blocklist syntax. Without much research, I
think this would entail adding an offset grub_disk_t and refactoring
grub_fs_blocklist_open() to use a common function that does the block
list parsing and that can then be reused in grub_disk_open(). I do not
really like the idea of having this as a special case for plainmount.

Glenn

> 
> Best regards,
> Maxim Fomin
> 
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel

