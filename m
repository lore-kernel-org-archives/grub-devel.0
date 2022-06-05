Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nxvDv-00054c-98
	for mharc-grub-devel@gnu.org; Sun, 05 Jun 2022 14:43:39 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:35482)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1nxvDt-00054R-H4
 for grub-devel@gnu.org; Sun, 05 Jun 2022 14:43:37 -0400
Received: from mail-vk1-xa36.google.com ([2607:f8b0:4864:20::a36]:41750)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1nxvDr-0003Pg-8T
 for grub-devel@gnu.org; Sun, 05 Jun 2022 14:43:37 -0400
Received: by mail-vk1-xa36.google.com with SMTP id q186so5459765vkh.8
 for <grub-devel@gnu.org>; Sun, 05 Jun 2022 11:43:34 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=date:from:to:cc:subject:message-id:in-reply-to:references:reply-to
 :mime-version:content-transfer-encoding;
 bh=vRWqm17AdLvjDzw25hMr3dzFpmZQ9JdOimumCHaZmZg=;
 b=Ibm6hLU3Zu2i/EP98mzoRWqcO5FOAc58LrRVWeg622jVJbAwENk6pUXeW/3nnA4Fqv
 BugLU9k5jb1xwnQa2sl/y8r6UKtexEfiCqxhssQJc3Hu85sRhHGk1qYzCioXTAn1pz/b
 6/HZMY08XJv64Mstj7RGFRXuj8JaeJmQZod1yDom1rzH2CkfVV3e7Ky1xwxH7FmRiHeO
 P7PQKUBQiYeXD+L2nm0wp0R4bVQXogSLpiVafdAT1EhSUPUWPIqcuiBq4aTrfc/WvX3M
 MLIF0pgDYwunc0kj/j8crGV/Ehid+tggWGYn4nMQGkJ0OPcbEyVEqtUBP5ckd6IKX39Y
 XThQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:date:from:to:cc:subject:message-id:in-reply-to
 :references:reply-to:mime-version:content-transfer-encoding;
 bh=vRWqm17AdLvjDzw25hMr3dzFpmZQ9JdOimumCHaZmZg=;
 b=GSszwt7jF89uyej/PcUFP94pP3sxm6xN6EeLu5mlZoLfd0fexskdNJVyRJZtTeoJa0
 ZAuQlI5QMmGphj0HzqN3RLNxmhmX/fHz5FC8mD8KCaI83p7NyP/cPvnSR8lvlR97E/On
 U1165i/IG8xdg6V2OmeMEAviruTAgeACv0XvR25ZYvx8oj7l/a4l24duIeQ9LAl30nzt
 O1tibIk5s5PLc+Zdgsz/U5xgbuayai30b6m4MDCGIEpRqimE1hSU2cbRto8d6IjIM55+
 FOCsnXsmdLVLkl8EpVWx+Fx3AO4KYPRw2egPyV4g6mUwnbSb+RprTSrV4udLSRQBqH/d
 Zyrw==
X-Gm-Message-State: AOAM532R6chsBEaWbxrAkA95UaUyEs3Z9ofn9r+fvkGDKM6B7qpVGJu3
 tdn8uklFXK1BXbDu0sZpR2E2fHDVBGmTUg==
X-Google-Smtp-Source: ABdhPJzZe93NRRwkSXFk6yG10a5Dw9/WUz71yRhrlfkbm+Lablji1qT8dUeMfSBN2vJknjPnhm5/9g==
X-Received: by 2002:a1f:2f8b:0:b0:357:8887:811 with SMTP id
 v133-20020a1f2f8b000000b0035788870811mr27012673vkv.0.1654454613927; 
 Sun, 05 Jun 2022 11:43:33 -0700 (PDT)
Received: from crass-HP-ZBook-15-G2 ([37.218.244.249])
 by smtp.gmail.com with ESMTPSA id
 i6-20020a1f5406000000b00357d4b4a507sm1665316vkb.11.2022.06.05.11.43.32
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 05 Jun 2022 11:43:33 -0700 (PDT)
Date: Sun, 5 Jun 2022 13:43:18 -0500
From: Glenn Washburn <development@efficientek.com>
To: Patrick Steinhardt <ps@pks.im>
Cc: The development of GNU GRUB <grub-devel@gnu.org>, Josselin Poiret
 <dev@jpoiret.xyz>, Pierre-Louis Bonicoli
 <pierre-louis.bonicoli@libregerbil.fr>, Daniel Kiper <dkiper@net-space.pl>
