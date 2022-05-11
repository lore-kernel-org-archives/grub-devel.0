Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nodSK-00053j-Qu
	for mharc-grub-devel@gnu.org; Tue, 10 May 2022 23:56:08 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:58980)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1nodSJ-00053T-KM
 for grub-devel@gnu.org; Tue, 10 May 2022 23:56:07 -0400
Received: from mail-vs1-xe2d.google.com ([2607:f8b0:4864:20::e2d]:35328)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1nodSE-0006cH-2J
 for grub-devel@gnu.org; Tue, 10 May 2022 23:56:05 -0400
Received: by mail-vs1-xe2d.google.com with SMTP id d22so762503vsf.2
 for <grub-devel@gnu.org>; Tue, 10 May 2022 20:56:01 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=date:from:to:cc:subject:message-id:in-reply-to:references:reply-to
 :mime-version:content-transfer-encoding;
 bh=yv+htlS1FZWoBxZbqZU8fKu3BBK81EIQLdV6gf9XPHI=;
 b=WRwhJJRVQORczAS+L8lAznDID1qyyGUK8jNxqDoFui95CNpepKH7ilu7SH7UdsgpkS
 TlYc0rzbVTyhCQP6VgtKfWX9/qP+7C6aiSQynj7CIK3WcaH9p9eW2jHftmHmCdi5lSHx
 UmgOZFUBZ9mGeiYsbl/JiP8QceNitoDBF3zVmOjdtYaaJulpA5Zg31I5QmNrafH+Ic+W
 z8DNfa5EmVGMj1UIoDYfi43ylUpVAMQ1UGC0qkT6juoqYJR0bmyuDb1cVeVQkeytg5R5
 MEeP7U1+gL2OUZRFpi8b8Yx4ypHnz9cOS3F1w7PB/0467Khp2mcFK7yrT83BZknLvQ74
 KhOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:date:from:to:cc:subject:message-id:in-reply-to
 :references:reply-to:mime-version:content-transfer-encoding;
 bh=yv+htlS1FZWoBxZbqZU8fKu3BBK81EIQLdV6gf9XPHI=;
 b=VVqoDecxt4x5o1TaGXFszKZJ/mik4MbBX4SDDLazXpOXQNUNKatHNNCzIK4en3ATJH
 b8fIbrhPYTQHaY9l5Lwyg2AWPFeQfuc3ts8ylT3c7+0l03iaEUFFRFQOkpq4fxrip/Ik
 F1wIqgfwVu8fw36w7eZiW4tWGJRQ7d3EFPzXH4Jnt2Tg6vpsILwXkD0k09klQLcSvBNG
 tmItZc7BLdj9+aDLdV2L5SdqRFtZULgVsT7Ci5egAGAMLqP8BUh1cVxxY0ess3zvTHay
 /YF/tg3f9Xa4VEumFAFxN9vxJNPcfQ4O1tpAtTA+SeVaYD1mxgpTZmDRDwkIDHzyGp0N
 aAag==
X-Gm-Message-State: AOAM530chVl+Hy46pOVDG4pqXzTQYu5cQMVHxxZiZ0c2ePMm4wUM80Ab
 WBrhZXnJrfk/1NU/Nn/QurzsDccQOoQLx4DM
X-Google-Smtp-Source: ABdhPJzefaYjS3HelvfzX2zYULeJwVUbKxbLIohDkne7FvFcM3jiajFvA441nSP7uHH8gOCBnuVD3Q==
X-Received: by 2002:a05:6102:282c:b0:331:3666:d900 with SMTP id
 ba12-20020a056102282c00b003313666d900mr9527163vsb.82.1652241360551; 
 Tue, 10 May 2022 20:56:00 -0700 (PDT)
Received: from crass-HP-ZBook-15-G2 ([37.218.244.249])
 by smtp.gmail.com with ESMTPSA id
 r4-20020a056102320400b0032d275e6904sm132385vsf.4.2022.05.10.20.55.58
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 10 May 2022 20:56:00 -0700 (PDT)
Date: Tue, 10 May 2022 22:55:52 -0500
From: Glenn Washburn <development@efficientek.com>
To: Josselin Poiret <dev@jpoiret.xyz>
Cc: Pierre-Louis Bonicoli <pierre-louis.bonicoli@libregerbil.fr>, The
 development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH v2 3/3] grub-core/kern/disk.c: handle LUKS2 devices
