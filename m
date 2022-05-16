Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nqiJj-0000lv-4n
	for mharc-grub-devel@gnu.org; Mon, 16 May 2022 17:31:51 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:38314)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1nqiJh-0000kF-C8
 for grub-devel@gnu.org; Mon, 16 May 2022 17:31:49 -0400
Received: from mail-vs1-xe35.google.com ([2607:f8b0:4864:20::e35]:37484)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1nqiJf-00052D-5A
 for grub-devel@gnu.org; Mon, 16 May 2022 17:31:49 -0400
Received: by mail-vs1-xe35.google.com with SMTP id t85so16901814vst.4
 for <grub-devel@gnu.org>; Mon, 16 May 2022 14:31:46 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=date:from:to:cc:subject:message-id:in-reply-to:references:reply-to
 :mime-version:content-transfer-encoding;
 bh=DyYiebHNQQaFifWFyhhuTc5x85DuFNUpTyZ2SFtoT1o=;
 b=pgNUUVjJfemGjSm3eQtCHZ8975qdS5gSJ5zbfnVHlwy/tLWZZvj55VVzUII90qdr6R
 aNH/5ZP+lL76Wj40UkH6ZNrtO26igucUxrI1VLx4zU9zyBGHE/IAN+mSjMDTZTX/3H+A
 XYKyI7GwmuUk7I2SNwL5gYmNR8O6b5x1uhVlRJ90a0t3ea9WkwjbsxM1tTaGiXY1AI8l
 cCu8WxNWQ3YQVciUhALfw6UAgbfIbIS2KKTEiltQnN0IObkxh0N+nXLeRfW8V3ZdPhJU
 BudCeaILZmHkdW0lNFF4Q0b/DID3acTs08dZ/YCJ/mYCO6oowR8+Wvx00MPlpyJ0jnpY
 74kQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:date:from:to:cc:subject:message-id:in-reply-to
 :references:reply-to:mime-version:content-transfer-encoding;
 bh=DyYiebHNQQaFifWFyhhuTc5x85DuFNUpTyZ2SFtoT1o=;
 b=jhBohQHVF6v7Y1KWQv8pRbps+oWT+NFua0bHxkNxi/mOWpKiNU7V52pWHft/npQJXC
 djdFRjZBlJrSxIFIwbC0o/3fXuVe7aXoIurcpQH7SwQmrCETBCZP3nltCb26o1NGIqsT
 MWBlLytpSQTY8Mx5iStxK6fIi4SAbu1r4UYwU4PlnqkZZQL6imXe0wMsjuFAXT4AOzqf
 ZLS9JBxx5zNoYbz6dvmniaGPdg0qhELSaj0XX638G8jBOoYVr4YvkB1byKC0/6vWeVrY
 MpjURQ6EWUyrDYMmR0L6OeWWtSq15U8oxkJ9R+AGW4xBEiX/xA7UPyCIT6lGXRgi8YC9
 V01g==
X-Gm-Message-State: AOAM530QJA9b8Q+NdrSk2zlfmnwK/BJnu4N1Y3aTdtmeVfddVwqu9o7O
 xB3EiaZBTWru90TiT9v1IXnugvFl+IHrCoWP
X-Google-Smtp-Source: ABdhPJzLoZLbERBLLWQty+S5fFh3TjqsC88FDW+92a2nnzwftkRTbHhG2PKwpYiz1neiWPdfkmcBkA==
X-Received: by 2002:a67:c483:0:b0:32c:eb10:8cfd with SMTP id
 d3-20020a67c483000000b0032ceb108cfdmr7214112vsk.31.1652736705664; 
 Mon, 16 May 2022 14:31:45 -0700 (PDT)
Received: from crass-HP-ZBook-15-G2 ([37.218.244.249])
 by smtp.gmail.com with ESMTPSA id
 a1-20020ab00801000000b00368b094a3b2sm508540uaf.14.2022.05.16.14.31.43
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 16 May 2022 14:31:45 -0700 (PDT)
Date: Mon, 16 May 2022 16:31:37 -0500
From: Glenn Washburn <development@efficientek.com>
To: Patrick Steinhardt <ps@pks.im>
Cc: grub-devel@gnu.org, Daniel Kiper <dkiper@net-space.pl>, Denis 'GNUtoo'
 Carikli <GNUtoo@cyberdimension.org>, John Lane <john@lane.uk.net>
Subject: Re: [PATCH 2/3] cryptodisk: Add --header option to cryptomount to
 support detached headers
Message-ID: <20220516163137.16b95d39@crass-HP-ZBook-15-G2>
In-Reply-To: <YoJwFe0NbuJ6+7bc@xps>
References: <cover.1652242759.git.development@efficientek.com>
 <bf9594e9100192b9a436b7afc60284aa724ee9f5.1652242759.git.development@efficientek.com>
 <YoEusxPz5/YUzLtQ@xps>
 <20220516092639.01aa7ce1@crass-HP-ZBook-15-G2>
 <YoJwFe0NbuJ6+7bc@xps>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 3.18.0 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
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
X-List-Received-Date: Mon, 16 May 2022 21:31:50 -0000

