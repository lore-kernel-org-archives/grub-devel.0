Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mXSlJ-0006eX-8Q
	for mharc-grub-devel@gnu.org; Mon, 04 Oct 2021 14:32:29 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:54652)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1mXSlI-0006ci-0J
 for grub-devel@gnu.org; Mon, 04 Oct 2021 14:32:28 -0400
Received: from mail-qt1-x836.google.com ([2607:f8b0:4864:20::836]:38525)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1mXSlF-0008Kv-Rk
 for grub-devel@gnu.org; Mon, 04 Oct 2021 14:32:27 -0400
Received: by mail-qt1-x836.google.com with SMTP id d8so6621882qtd.5
 for <grub-devel@gnu.org>; Mon, 04 Oct 2021 11:32:25 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=date:from:to:cc:subject:message-id:in-reply-to:references:reply-to
 :mime-version:content-transfer-encoding;
 bh=jfortwMxPu7sWSNhy29+xw4bVIzusLLbcX52QmstnkE=;
 b=3DsOHFfy0L6FA/9nUtJzJ0r0ZoHBswXQ4MWjyURpX5E/arVAdjD3WlAhLQxu+u3Yym
 aZaFnyUvaOFr+VWLDdyhIveAAZRdy0I02iOMJd5dMR7IvML/gVI2PC9EIs/+LQ9i5gzQ
 WkxFhZpO7c+wxVAai17mrKKlwA9jYyiO/5aTAMonKO6THlpne4KVepdLuEK7EkL1MnM0
 5HPCigPAFbBTOUDlIBSIHfF/YaXqBKMYcwRH1olcdIEYzxfebihQAJw3SJElb3ihIBKX
 lNjc/tjTPJFWcv2acKQmdYgW2lNN+u3NQZERNTnO61wRfRBOQI+8Q/OBehlrZUt2PDm9
 HSPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:date:from:to:cc:subject:message-id:in-reply-to
 :references:reply-to:mime-version:content-transfer-encoding;
 bh=jfortwMxPu7sWSNhy29+xw4bVIzusLLbcX52QmstnkE=;
 b=SQgFYXaYOdXt2aCJNjjadGVMyN8uCGvEq1q0Ow+I6h6zjo3P+Gs17rlMDgMijrKq7V
 8XDxFxlDvcitp546tQqRp+zrzJc/mSyrkKbxU9MXElRjFJ8jKIWshJT53koSrOu4lUYD
 K2dGznRnEjQaYvhttvLV5TbzULu0v17/95wEqztINCQFowOIVmMmdku4yhGrzoYdXHWn
 L5Hr0TJC/nugaTPVlsC3kz5bDvvJjE6IQ737JVV4lNFICbV6qFJ2deIHDYUa5WqGkq6S
 dvUy0wJnWbsurpqLytjx6pFb+Z0251vBvyR2oZafMEmJH3vgScQ5fTYh6H8KhiOY3K4L
 225A==
X-Gm-Message-State: AOAM5314FMfHCxb3xknH+0J7dTpVMbwkwKK5alGIQ4n4EDBqCYGuSp5r
 hUTN8oegDGEQI+Guenp0cX8dGULD8jaxkA==
X-Google-Smtp-Source: ABdhPJy+UNAqv2P9EOTsXULAfmnsjtOvEnCiVFRpA/zyd99TY4OocYqQQDuD0ODb1TS9zusd/mOexA==
X-Received: by 2002:ac8:4089:: with SMTP id p9mr14755404qtl.363.1633372344264; 
 Mon, 04 Oct 2021 11:32:24 -0700 (PDT)
Received: from crass-HP-ZBook-15-G2 ([37.218.244.251])
 by smtp.gmail.com with ESMTPSA id u10sm9107069qkp.58.2021.10.04.11.32.23
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 04 Oct 2021 11:32:23 -0700 (PDT)
Date: Mon, 4 Oct 2021 13:32:18 -0500
From: Glenn Washburn <development@efficientek.com>
To: Patrick Steinhardt <ps@pks.im>
Cc: grub-devel@gnu.org, Daniel Kiper <daniel.kiper@oracle.com>
Subject: Re: [PATCH 3/3] cryptodisk: Move global variables into
 grub_cryptomount_args struct
Message-ID: <20211004133218.685b2929@crass-HP-ZBook-15-G2>
In-Reply-To: <YVrBeUI/yPIpRDHZ@ncase>
References: <cover.1629950544.git.development@efficientek.com>
 <f06dfae49b9f1038dc8685a53374d95382f452fa.1629950544.git.development@efficientek.com>
 <YS0dMlguPOgAqwwu@tanuki> <20210907023430.2eaff8a1@ubuntu>
 <YT3hySlyb+UI45HD@ncase> <20210913210515.5753cf48@ubuntu>
 <YVrBeUI/yPIpRDHZ@ncase>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 3.18.0 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::836;
 envelope-from=development@efficientek.com; helo=mail-qt1-x836.google.com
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
X-List-Received-Date: Mon, 04 Oct 2021 18:32:28 -0000