Message-ID: <20220510225552.1b9aaa94@crass-HP-ZBook-15-G2>
In-Reply-To: <87ee12tpsd.fsf@jpoiret.xyz>
References: <20220329103158.4096409-1-pierre-louis.bonicoli@libregerbil.fr>
 <20220329103158.4096409-4-pierre-louis.bonicoli@libregerbil.fr>
 <20220504164708.5322406a@crass-HP-ZBook-15-G2>
 <87ee12tpsd.fsf@jpoiret.xyz>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 3.18.0 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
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
X-List-Received-Date: Wed, 11 May 2022 03:56:07 -0000

On Mon, 09 May 2022 22:27:30 +0200
Josselin Poiret <dev@jpoiret.xyz> wrote:

> Hello everyone,
> 
> Glenn Washburn <development@efficientek.com> writes:
> 
> > I don't really like this, but it gets the job done and is a work-around
> > for a peculiarity of the LUKS2 backend. The cheat mount code for
> > cryptodisk does only calls scan() and not recover_key(). For LUKS1 scan
> > will return a grub_cryptodisk_t with log_sector_size set, but LUKS2
> > will not. This is because for LUKS1 the log_sector_size is constant
> > (LUKS1 also sets most of the other properties of the cryptodisk device,
> > like crypto algorithm, because they are in the binary header). However,
> > for LUKS2 the sector size (along with other properties) is in the json
> > header, which isn't getting parsed in scan(). 
> >
> > For single segment LUKS2 containers, scan() could get the sector size
> > from the json segment object. The LUKS2 spec says that normal LUKS2
> > devices are single segment[1], so this should work in the the cases the
> > care about (currently). scan() would not be able to fill in the other
> > properties, like crypto algorithm, because that depends on the keyslot
> > used, which needs key recovery to be determined. To avoid parsing the
> > json data twice, once in scan() and once in recover_key(), which should
> > be avoided, the parsed json object could be put in the grub_cryptodisk_t
> > in scan(), and used and freed in recover_key(). We'd probably also want
> > to add a way for grub_cryptodisk_t objects to get cleaned up by the
> > backend using them, so that the json object could be freed even if
> > recover_key() is never called.
> >
> > I think the above is the real fix, a moderate amount more work, and not
> > something I'd expect Pierre-Louis to take up. So if we're not going to
> > do this to get this functionality to work, we'll need a hack to get it
> > working. However, I'd prefer a different one.
> >
> > I've not tested this, but it seems to me that we can set the
> > log_sector_size field to GRUB_DISK_SECTOR_BITS _if_ it equals zero in
> > grub_cryptodisk_cheat_insert(). This limits the hack to only GRUB
> > host/user-space code.
> 
> Regarding these last lines, it's also possible to directly ask dm for
> the actual sector size when cheatmounting, as well as the crypto
> algorithm, bypassing the whole issue of parsing the json and finding the
> right slot.  This is roughly what's done in patch 2 of [1], maybe this
> workaround would be more to your liking?

Hah! Yes, thanks for reminding me. I forgot I'd suggested this and its
a better approach than what I suggested above. And probably the one I'd
support, but I need to more thoroughly take a look at it.

> I've distributed this patch to several people that were having issues on
> GNU Guix and they've been happily using LUKS2 with GRUB with it.

Yes, this does work and too much of a hack as-is. Regardless, your
contribution is appreciated. I'd like to get your patch with the GRUB fs
tests merged. Do you want to make the changes I suggested and send a new
patch here? If not, at some point I'll probably make them myself and
submit it to the list.

> [1] https://lists.gnu.org/archive/html/grub-devel/2021-12/msg00079.html
> (20211211122945.6326-1-dev@jpoiret.xyz)

Glenn

