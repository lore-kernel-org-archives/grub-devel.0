Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1o5ZgN-0007z9-8b
	for mharc-grub-devel@gnu.org; Sun, 26 Jun 2022 17:20:39 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:48600)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1o5ZgL-0007xl-RH
 for grub-devel@gnu.org; Sun, 26 Jun 2022 17:20:37 -0400
Received: from mail-vs1-xe35.google.com ([2607:f8b0:4864:20::e35]:46749)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1o5ZgJ-0006cm-Eu
 for grub-devel@gnu.org; Sun, 26 Jun 2022 17:20:37 -0400
Received: by mail-vs1-xe35.google.com with SMTP id e7so7250135vsp.13
 for <grub-devel@gnu.org>; Sun, 26 Jun 2022 14:20:34 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=date:from:to:cc:subject:message-id:in-reply-to:references:reply-to
 :mime-version:content-transfer-encoding;
 bh=FZ0DcGsANYOeiY7kS4HyzM5GLE5rhNADFX8nLc5GhKw=;
 b=iTyKwPiuAsraCedrRaDEMzX5MgJiU+bmI9NqLixgmgQUCQS2Nu+L91KUuisT7/m8DV
 dRXturLTwmgtohTpXo+YsN/RlUdv1L9Ifx0KyQYxa8Axk/K9u27Uh0COXQJL3qi4rtfD
 LvSuEcFH1pVlW1LsyqWFh0FkETm+1UGZbiscaEni8t3KGJfmL01vNtWBfIvi5rIjwvnx
 iHvwzv0nZZZfNZ0Rv5fLfR8ykvk7gA/NWGS9OGX4Q+m8RHxRDDI+kYlaKwbEl8NxoHce
 wOV8ZBPZDuOQrwG1mcPJQw9IaR5I3jLIeRGeIKHrBabtvg7/KO3565GPHqDVIiGFSNIL
 S6BQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:date:from:to:cc:subject:message-id:in-reply-to
 :references:reply-to:mime-version:content-transfer-encoding;
 bh=FZ0DcGsANYOeiY7kS4HyzM5GLE5rhNADFX8nLc5GhKw=;
 b=TG6e7JNLuza42lu3k21X8umlj+DJMjzUjcHUG08//mAawR7BeGrJUbPq8v5nlRZEi2
 2WACHkFRgbxeaBsFmSsuMrwvFtCDJq3CewW0O9Yg+zQAVV9jyATckMSxGpwiPwcIov38
 cEhjkZkgrvfIlllQklv9TwuiDFzWA8QQpHa3GN5Amk9urrYeWn9mCV5kzcJjjMpMLQjX
 aCwUI/eV8lu91cyly2WtkHapKmVsDT5jr7z0zIymP91naxUah1EAfjkGMpl5Q9EnlEwy
 fBwFnhtk4WQTF96J8RI4TSvXIU9YFmvrYG77AYfCUAxEYiWa5dog6ymKrpImSthlzmv7
 o1UQ==
X-Gm-Message-State: AJIora/YlOu8MbF0mlmDtdxH9PUVY2X+3m161eF1AhLBUrRjTp3P9RWN
 qL4RllFyALGfImBNDwufq1hCUd7XjRz9Lg==
X-Google-Smtp-Source: AGRyM1t+S1OSK81glaAUc+K8w1IRyixd0xhtOD2nSAxmPDwkQlgJ+NxFACNCp2WXKxKsS0gnI3rb3Q==
X-Received: by 2002:a05:6102:5047:b0:34b:d9ef:bd26 with SMTP id
 by7-20020a056102504700b0034bd9efbd26mr3549670vsb.14.1656278433755; 
 Sun, 26 Jun 2022 14:20:33 -0700 (PDT)
