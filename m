Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nNlIm-0005ZT-Jb
	for mharc-grub-devel@gnu.org; Fri, 25 Feb 2022 19:51:12 -0500
Received: from eggs.gnu.org ([209.51.188.92]:45334)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1nNlIk-0005YF-FS
 for grub-devel@gnu.org; Fri, 25 Feb 2022 19:51:11 -0500
Received: from [2607:f8b0:4864:20::52d] (port=42917
 helo=mail-pg1-x52d.google.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1nNlIh-0003eA-Lv
 for grub-devel@gnu.org; Fri, 25 Feb 2022 19:51:10 -0500
Received: by mail-pg1-x52d.google.com with SMTP id o8so6061218pgf.9
 for <grub-devel@gnu.org>; Fri, 25 Feb 2022 16:51:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=date:from:to:cc:subject:message-id:in-reply-to:references:reply-to
 :mime-version:content-transfer-encoding;
 bh=YKecIg9s8HiC/aCHUecW2Xbem/oM0zd4jLkgFUxXeIg=;
 b=hiees7eGz4f5nuZMY/A3cb6RBmwwsnA++y96mLJGHjHWGdcoyTelwjHpuL0qhpsGTN
 VO2lgT3pFuFh1eKWfFs+JkROBt9iX3hitfAh/UWi0vTL55KujKZ+qYIwQ6iTYkt/Afjl
 Ii/1j7v/pFgArXiKBwKiqIoISmtLrcFt92rWzZWSSR3z7Q/v4RO+g3SEomMCoyTnupbE
 Ib4C/mLoPd70QVcDE8/8iUBJzYo2W4i27JPZwBzEG6CsvMy2k/5LzWWGlYvKsdZZEK7s
 T83ZedeLvi49TgAXT5qU8tBh+rzrQYaA8EqmBMZHvvHFFHvIJLljkG7RGSU8CtNm74ht
 7AJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:date:from:to:cc:subject:message-id:in-reply-to
 :references:reply-to:mime-version:content-transfer-encoding;
 bh=YKecIg9s8HiC/aCHUecW2Xbem/oM0zd4jLkgFUxXeIg=;
 b=raIr3Eus+SJ0nJ2eVwm5qWa0OQC3pAl9D8HnkLJqVS4B+L6sBvpdMJlvrWib2rx3CG
 s7js8GG4afe2B3FfeJmdU6c8t2arEFacerraEJ8svybz/Gi7m7/VSmwXCLHXi7Ar3oq4
 G79iKaMaFUnlcyjGo/dqt+ivIaWBeElCP1YmjipBdvJ1wwRpzGF6PneTslUCDF+mph26
 QgwSdWb62XYsmKU5draqzfMaJek2sdzoVOwgavobpEWiBYyqY0qe4ppBaMaJYH99HQwF
 9wRIhwqIaaNye5P/eD4G6UCLElM9DOALfE+8ACAZzzSBqeReLMpg485WA0vRaTQE9ypn
 7lKw==
X-Gm-Message-State: AOAM532akERsZeaqphkRNOdesBdc9huCeEC+IqtLhxGVYMgySk8ahval
 3fKYaDuEFTcj20QfdNIEO/G9kw==
X-Google-Smtp-Source: ABdhPJyf5mw+EjI2a8bQRP1hiHe6PLpmXVSow1ONKXVSPEPBCzaVvzoqTuK0oOxxOZwwdFmAVBMxVQ==
X-Received: by 2002:a05:6a00:1ad0:b0:4a8:2462:ba0a with SMTP id
 f16-20020a056a001ad000b004a82462ba0amr10367144pfv.75.1645836665056; 
 Fri, 25 Feb 2022 16:51:05 -0800 (PST)
Received: from crass-HP-ZBook-15-G2 (garza.riseup.net. [198.252.153.109])
 by smtp.gmail.com with ESMTPSA id
 u5-20020a056a00158500b004f0f12b320asm4968196pfk.6.2022.02.25.16.50.57
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 25 Feb 2022 16:51:04 -0800 (PST)
Date: Fri, 25 Feb 2022 18:50:48 -0600
From: Glenn Washburn <development@efficientek.com>
To: James Bottomley <jejb@linux.ibm.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>,
 thomas.lendacky@amd.com, ashish.kalra@amd.com, brijesh.singh@amd.com,
 david.kaplan@amd.com, jon.grimm@amd.com, tobin@ibm.com, frankeh@us.ibm.com,
 Dr David Alan Gilbert <dgilbert@redhat.com>, dovmurik@linux.vnet.ibm.com,
 Dov.Murik1@il.ibm.com, Javier Martinez Canillas <javierm@redhat.com>,
 GNUtoo@cyberdimension.org, ps@pks.im, Daniel Kiper <dkiper@net-space.pl>
Subject: Re: [PATCH v4 1/2] cryptodisk: add OS provided secret support
Message-ID: <20220225185048.332ec7e9@crass-HP-ZBook-15-G2>
In-Reply-To: <fc8e227344205edf38a33c4dadafef169beebeae.camel@linux.ibm.com>
References: <20220207152944.27183-1-jejb@linux.ibm.com>
 <20220207152944.27183-2-jejb@linux.ibm.com>
 <20220214161812.5677138c@crass-HP-ZBook-15-G2>
 <fc8e227344205edf38a33c4dadafef169beebeae.camel@linux.ibm.com>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 3.18.0 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Host-Lookup-Failed: Reverse DNS lookup failed for 2607:f8b0:4864:20::52d
 (failed)
Received-SPF: pass client-ip=2607:f8b0:4864:20::52d;
 envelope-from=development@efficientek.com; helo=mail-pg1-x52d.google.com
X-Spam_score_int: -4
X-Spam_score: -0.5
X-Spam_bar: /
X-Spam_report: (-0.5 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, PDS_HP_HELO_NORDNS=0.659, RCVD_IN_DNSWL_NONE=-0.0001,
 RDNS_NONE=0.793, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=no autolearn_force=no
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
X-List-Received-Date: Sat, 26 Feb 2022 00:51:11 -0000

Finally getting back to this...

On Thu, 17 Feb 2022 17:18:47 -0500
James Bottomley <jejb@linux.ibm.com> wrote:

> On Mon, 2022-02-14 at 16:18 -0600, Glenn Washburn wrote:
> > On Mon,  7 Feb 2022 10:29:43 -0500
> > James Bottomley <jejb@linux.ibm.com> wrote:
> > 
> > > Make use of the new OS provided secrets API so that if the new '-s'
> > > option is passed in we try to extract the secret from the API
> > > rather than prompting for it.
> > > 
> > > The primary consumer of this is AMD SEV, which has been programmed
> > > to provide an injectable secret to the encrypted virtual
> > > machine.  OVMF provides the secret area and passes it into the EFI
> > > Configuration Tables.  The grub EFI layer pulls the secret out and
> > > primes the secrets API with it.  The upshot of all of this is that
> > > a SEV protected VM can do an encrypted boot with a protected boot
> > > secret.
> > 
> > I think I prefer the key protector framework proposed in the first
> > patch of Hernan Gatta's Automatic TPM Disk Unlock lock series. It
> > feels like a more generic mechanism (though admittedly very similar
> > to yours) because its not tied to cryptodisk.
> 
> It's not really an either/or, though is it?  It looks to me like one
> can trivially evolve into the other.

Yep, this patch can easily become essentially what the key protector
framework is. I make the comparison because (1) its pending so it seems
likely that this would be modified soon, (2) I like that the key
protectors framework is in its own file as opposed to put in with
cryptodisk (though this patch is smaller so makes less sense as a
separate file), and (3) I find it aestetically unpleasing to add this
patch and then turn around and take it out and put it somewhere else.
But yes, it can be done.

> >  I'm not sure where we'd want to use the secrets/protectors framework
> > outside of cryptodisk, but it seems like it could be useful. The
> > advantage of this patch is that it allows for the clearing of key
> > data from memory.
> 
> So if you evolve one into the other the put API would naturally remain
> even if the tpm2 protector didn't want it.

Yep, we're on the same page here.

> > I don't think we should have both a secrets and a key protectors
> > framework, as its seems they are aiming to accomplish basically the
> > same thing.
> 
> Well, I don't think we would either.  Looking at the protectors API, it
> would become an incremental patch to this.  Where I come from, this is
> how we do API development: you merge an implementation and an API
> that's as minimal as possible.  You try to make sure the API can be
> extended if necessary, but you don't extend it yourself until another
> implementation comes along that needs the extension.  This way you
> don't need to bikeshed about future implementations because the perfect
> is the enemy of the good.

Yep, agreed. Both patches provide minimal APIs for the feature sets
they are introducing, as it should be. Aside from name changes, I'm not
criticizing your API (which to be clear I'm meaning the function
signatures). So I'm not seeing the above as relevant here.

I suspect that the core of your issue is that I was too general in my
comments above giving the impression that I'm rejecting this patch
without a clear path towards making it acceptable. To be more specific,
I liked that the key protectors patch was separated from cryptodisk
both in naming and in a separate file. I've since reconsidered the
separate file, which also doesn't make as much sense for this patch
because its small. I forgot to mention it before, but I was also
thinking that the function names could have a grub_secret_ prefix
instead of grub_cryptodisk_.

I think another issue, in which I've been on your side of the table of,
is determining which suggestions or dislikes are deal breakers. In the
abcense of clear communication on what's a deal breaker it can seem
like all are deal breakers. Me registering a complaint about something
doesn't necessarily mean I think it can't be accepted as is. However,
as a reviewer I feel it is my duty to list everything I have a problem
with. Ideally it should be very clear, but sometimes its hard to pin
point how a patch might be changed to be better. And if you want more
clarity (eg. on the specifics of a displike or how much of a deal
breaker something is) asking never hurts.

As for perfect being the enemy of the good, that's only if one forego's
the good in hand for an unattainable perfect. Good should just be an
iteration toward perfect. Perfect is the north star that provides
guidance on what is good. So I'm noting where its not perfect or at
least can be better (according to me). That doesn't mean if its not
perfect it can't be committed. But if we can make changes to make good
better now, then I think we should do that.

Also, I don't believe I'm bikeshedding about future implementations
here unless you consider the TPM unlock patch series the future. I'm
commenting on the relative difference in two patch series that are
looking to get included right now. So this isn't some hypothetical
situation.

Also, some of my comments may seem minor, trivial, or nit-picking. And
I'd agree with that for somethings, and I think that's okay as long as
we don't let the trivial be the enemy of the good. If we can get a
better patch series committed, I think thats good. 

> > The name "secrets" seems a bit more generic than "protectors"
> > because, as in this case, the secret is not protected. There is
> > something I don't like about the word "secrets", but I don't have a
> > better suggestion, so this might be what sticks. One thing going for
> > "secrets" over "protectors", is that the cryptomount option "-s"
> > works better than "-p" for protectors because that's already taken by
> > the password option.
> [...]
> 
> > +  else if (state[4].set)	/* secret module */
> > > +    {
> > > +      grub_err_t rc;
> > > +
> > > +      if (argc < 1)
> > > +	return grub_error (GRUB_ERR_BAD_ARGUMENT, "secret module must
> > > be specified");
> > > +#ifndef GRUB_UTIL
> > > +      grub_dl_load (args[0]);
> > > +#endif
> > > +      se = grub_named_list_find (GRUB_AS_NAMED_LIST
> > > (secret_providers), args[0]);
> > > +      if (se == NULL)
> > > +	return grub_error (GRUB_ERR_INVALID_COMMAND, "No secret
> > > provider is found");

I didn't mention the first time, but I also like the idea of having an
inline function grub_secrets_find_provider which does the above 3 lines
(maybe 6). The one drawback I see is an extra branch to check the
functions return and return if error. Not a deal breaker.

> > > +
> > > +      rc = se->get (args[1], &cargs.key_data);
> > > +      if (rc)
> > > +	return rc;
> > > +      cargs.key_len = grub_strlen((char *) cargs.key_data);
> > 
> > It seems better to me to send a pointer to cargs.key_len to se->get()
> > because it already knows the length without having to do a strlen.
> > And this will allow NULLs in the key data.
> 
> The original implementation was based on the grub password limitations
> in that it had to be a zero terminated ASCII string.  While the zero
> termination could now be relaxed, the ASCII requirement remains,
> because the LUKS tools don't like passphrases with NULLS in them.  It
> does simplify the code to pass the length pointer into the get API, so
> I'll do that.
> 
> [...]
> > > @@ -1385,7 +1437,7 @@ GRUB_MOD_INIT (cryptodisk)
> > >  {
> > >    grub_disk_dev_register (&grub_cryptodisk_dev);
> > >    cmd = grub_register_extcmd ("cryptomount", grub_cmd_cryptomount,
> > > 0,
> > > -			      N_("[-p password] <SOURCE|-u UUID|-a|-
> > > b>"),
> > > +			      N_("[-p password] <SOURCE|-u UUID|-a|-b|-
> > > s MOD [ID]>"),
> > 
> > Seems like this should be:
> >  "[-p password|-s MOD [ID]] <SOURCE|-u UUID|-a|-b"
> 
> Yes, that's effectively what the implementation turned out to be, I
> just forgot to update the description string.
> 
> > diff --git a/include/grub/cryptodisk.h b/include/grub/cryptodisk.h
> > > index c6524c9ea..60249f1fc 100644
> > > --- a/include/grub/cryptodisk.h
> > > +++ b/include/grub/cryptodisk.h
> > > @@ -183,4 +183,18 @@ grub_util_get_geli_uuid (const char *dev);
> > >  grub_cryptodisk_t grub_cryptodisk_get_by_uuid (const char *uuid);
> > >  grub_cryptodisk_t grub_cryptodisk_get_by_source_disk (grub_disk_t
> > > disk);
> > >  
> > > +struct grub_secret_entry {
> > 
> > s/grub_secret_entry/grub_secret_provider/
> 
> OK
> 
> > > +  /* as named list */
> > > +  struct grub_secret_entry *next;
> > > +  struct grub_secret_entry **prev;
> > > +  const char *name;
> > > +
> > > +  /* additional entries */
> > > +  grub_err_t (*get) (const char *arg, grub_uint8_t **secret);
> > 
> > I like having this first arg to pass some data to the secret
> > provider. I'm guessing this is to accomodate a keyfiles secrets
> > provider. It seems like it could also be used to differentiate
> > between different elements using the same secrets provider.
> > Hypotheticaly say one had a USB device with a bunch of key slots, a
> > numerical value could be passed to choose which slot to use. In light
> > of that, perhaps the arg should be a void *, to be more generic.
> 
> It's always going to be a pointer into the command line arguments, so
> the type char * is the correct one for that.  It could become char
> **arg and be passed &arg[1] so the provider could take multiple
> optional arguments, but since the first implementation doesn't consume
> this, I think that should be for future users to sort out.

I was saying this in the context of having a secret api that was less
tied to cryptodisk. We can change it down the road fairly easily if it
ever comes to that.

> > > +  grub_err_t (*put) (const char *arg, int have_it, grub_uint8_t
> > > **secret);
> > 
> > I don't really like the names get and put. Something more descriptive
> > would be nice. I like "recover_key" or perhaps "recover_secret" for
> > "get", and "dispose" or "release" for "put". I'm open to other names
> > also.
> 
> get_secret; release_secret?

This seems reasonable.

Glenn

