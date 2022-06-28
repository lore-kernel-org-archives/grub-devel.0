Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1o6FIE-000450-U4
	for mharc-grub-devel@gnu.org; Tue, 28 Jun 2022 13:46:30 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:58320)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1o6FIC-00044q-9q
 for grub-devel@gnu.org; Tue, 28 Jun 2022 13:46:28 -0400
Received: from mail-vs1-xe2d.google.com ([2607:f8b0:4864:20::e2d]:45599)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1o6FI9-0003rc-Uu
 for grub-devel@gnu.org; Tue, 28 Jun 2022 13:46:28 -0400
Received: by mail-vs1-xe2d.google.com with SMTP id j1so12704460vsj.12
 for <grub-devel@gnu.org>; Tue, 28 Jun 2022 10:46:24 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=date:from:to:cc:subject:message-id:in-reply-to:references:reply-to
 :mime-version:content-transfer-encoding;
 bh=9TOMqx8v1keyFIWk63dw/g6XPdjf4xjMDn93+4oAXk0=;
 b=za0G9QFgYVOBpkcXJUV3mcUhD/8PeGeUbVCyykNCaHHjtY7y7CwDH2MB64lckpflvN
 YugRz78XbkoKYz6nDR/pf6c07KsHOkO2Pu+bm29AFF6X50PEGvI+5hIPNy3ONpdUP2CW
 KZtdTytPXzc6IWB5+VpcZ9AxzpdFctnCwqkHQfCtdDj59TxtPuukppGd/MK1+Vtx1e+F
 khU2f0KatWbNMwohN+lfqdfjXyzZjvbkGs4yudIUIifIMo25H8nviSVhVRVMP9xUaWb/
 qRbCAtdSVjOnhhQeaWUN1TrvgKbbZJHQntuBD4NX3AKBsOehV8t49lcsllEljVz80mih
 HkyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:date:from:to:cc:subject:message-id:in-reply-to
 :references:reply-to:mime-version:content-transfer-encoding;
 bh=9TOMqx8v1keyFIWk63dw/g6XPdjf4xjMDn93+4oAXk0=;
 b=DADh+waF8v0rcW7Y6g5s6cqBqn9SC9DHAO1ks1ql0rbOk1zk0GqWoHsqqEzkrWn3Xs
 PpYNn+RAHm0nxNkpIWCb490yZoA9widV1tenGcQYHRH/CwjpgHV/0GLX+CZ+PXmWrLWx
 HzcWnSuX+SwF9KD4I7iWKg1qbElxoJFMhfw0xYauMaaGCz2JHpnt2BBsqtT0ssWxCu/6
 mLEMc5Ywhgn/iKjwj4SNxXwMoY3Wqd5tPuuDKHd/y1fmRUO8VW0sBZQUixrfeBboro/+
 8fj+6CzfP73OtiTy4ngQZjDvsK3f/EgAEP/7m1TfCxhoBXgq5mm2N3dyrmlQfwSmL91C
 WFCw==
X-Gm-Message-State: AJIora9Z5uviaMtVmY/Gz+ZQI13GAz2LXAGxXQHLG/EgbTqe8h4lqVQJ
 f6gAueB6oX6bbr/SwB9OCaV7NQ4oV/iXAg==
X-Google-Smtp-Source: AGRyM1tfcHxdbFfsjNdP4tk9FqRhx6AQAR1MuUCz/NzeuI34ptUO0hmlaqNK4+0X2c3GNFI9MziA0g==
X-Received: by 2002:a05:6102:209d:b0:354:4f0c:d7c5 with SMTP id
 h29-20020a056102209d00b003544f0cd7c5mr2914607vsr.44.1656438383573; 
 Tue, 28 Jun 2022 10:46:23 -0700 (PDT)