Received: from crass-HP-ZBook-15-G2 ([37.218.244.251])
 by smtp.gmail.com with ESMTPSA id
 q192-20020a1f5cc9000000b00356d8a0fbb2sm1122804vkb.51.2022.06.26.14.20.32
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 26 Jun 2022 14:20:33 -0700 (PDT)
Date: Sun, 26 Jun 2022 16:20:28 -0500
From: Glenn Washburn <development@efficientek.com>
To: Maxim Fomin <maxim@fomin.one>
Cc: "grub-devel@gnu.org" <grub-devel@gnu.org>
Subject: Re: [PATCH v3 1/1] plainmount: Support plain encryption mode.
Message-ID: <20220626162028.4cec8a7a@crass-HP-ZBook-15-G2>
In-Reply-To: <f-FjdHBuLSYMIKzdca2JR7VzqFoH9G_KHPFSp79JXv1uMrvrXwTyMqjBdT1ojFdKgh961KOndbeF4HdMq7OwwH79EFnsLEf7usESC27oqZ4=@fomin.one>
References: <SoYjMzHStRHhg6kisVGaVuS2crh-D4eKOEv0hTJDMXqhCcYGbWeuYL6GdwEuCRbIQoIm-m-6ZCRv9j_KYJ205ly0h3W1Zx-MAvF0NmmgjUI=@fomin.one>
 <20220624195541.1bf8fd17@crass-HP-ZBook-15-G2>
 <f-FjdHBuLSYMIKzdca2JR7VzqFoH9G_KHPFSp79JXv1uMrvrXwTyMqjBdT1ojFdKgh961KOndbeF4HdMq7OwwH79EFnsLEf7usESC27oqZ4=@fomin.one>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 4.1.0 (GTK 3.24.34; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::e35;
 envelope-from=development@efficientek.com; helo=mail-vs1-xe35.google.com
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
X-List-Received-Date: Sun, 26 Jun 2022 21:20:38 -0000

On Sun, 26 Jun 2022 13:37:07 +0000
Maxim Fomin <maxim@fomin.one> wrote:

> ------- Original Message -------
> On Saturday, June 25th, 2022 at 12:55 AM, Glenn Washburn <development@efficientek.com> wrote:
> >
> > Hmm, I wasn't suggesting this be added. I hope you didn't think I was
> > suggesting this. What I was suggesting was that the block list syntax
> > already supported in GRUB for device paths be used, not creating a new
> > block list syntax just for this command. You shouldn't need to add any
> > new code for what I was suggesting.
> >
> > For instance, if you know that your plain mount volume is on device
> > (hd0) at offset 1M and have a keyfile at (hd1)/path/to/keyfile where
> > the key material is offset 35235 bytes into that file you would use:
> >
> > loopback cplain0 (hd0)2048+
> > plainmount -c ... -s ... -d (hd1)/path/to/keyfile -O 35235 (cplain0)
> >
> > If the keyfile data is on disk (hd1) at offset 16708 (16*1024 + 324),
> > then use:
> >
> > plainmount -c ... -s ... -d (hd1)32+ -O 324 (cplain0)
> >
> > or
> >
> > plainmount -c ... -s ... -d (hd1)+ -O 16708 (cplain0)
> >
> > Here the '+' is needed after (hd1) to turn it into a file because -d
> > should only take a file. It would be nice to have (hd1) be treated as
> > (hd1)+ when used as a file, but that would be a different patch.
> >
> > The drawback to what I'm suggesting is that you can't do "-d
> > (hd1)16K+". This could be something interesting to add to GRUB
> > blocklist syntax, but as a separate patch.
> >
> > I believe there's also a confusion here on the usage of blocklist
> > syntax. Blocklist syntax is about specifying a range of blocks, not an
> > offset or specific block number. So for instance, "(hd1)+16" means
> > blocks 0-15, a total of 8K bytes, so bytes past 8K are unreadable. On
> > the other hand, "(hd1)16+" means blocks 16 to end of device. I think the
> > latter is what you want.
> >
> 
> ...
> 
> > > +/ Read keyfile as a disk segment */
> > > +static grub_err_t
> > > +plainmount_configure_keydisk (grub_cryptodisk_t dev, char *keyfile, grub_uint8_t *key_data,
> > > + grub_size_t key_size, grub_size_t keyfile_offset)
> >
> >
> > I don't think this function should exist either. Using GRUB's already
> > existing blocklist syntax (see example above) and with -O for
> > specifying keyfile offset, we don't need this.
> >
> 
> ...
> 
> > > + / Configure keyfile/keydisk/password */
> > > + if (cargs.keyfile)
> > > + if (cargs.keyfile[0] == '/' ||
> > > + (grub_strchr (cargs.keyfile, ')') < grub_strrchr(cargs.keyfile,'/')))
> > > + err = plainmount_configure_keyfile (dev, cargs.keyfile, cargs.key_data,
> > > + cargs.key_size, cargs.keyfile_offset);
> > > + else
> > > + err = plainmount_configure_keydisk (dev, cargs.keyfile, cargs.key_data,
> > > + cargs.key_size, cargs.keyfile_offset);
> >
> >
> > We shouldn't support sending a device as a keyfile and only support
> > files. As noted above, if the keyfile data is only accessibly via some
> > blocks on a disk device, then use the builtin blocklist syntax
> > potentially with the -O keyfile offset.
> >
> >
> > Glenn
> 
> I don't quite understand this. Irrespective of how device argument is sent (and syntax used),
> processing device blocks in 'configure_keyfile()' differes from processing a file. I tested

This isn't making sense to me. The function
plainmount_configure_keyfile(), which I presume you are referring to
above, uses grub_file_open(), so it expects a file-type argument (which
is a (dev)/path/to/file path or (dev)N+M blocklist). How does this
differ from processing a file?

> grub_file_open() on a loopback device and it does not work. It makes sense, because neither
> '(hdx,gpty)NNN+' nor a loopback node on top of it is a file. So, I think that supporting

Yes, grub_file_open() does not open raw devices (although I think it
should). However, you also seem to say that '(hdx,gpty)NNN+' is not a
file, which I take to mean that it can not be opened by
grub_file_open(). But look at the source for grub_file_open() in
grub-core/kern/file.c (search for the comment with the word
"blocklist"). There you will find that grub_file_open does open
blocklists, so blocklists can be used where file paths are used.

> blocks on disk requires some additional code in 'configure_keyfile()'. Perhaps you mean moving
> 'configure_keydisk()' code inside 'plainmount_configure_keyfile()' and removing it definition?

Nope, I'm saying to get rid of plainmount_configure_keydisk()
completely. I haven't precisely tested this case, so I'm not 100%
certain of the above, but I'm over 90% certain that its true.

For instance, note that the cat command uses grub_file_open() and the
following works: cat (dev)+1.

Glenn

> Or I am missing something?
> 
> Best regards,
> Maxim Fomin