On Mon, 16 May 2022 17:39:01 +0200
Patrick Steinhardt <ps@pks.im> wrote:

> On Mon, May 16, 2022 at 09:26:39AM -0500, Glenn Washburn wrote:
> > On Sun, 15 May 2022 18:47:47 +0200
> > Patrick Steinhardt <ps@pks.im> wrote:
> > 
> > > On Tue, May 10, 2022 at 11:53:08PM -0500, Glenn Washburn wrote:
> [snip]
> > > > +      source->read_hook = cryptodisk_read_hook;
> > > > +      source->read_hook_data = (void *) &read_hook_data;
> > > > +    }
> > > > +
> > > >    FOR_CRYPTODISK_DEVS (cr)
> > > >    {
> > > >      dev = cr->scan (source, cargs);
> > > > @@ -1058,6 +1107,11 @@ grub_cryptodisk_scan_device_real (const char *name,
> > > >    dev = NULL;
> > > >  
> > > >   cleanup:
> > > > +  if (read_hook_data.prev_read_hook != NULL)
> > > > +    {
> > > > +      source->read_hook = read_hook_data.prev_read_hook;
> > > > +      source->read_hook_data = read_hook_data.prev_read_hook_data;
> > > > +    }
> > > 
> > > So let me check whether I get this right. We're iterating through all cryptodev
> > > devices of the current source disk. In case we are told to use a detached header
> > > we now just set a read callback function that replaces whatever we did read with
> > > the contents of the detached header. I think that this code could definitely use
> > > some comments to explain what the idea behind this is to clarify it a bit for
> > > future readers.
> > 
> > Yes, in my words, I'd say: we're iterating through the registered
> > cryptodisk device backends, checking if a certain source disk can be
> > opened by that backend (ie scan returns non-NULL). If we've been given
> > a detached header to use, we set a read hook, which will redirect any
> > reads on the source disk to a read from the header file at the same
> > offset as it would've been to the source disk. Its an artifact of the
> > disk read hook mechanism that the source disk will be read from and
> > then the read data will be overwritten by the read hook with the read
> > data from the header file. I'm not sure this need be documented. Do you
> > think so?
> 
> It would likely help reading the code when you ain't got the original
> context of the commit.

Ok, I'll add this in.

> > I agree some comments would be good. Where would've you liked to see
> > comments when you were reading this and what do you think would be
> > helpful? Since I'm removing the prev_read_data code, no need to comment
> > that. I'm thinking above the cryptodisk_read_hook definition with
> > something like: "This read hook is used read a detached header file of
> > a cryptodisk device instead of reading the header from the device.
> > Currently, it can only be used when the header is located at the start
> > of the volume, as is the case for LUKS1 and LUKS2, but not GELI."
> 
> What took me longest to figure out was the lifetime of the hook. I was
> confused that it wasn't unset after we return, which is fine in case we
> know that the caller would destroy the disk anyway. But it's not
> obvious, and for code hygiene I'd in fact change that assumption so that
> any future changes don't break that assumption.

Yep, I agree.

> Furthermore, I was confused at first that the hook is invoked multiple
> times and how that can in fact work. Until I realized that it is fine
> for the hook to be called as many times as we want to, as long as every
> single read really only reads in the area where we expect the header to
> be.

Correct. The LUKS detached header implementation doesn't care or even
know that its using a detached header (ie. nothing about the detached
header file indicates its a detached header as opposed to a normal
volume). If there are other cryptodisk backends where a detached header
is differently formatted, this transparent approach will not work.

> I think this loop here would also be the best location to document on a
> comparatively high level what the hook does, what the basic assumption
> is, and how the called functions are impacted. If we continue to not
> reset the hook, then we should also document why so that the reader
> doesn't have to figure it out by themself.

By "this loop", I think you mean the cryptodisk dev loop. I think it
makes more sense to document this when setting the hook above the loop
in the if statement. Does that sound alright?

> > > It took me some thinking, but ultimately this does seem to do the right thing.
> > > And as you said, it's nice in that the actual backends don't need any changes at
> > > all.
> > > 
> > > It seems to me like we're not unsetting the hook on the source disk after this
> > > function return though. We do conditionally restore the previous read hook, but
> > > in case there was none we don't do anything. It's likely not a good idea to leak
> > > the hook to outside callers given that the disk will now essentially be backed
> > > by the file.
> > 
> > Yes, this is an inconsistency. I didn't unset the hook because the
> > source disk is closed right away in both callers of
> > grub_cryptodisk_scan_device_real. But then it doesn't make sense to do
> > the prev_read_hook because the disk has just been opened (if we assume
> > that opening a disk doesn't set any hooks). So I'm removing that code.
> > 
> > Glenn
> 
> Fair enough. As stated above, this is not at all obvious though when
> only reading this function. So I'd either just unset it so that the
> reader is satisfied and not left wondering why we don't. Or explain why
> we don't need to reset it.
>
> Personally, I'd lean towards just resetting the hook because it feels
> tidier to me. Even if the caller changes we wouldn't leak the hook in
> any way.

Agreed. Thanks for the feedback. I'll incorporate this in the next
version.

Glenn