Received: from crass-HP-ZBook-15-G2 ([37.218.244.251])
 by smtp.gmail.com with ESMTPSA id
 a64-20020a1fe343000000b0036cd4b878a8sm1870595vkh.46.2022.06.28.10.46.19
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 28 Jun 2022 10:46:21 -0700 (PDT)
Date: Tue, 28 Jun 2022 12:46:13 -0500
From: Glenn Washburn <development@efficientek.com>
To: Maxim Fomin <maxim@fomin.one>
Cc: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH v3 1/1] plainmount: Support plain encryption mode.
Message-ID: <20220628124613.21eba3cb@crass-HP-ZBook-15-G2>
In-Reply-To: <GYqdy8gJSSCnXIuLRpX9HQtQ6YQ8IXuKvHjfUa4HeQjCGgxU43MBowlYdsvz1QoHz64xjUyGiOab3Xpnm75U9gNoHcS3RG9kICkaQ6mDs-Y=@fomin.one>
References: <SoYjMzHStRHhg6kisVGaVuS2crh-D4eKOEv0hTJDMXqhCcYGbWeuYL6GdwEuCRbIQoIm-m-6ZCRv9j_KYJ205ly0h3W1Zx-MAvF0NmmgjUI=@fomin.one>
 <20220624195541.1bf8fd17@crass-HP-ZBook-15-G2>
 <f-FjdHBuLSYMIKzdca2JR7VzqFoH9G_KHPFSp79JXv1uMrvrXwTyMqjBdT1ojFdKgh961KOndbeF4HdMq7OwwH79EFnsLEf7usESC27oqZ4=@fomin.one>
 <20220626162028.4cec8a7a@crass-HP-ZBook-15-G2>
 <GYqdy8gJSSCnXIuLRpX9HQtQ6YQ8IXuKvHjfUa4HeQjCGgxU43MBowlYdsvz1QoHz64xjUyGiOab3Xpnm75U9gNoHcS3RG9kICkaQ6mDs-Y=@fomin.one>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 4.1.0 (GTK 3.24.34; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::e2d;
 envelope-from=development@efficientek.com; helo=mail-vs1-xe2d.google.com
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
X-List-Received-Date: Tue, 28 Jun 2022 17:46:28 -0000

On Tue, 28 Jun 2022 05:07:43 +0000
Maxim Fomin <maxim@fomin.one> wrote:

> ------- Original Message -------
> On Sunday, June 26th, 2022 at 9:20 PM, Glenn Washburn <development@efficientek.com> wrote:
> >
> >
> > On Sun, 26 Jun 2022 13:37:07 +0000
> > Maxim Fomin maxim@fomin.one wrote:
> >
> > > ------- Original Message -------
> > > On Saturday, June 25th, 2022 at 12:55 AM, Glenn Washburn development@efficientek.com wrote:
> > >
> > > > Hmm, I wasn't suggesting this be added. I hope you didn't think I was
> > > > suggesting this. What I was suggesting was that the block list syntax
> > > > already supported in GRUB for device paths be used, not creating a new
> > > > block list syntax just for this command. You shouldn't need to add any
> > > > new code for what I was suggesting.
> > > >
> > > > For instance, if you know that your plain mount volume is on device
> > > > (hd0) at offset 1M and have a keyfile at (hd1)/path/to/keyfile where
> > > > the key material is offset 35235 bytes into that file you would use:
> > > >
> > > > loopback cplain0 (hd0)2048+
> > > > plainmount -c ... -s ... -d (hd1)/path/to/keyfile -O 35235 (cplain0)
> > > >
> > > > If the keyfile data is on disk (hd1) at offset 16708 (16*1024 + 324),
> > > > then use:
> > > >
> > > > plainmount -c ... -s ... -d (hd1)32+ -O 324 (cplain0)
> > > >
> > > > or
> > > >
> > > > plainmount -c ... -s ... -d (hd1)+ -O 16708 (cplain0)
> > > >
> > > > Here the '+' is needed after (hd1) to turn it into a file because -d
> > > > should only take a file. It would be nice to have (hd1) be treated as
> > > > (hd1)+ when used as a file, but that would be a different patch.
> > > >
> > > > The drawback to what I'm suggesting is that you can't do "-d
> > > > (hd1)16K+". This could be something interesting to add to GRUB
> > > > blocklist syntax, but as a separate patch.
> > > >
> > > > I believe there's also a confusion here on the usage of blocklist
> > > > syntax. Blocklist syntax is about specifying a range of blocks, not an
> > > > offset or specific block number. So for instance, "(hd1)+16" means
> > > > blocks 0-15, a total of 8K bytes, so bytes past 8K are unreadable. On
> > > > the other hand, "(hd1)16+" means blocks 16 to end of device. I think the
> > > > latter is what you want.
> > >
> > > ...
> > >
> > > > > +/ Read keyfile as a disk segment */
> > > > > +static grub_err_t
> > > > > +plainmount_configure_keydisk (grub_cryptodisk_t dev, char *keyfile, grub_uint8_t *key_data,
> > > > > + grub_size_t key_size, grub_size_t keyfile_offset)
> > > >
> > > > I don't think this function should exist either. Using GRUB's already
> > > > existing blocklist syntax (see example above) and with -O for
> > > > specifying keyfile offset, we don't need this.
> > >
> > > ...
> > >
> > > > > + / Configure keyfile/keydisk/password */
> > > > > + if (cargs.keyfile)
> > > > > + if (cargs.keyfile[0] == '/' ||
> > > > > + (grub_strchr (cargs.keyfile, ')') < grub_strrchr(cargs.keyfile,'/')))
> > > > > + err = plainmount_configure_keyfile (dev, cargs.keyfile, cargs.key_data,
> > > > > + cargs.key_size, cargs.keyfile_offset);
> > > > > + else
> > > > > + err = plainmount_configure_keydisk (dev, cargs.keyfile, cargs.key_data,
> > > > > + cargs.key_size, cargs.keyfile_offset);
> > > >
> > > > We shouldn't support sending a device as a keyfile and only support
> > > > files. As noted above, if the keyfile data is only accessibly via some
> > > > blocks on a disk device, then use the builtin blocklist syntax
> > > > potentially with the -O keyfile offset.
> > > >
> > > > Glenn
> > >
> > > I don't quite understand this. Irrespective of how device argument is sent (and syntax used),
> > > processing device blocks in 'configure_keyfile()' differes from processing a file. I tested
> >
> >
> > This isn't making sense to me. The function
> > plainmount_configure_keyfile(), which I presume you are referring to
> > above, uses grub_file_open(), so it expects a file-type argument (which
> > is a (dev)/path/to/file path or (dev)N+M blocklist). How does this
> > differ from processing a file?
> 
> I wanted to say 'configure_keydisk' instead of 'configure_keyfile'. But the comment below shows
> you understood my point.
> 
> > > grub_file_open() on a loopback device and it does not work. It makes sense, because neither
> > > '(hdx,gpty)NNN+' nor a loopback node on top of it is a file. So, I think that supporting
> >
> >
> > Yes, grub_file_open() does not open raw devices (although I think it
> > should). However, you also seem to say that '(hdx,gpty)NNN+' is not a
> > file, which I take to mean that it can not be opened by
> > grub_file_open(). But look at the source for grub_file_open() in
> > grub-core/kern/file.c (search for the comment with the word
> > "blocklist"). There you will find that grub_file_open does open
> > blocklists, so blocklists can be used where file paths are used.
> 
> After rechecking this issue it seems 'grub_file_open()' indeed supports blocklist syntax.
> 
> > > blocks on disk requires some additional code in 'configure_keyfile()'. Perhaps you mean moving
> > > 'configure_keydisk()' code inside 'plainmount_configure_keyfile()' and removing it definition?
> >
> >
> > Nope, I'm saying to get rid of plainmount_configure_keydisk()
> > completely. I haven't precisely tested this case, so I'm not 100%
> > certain of the above, but I'm over 90% certain that its true.
> >
> > For instance, note that the cat command uses grub_file_open() and the
> > following works: cat (dev)+1.
> 
> I will completely remove 'configure_keydisk' as it is not necessary.
> 
> One more point - are you sure the '-O' option mentioned in the previous email is really needed if
> the keyfile offset can be specified with the blocklist syntax? It looks strange not to have '-o' option for
> encrypted device (relying on loopback file with blocklist syntax) but having '-O' option for keyfile offset
> (which can be specified with blocklist syntax too - in this case even without loopback).

The reason that we need '-O', or keyfile offset, is because block
syntax is for specifying block ranges, not byte ranges. Blocks are
sized in the native GRUB block size, which is 512 bytes. If we do not
have '-O', then keyfile data must be aligned on 512-byte boundaries,
which I think is an unreasonable restriction.

On the other hand, I don't think that a '-o' option is needed because
restricting plainmount encrypted data to be 512-byte aligned seems a
reasonable restriction. If the data is not 512-byte aligned, I suspect
you're going to get poorer read/write performance. This is maybe not a
problem for small plainmounts that may contain key material for
unlocking other volumes. So I'm open to this being a desirable feature,
and not dead-set against it.

It would be interesting to verify that cryptsetup cannot create a
LUKS1/LUKS2 volume where the data offset is not 512-byte aligned. I
think this is true, but the LUKS2 standard has the offset in bytes, so
its technically possible. If cryptsetup can create a volume where the
encrypted data is not 512-aligned, then there's a good case for adding
'-o'.

> Also, I am thinking whether it will be easier from the user perspective to support blocklist syntax (without
> loopback) for device argument too - having the same syntax for device and offset arguments is more clear.

Do you mean "file argument" instead of "device argument" here? Because
devices already support blocklist syntax.

> However, it will works only if 'grub_file_t' provides interface to 'grub_disk_t' object which is needed for
> cryptodisk to read encrypted data. I didn't look at it, but if it works, the command syntax can be simplified
> to blocklist syntax for both device and offset argument.

I'm not sure I'm understanding this. Can you give some examples of what
the new command syntax that you're thinking of might look like? How
would blocklist syntax be used for the offset argument? That sounds
like it could be confusing.

Glenn

> 
> Best regards,
> Maxim Fomin
> 
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel

