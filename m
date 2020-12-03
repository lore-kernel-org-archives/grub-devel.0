Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1kkixs-0005JH-4o
	for mharc-grub-devel@gnu.org; Thu, 03 Dec 2020 02:23:44 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:55876)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1kkixm-0005Fv-VE
 for grub-devel@gnu.org; Thu, 03 Dec 2020 02:23:40 -0500
Received: from mail-lf1-x143.google.com ([2a00:1450:4864:20::143]:38313)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1kkixk-0002lq-LY
 for grub-devel@gnu.org; Thu, 03 Dec 2020 02:23:38 -0500
Received: by mail-lf1-x143.google.com with SMTP id s27so1264402lfp.5
 for <grub-devel@gnu.org>; Wed, 02 Dec 2020 23:23:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20150623.gappssmtp.com; s=20150623;
 h=date:from:to:cc:subject:message-id:in-reply-to:references:reply-to
 :mime-version:content-transfer-encoding;
 bh=TcD46v0sAg5rIlw0YxLUCPdHWofmDaA5ltn3xhA2/i4=;
 b=BoGJzCN95kvOLvtjoDUtimjx7HPIeXS04J6GIGF9R1qZBxC2ym00Ox+V9REhmIV9Xl
 mkRU1Md15O4SK2Po51YPbA6M+A35Fr5QQKsT7+e0cReMAN22TH8e2nzVTTnEpKoq8rpp
 JlREy2QsQvF1712Hp43d/Ud4bOXuGD95QIzacH7fvNiqrOsj9OJNO/MlyoIsvc1eDYnf
 WVsroBc8LwE89C4Pv85+FbAkOi9ANKHZY9Ewat1j7QFLF1D9VqmzAFvFL99hvn9pIYwG
 dBSTZPIDeLgAPxi8YE7Ex1GB++PJBVMV8+dF34v/AQQiquePLiUJVTltMRwHa1WISLfs
 KWhg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:date:from:to:cc:subject:message-id:in-reply-to
 :references:reply-to:mime-version:content-transfer-encoding;
 bh=TcD46v0sAg5rIlw0YxLUCPdHWofmDaA5ltn3xhA2/i4=;
 b=FXmgvwu7c97xXxe/K1GeuokLvyFpxBtI0DwdwH7P6JgpHFs/0U6Ki339mhRD2emSHb
 6d1ngMlWt43HCBzsr934urDatIfIK9MTAC87HGXXisXoBtfL+JwfSZO9ctOQmOv28NL1
 npbcdWdpltDNftD84txFzZTcQeaGHgc/NBtpt6aMSUqJ1Ru6oU/bY2dYuXm0gCYjI2ut
 yZ61nUhPqhy+ZzGXaT6NeA6kfsTMNoS1UY0GxLV5bvVTbqtRVmTq+h7Qxz56Q0KXjEzZ
 y7cRjVjJJPHf92Wib4JZbu1+PBYBX+EDPYRvEYb4ABRa5xF+YUGYPkt+7ffXS076p6RC
 DkKw==
X-Gm-Message-State: AOAM532ujY1c7PG47YTWxzwA4GVZ9Umvc7xtGts09lMVriOlASiXvPoW
 BWKIcqRyCEn04YuThK+XkzYUjw==
X-Google-Smtp-Source: ABdhPJwcoa4yI8SpN+Vxts+yxfPVSBTBxLRhvFegTMBy9yrr28iREgK3w9k+MOxIpAhfwqdCj8TPSw==
X-Received: by 2002:a19:8883:: with SMTP id k125mr731983lfd.10.1606980214150; 
 Wed, 02 Dec 2020 23:23:34 -0800 (PST)
Received: from crass-HP-ZBook-15-G2 ([136.49.211.192])
 by smtp.gmail.com with ESMTPSA id u1sm204042lfk.65.2020.12.02.23.23.31
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2020 23:23:33 -0800 (PST)
Date: Thu, 3 Dec 2020 01:23:17 -0600
From: Glenn Washburn <development@efficientek.com>
To: Daniel Kiper <dkiper@net-space.pl>
Cc: grub-devel@gnu.org, Patrick Steinhardt <ps@pks.im>
Subject: Re: [PATCH v6 01/12] luks2: Add slot_key member to struct
 grub_luks2_keyslot/segment/digest