Subject: Re: [PATCH v2 3/3] grub-core/kern/disk.c: handle LUKS2 devices
Message-ID: <20220605134318.075d9e87@crass-HP-ZBook-15-G2>
In-Reply-To: <YpMcMqoUpA2NoWtH@xps>
References: <20220329103158.4096409-1-pierre-louis.bonicoli@libregerbil.fr>
 <20220329103158.4096409-4-pierre-louis.bonicoli@libregerbil.fr>
 <20220504164708.5322406a@crass-HP-ZBook-15-G2>
 <87ee12tpsd.fsf@jpoiret.xyz>
 <20220510225552.1b9aaa94@crass-HP-ZBook-15-G2>
 <YpMcMqoUpA2NoWtH@xps>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 4.1.0 (GTK 3.24.34; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::a36;
 envelope-from=development@efficientek.com; helo=mail-vk1-xa36.google.com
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
X-List-Received-Date: Sun, 05 Jun 2022 18:43:37 -0000

On Sun, 29 May 2022 09:09:38 +0200
Patrick Steinhardt <ps@pks.im> wrote:

> On Tue, May 10, 2022 at 10:55:52PM -0500, Glenn Washburn wrote:
> > On Mon, 09 May 2022 22:27:30 +0200
> > Josselin Poiret <dev@jpoiret.xyz> wrote:
> > 
> > > Hello everyone,
> > > 
> > > Glenn Washburn <development@efficientek.com> writes:
> > > 
> > > > I don't really like this, but it gets the job done and is a work-around
> > > > for a peculiarity of the LUKS2 backend. The cheat mount code for
> > > > cryptodisk does only calls scan() and not recover_key(). For LUKS1 scan
> > > > will return a grub_cryptodisk_t with log_sector_size set, but LUKS2
> > > > will not. This is because for LUKS1 the log_sector_size is constant
> > > > (LUKS1 also sets most of the other properties of the cryptodisk device,
> > > > like crypto algorithm, because they are in the binary header). However,
> > > > for LUKS2 the sector size (along with other properties) is in the json
> > > > header, which isn't getting parsed in scan(). 
> > > >
> > > > For single segment LUKS2 containers, scan() could get the sector size
> > > > from the json segment object. The LUKS2 spec says that normal LUKS2
> > > > devices are single segment[1], so this should work in the the cases the
> > > > care about (currently). scan() would not be able to fill in the other
> > > > properties, like crypto algorithm, because that depends on the keyslot
> > > > used, which needs key recovery to be determined. To avoid parsing the
> > > > json data twice, once in scan() and once in recover_key(), which should
> > > > be avoided, the parsed json object could be put in the grub_cryptodisk_t
> > > > in scan(), and used and freed in recover_key(). We'd probably also want
> > > > to add a way for grub_cryptodisk_t objects to get cleaned up by the
> > > > backend using them, so that the json object could be freed even if
> > > > recover_key() is never called.
> > > >
> > > > I think the above is the real fix, a moderate amount more work, and not
> > > > something I'd expect Pierre-Louis to take up. So if we're not going to
> > > > do this to get this functionality to work, we'll need a hack to get it
> > > > working. However, I'd prefer a different one.
> > > >
> > > > I've not tested this, but it seems to me that we can set the
> > > > log_sector_size field to GRUB_DISK_SECTOR_BITS _if_ it equals zero in
> > > > grub_cryptodisk_cheat_insert(). This limits the hack to only GRUB
> > > > host/user-space code.
> > > 
> > > Regarding these last lines, it's also possible to directly ask dm for
> > > the actual sector size when cheatmounting, as well as the crypto
> > > algorithm, bypassing the whole issue of parsing the json and finding the
> > > right slot.  This is roughly what's done in patch 2 of [1], maybe this
> > > workaround would be more to your liking?
> > 
> > Hah! Yes, thanks for reminding me. I forgot I'd suggested this and its
> > a better approach than what I suggested above. And probably the one I'd
> > support, but I need to more thoroughly take a look at it.
> > 
> > > I've distributed this patch to several people that were having issues on
> > > GNU Guix and they've been happily using LUKS2 with GRUB with it.
> > 
> > Yes, this does work and too much of a hack as-is. Regardless, your
> > contribution is appreciated. I'd like to get your patch with the GRUB fs
> > tests merged. Do you want to make the changes I suggested and send a new
> > patch here? If not, at some point I'll probably make them myself and
> > submit it to the list.
> > 
> > > [1] https://lists.gnu.org/archive/html/grub-devel/2021-12/msg00079.html
> > > (20211211122945.6326-1-dev@jpoiret.xyz)
> > 
> > Glenn
> 
> I very much agree that we should land the test-patches regardless of
> what happens to the rest: they cover an important test gap.
> 
> Other than that the patches look sane to me. The biggest question to me
> is which of the three patch series we want to include in the end:
> 
>     - Yours has the extra benefit of added tests, but these can go in
>       independently.
> 
>     - Josselin's patches [1] have the benefit that they try to derive a
>       "proper" sector size via device-mapper.
> 
>     - My own patches [2] include two additional patches: one to strip
>       dashes of the UUID so that findfs is easier to use and the same
>       across LUKS and LUKS2. And one out-of-bounds copy of the UUID in
>       LUKS. Both are kind of orthogonal though. One more thing I like
>       better about this patch series is that it clearly discerns LUKS
>       and LUKS2 devices.
> 
> So ultimately it feels like all of the patch series have their own
> advantages, but they should be combinable. The tests and my own
> orthogonal patches can be split out. And if we combined the approach in
> Josselin's patches to use DM to get the sector size with a proper
> conceptual split of LUKS and LUKS2 as in my own patches then I'd be more
> than happy.

I think[1] Fabian's patch[2] for getting sector size is actually better
and more general than using DM. My preference is for a combination of
Fabian's and Josselin's patches.

Your response made me question how we could get the correct luks module
to put in the grub config if we don't have a separate
GRUB_DEV_ABSTRACTION_LUKS2. But actually that code uses the command
"grub-probe --device $@ --target=abstraction, which calls
probe_abstraction() -> grub_util_cryptodisk_get_abstraction(), which
then uses the "modname" member of the grub_cryptodisk_t device. So
GRUB_DEV_ABSTRACTION_* is not used, nor needed in this case. When you
do make use of GRUB_DEV_ABSTRACTION_LUKS2, its just to duplicate
existing code. I think its best to not have a separate
GRUB_DEV_ABSTRACTION_LUKS2.

Glenn

[1] https://lists.gnu.org/archive/html/grub-devel/2022-05/msg00184.html
[2] https://lists.gnu.org/archive/html/grub-devel/2021-08/msg00017.html

> 
> I may very well be biased here though given that one of the patch series
> is my own.
> 
> Patrick
> 
> [1]: <20220520182039.21654-1-dev@jpoiret.xyz>
> [2]: <cover.1590840835.git.ps@pks.im>

