Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1kAMMD-0001NU-Vq
	for mharc-grub-devel@gnu.org; Mon, 24 Aug 2020 19:58:33 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:42508)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1kAMMC-0001N8-Aj
 for grub-devel@gnu.org; Mon, 24 Aug 2020 19:58:32 -0400
Received: from mail-qk1-x742.google.com ([2607:f8b0:4864:20::742]:42634)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1kAMMA-0004E6-8L
 for grub-devel@gnu.org; Mon, 24 Aug 2020 19:58:32 -0400
Received: by mail-qk1-x742.google.com with SMTP id u3so9400052qkd.9
 for <grub-devel@gnu.org>; Mon, 24 Aug 2020 16:58:29 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20150623.gappssmtp.com; s=20150623;
 h=date:from:to:cc:subject:message-id:in-reply-to:references:reply-to
 :mime-version:content-transfer-encoding;
 bh=sHeK0sSI3o7RcAl7mMdjDz0utSEmURHmcm0TgO47E5Y=;
 b=MrPP4BZUDceH9W6n4DDDl3s8ZHz9Ur1hg52Wr4wYYfCg5AxjNffFJunzsDIVDaioFh
 2Nh3agz+vdCgSU23ObG9jX6Dcmb7YEqEurpad9zGHKK+5n6T1+aCkDffBqklRzFn7kcx
 FTNLZJWLCTX1ZdjvTQTuvdhZPlFuouvFnvXmBmd35fcAD8dc8TG/gQvw3wUjwVtqbThQ
 JdWZPDsyVz0NPUJf5NwvFsoHn713vIkzaD4OzuNri712BU9PaYdpVV0KUduSwntAn2Lc
 BQOhPPHVq98QgUIBHzdwWEUU2hWPV732NattRT8t8zeSauPgRjwDYv/sXR38LJIKZwbM
 gNmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:date:from:to:cc:subject:message-id:in-reply-to
 :references:reply-to:mime-version:content-transfer-encoding;
 bh=sHeK0sSI3o7RcAl7mMdjDz0utSEmURHmcm0TgO47E5Y=;
 b=A5QzAG+8DO1NCfHH/YrscUzhkKQ8VlpMgevOPUYsbfEFBiXshsHazMF4E7R+FkERSn
 sttwGag+FLwxLqPf2IShwHA0y/Zk7CgB63occBripYDWBIeG4KjCiPbqrb9YqHk/j+yj
 ZvNvwxMbuEWLLy7Vve4D+xtTUeFQ3ESWbzO35/k1xv7lzkeR6Msxrg0iWTJnF13qoyk3
 DSaVZ+eAe0V2+9ZtXUwMvisZHZkrCWOOa0FG58/wCj0M1DwE32YV0orm/a1N3o0TSe7F
 2K5JdxKmwymd/A2aAdlmiEibw6NMt78+MsrRpoFX0DHkRiaBCXPyFvezgn0FqciNrFz4
 PDbQ==
X-Gm-Message-State: AOAM5336Ws6x7Q9RA6xlNjHQdABl/rkqFcgozh8ndJEt6aRj6z87v66I
 KuhSnVWnkkloo6VaF4gtXdHmxQ==
X-Google-Smtp-Source: ABdhPJy8S/IFFViWacHV0QyA00/E5wPr/3JWOeijtjrby+7irNNsm85jIRdksePmWNtAbLYnpzns2Q==
X-Received: by 2002:a05:620a:4051:: with SMTP id
 i17mr4476291qko.457.1598313508784; 
 Mon, 24 Aug 2020 16:58:28 -0700 (PDT)
Received: from crass-HP-ZBook-15-G2 ([2605:a601:aaec:9b00:5122:8a61:cec2:28f4])
 by smtp.gmail.com with ESMTPSA id u16sm6458683qkm.121.2020.08.24.16.58.28
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 24 Aug 2020 16:58:28 -0700 (PDT)
Date: Mon, 24 Aug 2020 18:58:25 -0500
From: Glenn Washburn <development@efficientek.com>
To: Patrick Steinhardt <ps@pks.im>
Cc: grub-devel@gnu.org, Daniel Kiper <daniel.kiper@oracle.com>
Subject: Re: [CRYPTO-LUKS v1 03/19] cryptodisk: Incorrect calculation of
 start sector for grub_disk_read in grub_cryptodisk_read.
Message-ID: <20200824185825.45a5888b@crass-HP-ZBook-15-G2>
In-Reply-To: <20200824051051.GA953@tanuki.pks.im>
References: <cover.1596196383.git.development@efficientek.com>
 <87e472bcc95950cacefcf9ca60b1ae192d65b748.1596196383.git.development@efficientek.com>
 <20200823103903.GB100475@ncase.pks.im>
 <20200823233146.0ca4278f@crass-HP-ZBook-15-G2>
 <20200824051051.GA953@tanuki.pks.im>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 3.17.4 (GTK+ 2.24.32; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::742;
 envelope-from=development@efficientek.com; helo=mail-qk1-x742.google.com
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
X-List-Received-Date: Mon, 24 Aug 2020 23:58:32 -0000

On Mon, 24 Aug 2020 07:10:51 +0200
Patrick Steinhardt <ps@pks.im> wrote:

> On Sun, Aug 23, 2020 at 11:31:46PM -0500, Glenn Washburn wrote:
> > On Sun, 23 Aug 2020 12:39:03 +0200
> > Patrick Steinhardt <ps@pks.im> wrote:
> > 
...
> > > So the fix does seem correct to me, but I think it's incomplete as
> > > we'd have to do the same for `grub_cryptodisk_write`.
> > 
> > Yep, good catch. I didn't even think to check for
> > grub_cryptodisk_write since I tend to think of grub as read-only.
> > I'm actually not sure how to trigger a disk write in grub.  The
> > only thing that comes to mind is I think there's a way to set some
> > partition flags.  
> 
> I'd assume that things like the grub.env file get updated based e.g.
> on the last chosen boot entry. Which would require support to write to
> disk. But I honestly don't now and have never used write-functionality
> in GRUB.
> 
> Do you want to update your patch to also fix the write part? I'd then
> pull it into a v2 of my patch series for v2.06 fixes.

I sent a single updated patch as opposed to resending the whole patch
set.  I hope that was what was expected.

> > > Out of curiosity: did you test these changes?
> > 
> > Yes, these changes have definitely been tested.  In fact, I found
> > these bugs precisely because I was trying to get grub to decrypt my
> > LUKS2 device which has a 4096 byte sector size.  Feeling like I
> > wasn't getting much traction on my patches, I wrote the
> > CRYPTOMOUNT-TEST patch series to allow independent verification of
> > the bugs and my fixes. There are a series of tests for block sizes
> > 1024, 2048, and 4096 which all are successful for me (all the
> > sector size fixes are needed).
> 
> I'll have to have a look at them. Improved testability is definitely
> something I'm interested in, mostly because I found the manual
> compile-boot-test cycle quite unwieldy, even with virtualization.

When you get around to them, here are some tips I learned.  The full
test suite takes forever to run, so I only run the cryptomount test
using the following command in project root.  Also you'll need to be
root because the tests use dm-crypt to open generated LUKS volumes.  If
you know of a decent way to avoid this, I'd love to hear about it.

  sudo env TESTS="grub_cmd_cryptomount" TEST_SUITE_LOG=partial.log \
          make -e check VERBOSE=yes SUBDIRS=

Glenn