On Mon, 4 Oct 2021 10:55:21 +0200
Patrick Steinhardt <ps@pks.im> wrote:

> On Mon, Sep 13, 2021 at 09:05:15PM +0000, Glenn Washburn wrote:
> > On Sun, 12 Sep 2021 13:17:29 +0200
> > Patrick Steinhardt <ps@pks.im> wrote:
> > 
> > > On Tue, Sep 07, 2021 at 02:34:30AM +0000, Glenn Washburn wrote:
> > > > On Mon, 30 Aug 2021 20:02:26 +0200
> > > > Patrick Steinhardt <ps@pks.im> wrote:
> > > > 
> > > > > On Thu, Aug 26, 2021 at 12:08:52AM -0500, Glenn Washburn wrote:
> > > > > > Signed-off-by: Glenn Washburn <development@efficientek.com>
> > > > > > ---
> > > > > >  grub-core/disk/cryptodisk.c | 26 +++++++++-----------------
> > > > > >  include/grub/cryptodisk.h   |  3 +++
> > > > > >  2 files changed, 12 insertions(+), 17 deletions(-)
> > > > > > 
> > > > > > diff --git a/grub-core/disk/cryptodisk.c
> > > > > > b/grub-core/disk/cryptodisk.c index b6cf1835d..00a671a59 100644
> > > > > > --- a/grub-core/disk/cryptodisk.c
> > > > > > +++ b/grub-core/disk/cryptodisk.c
> > > > > > @@ -984,9 +984,6 @@ grub_util_cryptodisk_get_uuid (grub_disk_t disk)
> > > > > >  
> > > > > >  #endif
> > > > > >  
> > > > > > -static int check_boot, have_it;
> > > > > > -static char *search_uuid;
> > > > > > -
> > > > > >  static void
> > > > > >  cryptodisk_close (grub_cryptodisk_t dev)
> > > > > >  {
> > > > > > @@ -1014,7 +1011,7 @@ grub_cryptodisk_scan_device_real (const char
> > > > > > *name, 
> > > > > >    FOR_CRYPTODISK_DEVS (cr)
> > > > > >    {
> > > > > > -    dev = cr->scan (source, search_uuid, check_boot);
> > > > > > +    dev = cr->scan (source, cargs->search_uuid, cargs->check_boot);
> > > > > >      if (grub_errno)
> > > > > >        return grub_errno;
> > > > > >      if (!dev)
> > > > > > @@ -1051,7 +1048,7 @@ grub_cryptodisk_scan_device_real (const char
> > > > > > *name, 
> > > > > >      grub_cryptodisk_insert (dev, name, source);
> > > > > >  
> > > > > > -    have_it = 1;
> > > > > > +    cargs->found_uuid = 1;
> > > > > >  
> > > > > >      goto cleanup;
> > > > > >    }
> > > > > > @@ -1093,7 +1090,7 @@ grub_cryptodisk_cheat_mount (const char
> > > > > > *sourcedev, const char *cheat) 
> > > > > >    FOR_CRYPTODISK_DEVS (cr)
> > > > > >    {
> > > > > > -    dev = cr->scan (source, search_uuid, check_boot);
> > > > > > +    dev = cr->scan (source, NULL, 0);
> > > > > >      if (grub_errno)
> > > > > >        return grub_errno;
> > > > > >      if (!dev)
> > > > > > @@ -1137,7 +1134,7 @@ grub_cryptodisk_scan_device (const char *name,
> > > > > >    
> > > > > >    if (err)
> > > > > >      grub_print_error ();
> > > > > > -  return have_it && search_uuid ? 1 : 0;
> > > > > > +  return (cargs->found_uuid && cargs->search_uuid) ? 1 : 0;
> > > > > >  }
> > > > > >  
> > > > > >  static grub_err_t
> > > > > > @@ -1155,7 +1152,6 @@ grub_cmd_cryptomount (grub_extcmd_context_t
> > > > > > ctxt, int argc, char **args) cargs.key_len =
> > > > > > grub_strlen(state[3].arg); }
> > > > > >  
> > > > > > -  have_it = 0;
> > > > > >    if (state[0].set) /* uuid */
> > > > > >      {
> > > > > >        grub_cryptodisk_t dev;
> > > > > > @@ -1168,21 +1164,18 @@ grub_cmd_cryptomount (grub_extcmd_context_t
> > > > > > ctxt, int argc, char **args) return GRUB_ERR_NONE;
> > > > > >  	}
> > > > > >  
> > > > > > -      check_boot = state[2].set;
> > > > > > -      search_uuid = args[0];
> > > > > > +      cargs.check_boot = state[2].set;
> > > > > > +      cargs.search_uuid = args[0];
> > > > > >        grub_device_iterate (&grub_cryptodisk_scan_device, &cargs);
> > > > > > -      search_uuid = NULL;
> > > > > >  
> > > > > > -      if (!have_it)
> > > > > > +      if (!cargs.found_uuid)
> > > > > >  	return grub_error (GRUB_ERR_BAD_ARGUMENT, "no such
> > > > > > cryptodisk found"); return GRUB_ERR_NONE;
> > > > > >      }
> > > > > >    else if (state[1].set || (argc == 0 && state[2].set)) /* -a|-b */
> > > > > >      {
> > > > > > -      search_uuid = NULL;
> > > > > > -      check_boot = state[2].set;
> > > > > > +      cargs.check_boot = state[2].set;
> > > > > >        grub_device_iterate (&grub_cryptodisk_scan_device, &cargs);
> > > > > > -      search_uuid = NULL;
> > > > > >        return GRUB_ERR_NONE;
> > > > > >      }
> > > > > >    else
> > > > > > @@ -1194,8 +1187,7 @@ grub_cmd_cryptomount (grub_extcmd_context_t
> > > > > > ctxt, int argc, char **args) char *disklast = NULL;
> > > > > >        grub_size_t len;
> > > > > >  
> > > > > > -      search_uuid = NULL;
> > > > > > -      check_boot = state[2].set;
> > > > > > +      cargs.check_boot = state[2].set;
> > > > > >        diskname = args[0];
> > > > > >        len = grub_strlen (diskname);
> > > > > >        if (len && diskname[0] == '(' && diskname[len - 1] == ')')
> > > > > > diff --git a/include/grub/cryptodisk.h b/include/grub/cryptodisk.h
> > > > > > index 1070140d9..11062f43a 100644
> > > > > > --- a/include/grub/cryptodisk.h
> > > > > > +++ b/include/grub/cryptodisk.h
> > > > > > @@ -69,6 +69,9 @@ typedef gcry_err_code_t
> > > > > >  
> > > > > >  struct grub_cryptomount_args
> > > > > >  {
> > > > > > +  grub_uint32_t check_boot : 1;
> > > > > > +  grub_uint32_t found_uuid : 1;
> > > > > > +  char *search_uuid;
> > > > > >    grub_uint8_t *key_data;
> > > > > >    grub_size_t key_len;
> > > > > >  };
> > > > > 
> > > > > Aren't these parameters in a different scope than the key data? These
> > > > > are only used for device discovery via `scan()`, while the other ones
> > > > > are for decrypting the key. Do we want to split those up into two
> > > > > different structs?
> > > > 
> > > > This struct is meant to be used for any data passed to the crypto
> > > > backend from cryptomount. All of those members are affected by
> > > > cryptomount options. So this struct isn't about anything in particular,
> > > > just a common set of data passed to the crypto backends via
> > > > cryptomount. So I don't think two structs would improve anything here.
> > > > Am I missing something?
> > > > 
> > > > Glenn
> > > 
> > > I'm mostly wondering about lifetimes of these parameters. They are used
> > > in different phases of the cryptomount: some are used only at the time
> > > of discovery, while others are used at decryption time, where it's not
> > > immediately clear which parameters are used when without having a look
> > > at the cryptodisk implementations. That's why I was thinking it might
> > > make more sense to split them up by those phases such that this becomes
> > > explicit.
> > > 
> > > Patrick
> > 
> > Okay, I think I see what you're saying. Essentially, as someone wanting
> > to write a new crypto-backend, when I'm writing by scan function, how
> > do I know what fields in the cargs struct are valid (have been
> > assigned)? The answer would be to check if they are not NULL, and
> > otherwise they're available. I don't really see an issue.
> > 
> > Would your objection be alleviated by having cargs be redefined like so:
> > 
> > struct grub_cryptomount_args
> > {
> >   struct {
> >     grub_uint32_t check_boot : 1;
> >     char *search_uuid;
> >   } scan;
> >   struct {
> >     grub_uint8_t *key_data;
> >     grub_size_t key_len;
> >   } recover_key;
> >   struct {
> >     ...
> >   } common;
> > };
> > 
> > Then in scan you know you can only use scan and common structs. I have
> > a common because the detached header changes will be such that scan and
> > recover_key need to be provided with detached header.  I think this way
> > is more than is needed at the present moment. If I'm still not getting
> > it, can you be a little more concrete in what is problematic and how
> > you think it could be changed to be better?
> > 
> > Glenn
> 
> Sorry, took me quite some time to get to this. I like your proposed
> approach, and if we sprinkle in some comments about when those structs
> should be used then I think it would be easy enough to understand. It
> does raise the question whether we should instead define
> `grub_cryptomount_args_common` and then embed it in
> `grub_cryptomount_args_{scan,recover_key}` structs such that it is
> impossible to use args in the wrong phase (e.g. `recover_key` args
> during scan). But I feels a bit like bikeshedding, so please feel free
> to go with your preferred style.
> 
> Patrick