Message-ID: <20201203012317.01e21775@crass-HP-ZBook-15-G2>
In-Reply-To: <20201202170147.sedm2ndxujtqrf2e@tomti.i.net-space.pl>
References: <cover.1604723348.git.development@efficientek.com>
 <cover.1606467382.git.development@efficientek.com>
 <6262aefe9f1fe7e21d1c34518a70cbd3cc15573b.1606467382.git.development@efficientek.com>
 <20201202170147.sedm2ndxujtqrf2e@tomti.i.net-space.pl>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 3.17.4 (GTK+ 2.24.32; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2a00:1450:4864:20::143;
 envelope-from=development@efficientek.com; helo=mail-lf1-x143.google.com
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
X-List-Received-Date: Thu, 03 Dec 2020 07:23:42 -0000

On Wed, 2 Dec 2020 18:01:47 +0100
Daniel Kiper <dkiper@net-space.pl> wrote:

> On Fri, Nov 27, 2020 at 03:03:33AM -0600, Glenn Washburn wrote:
> > This allows code using these structs to know the named key
> > associated with these json data structures. In the future we can
> > use these to provide better error messages to the user.
> >
> > Get rid of idx variable in luks2_get_keyslot which was overloaded
> > to be used
> 
> I prefer if you add "()" to the function names, i.e.
> luks2_get_keyslot(), in the comments and commit messages. This way it
> is easier to understand what you mean.

Ok.

> > for both keyslot and segment slot keys.
> >
> > Signed-off-by: Glenn Washburn <development@efficientek.com>
> > ---
> >  grub-core/disk/luks2.c | 13 ++++++++-----
> >  1 file changed, 8 insertions(+), 5 deletions(-)
> >
> > diff --git a/grub-core/disk/luks2.c b/grub-core/disk/luks2.c
> > index d96764a02..ab2c31dcd 100644
> > --- a/grub-core/disk/luks2.c
> > +++ b/grub-core/disk/luks2.c
> > @@ -65,6 +65,7 @@ typedef struct grub_luks2_header
> > grub_luks2_header_t;
> >
> >  struct grub_luks2_keyslot
> >  {
> > +  grub_uint64_t slot_key;
> 
> Could you be more consistent and use keyslot instead of slot_key here?

I intentionally chose not to use keyslot because I thought it was
confusing.  slot_key is not a keyslot in the sense of a slot for a
cryptographic key or key material as in the usage keyslot in the struct
named "grub_luks2_keyslot".  Its the key value of a "slot" in a json
associative array which is modeling a sparse array.  Perhaps just "key"
might be more to your liking?

> >    grub_int64_t key_size;
> >    grub_int64_t priority;
> >    struct
> > @@ -103,6 +104,7 @@ typedef struct grub_luks2_keyslot
> > grub_luks2_keyslot_t;
> >
> >  struct grub_luks2_segment
> >  {
> > +  grub_uint64_t slot_key;
> 
> Ditto. The code below uses keyslot instead...
> 
> >    grub_uint64_t offset;
> >    const char	*size;
> >    const char	*encryption;
> > @@ -112,6 +114,7 @@ typedef struct grub_luks2_segment
> > grub_luks2_segment_t;
> >
> >  struct grub_luks2_digest
> >  {
> > +  grub_uint64_t slot_key;
> >    /* Both keyslots and segments are interpreted as bitfields here
> > */ grub_uint64_t	keyslots;
> >    grub_uint64_t	segments;
> > @@ -259,12 +262,11 @@ luks2_get_keyslot (grub_luks2_keyslot_t *k,
> > grub_luks2_digest_t *d, grub_luks2_s {
> >    grub_json_t keyslots, keyslot, digests, digest, segments,
> > segment; grub_size_t i, size;
> > -  grub_uint64_t idx;
> >
> >    /* Get nth keyslot */
> >    if (grub_json_getvalue (&keyslots, root, "keyslots") ||
> >        grub_json_getchild (&keyslot, &keyslots, keyslot_idx) ||
> > -      grub_json_getuint64 (&idx, &keyslot, NULL) ||
> > +      grub_json_getuint64 (&k->slot_key, &keyslot, NULL) ||
> 
> Daniel

