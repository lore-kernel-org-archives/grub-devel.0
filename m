Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lHwkG-0004C0-47
	for mharc-grub-devel@gnu.org; Thu, 04 Mar 2021 17:47:00 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:58966)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1lHwkD-0004Ag-2S
 for grub-devel@gnu.org; Thu, 04 Mar 2021 17:46:57 -0500
Received: from mail-ot1-x330.google.com ([2607:f8b0:4864:20::330]:35768)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1lHwkA-0003qk-D4
 for grub-devel@gnu.org; Thu, 04 Mar 2021 17:46:56 -0500
Received: by mail-ot1-x330.google.com with SMTP id r19so29021321otk.2
 for <grub-devel@gnu.org>; Thu, 04 Mar 2021 14:46:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20150623.gappssmtp.com; s=20150623;
 h=date:from:to:cc:subject:message-id:in-reply-to:references:reply-to
 :mime-version:content-transfer-encoding;
 bh=wmbs9kzLXt24urkxq5hquRocmnOhfhgXlQgPGg0yLBo=;
 b=gTCooweqUgxagqFHbW1yCv8gTcaHxQGxAWRapjbCHAHOg9/CtD/1BhzA+u9NxRdmoT
 2wjAjdrzI2vwX8cFMrYEW6V4WfrNKUZkbhZu506/JmF10HeHYzaDfAc5y40SuUBOEK/A
 c3Qx4dN7vJVHHVi8ei6x7YdHgOuiDMJ1Rc36KDFn2sFoDHPMMcYozYn9jNZ/tRz6gSb3
 ePKxc4isJDYmoaIpskTrzNx0ZtkZqHvoXt8xYOUU3znnL0NtxxgJfKRO1UdPnJNWJwbs
 7piIha0VJXyDeQ1NQmUN372lNIZQazA3OXFJg1jbm/y34K9eMa/m9q1GG84PvnZV0IYD
 SIpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:date:from:to:cc:subject:message-id:in-reply-to
 :references:reply-to:mime-version:content-transfer-encoding;
 bh=wmbs9kzLXt24urkxq5hquRocmnOhfhgXlQgPGg0yLBo=;
 b=lcvDJnim9tbfTrFeoqjZsVOStaBW6Bd9zaRV8g3SQ0QIz0Yd1Nce9w/+PQ8DmSFhUC
 b4zWWUtLM49UGxVHvirGAVeHxyXdZTKChHRR94zVzX+5IP27GiVAjyEigLj5rkXsPLTb
 kg2tVxtuW5+R24flLM/NOpSBCyz3SnA1o3VlO97hLmCGsTORCVOtGrAWIPo90gpL7fTt
 D+97nVvnF7v/bI8qExI1hSvJIsLfaMcP8ycpoxdXFrtuzUS4D1BtY2d6Kn3vsGtpe9U7
 7C0dI++rczDHD8jZuRvCd26llztwQMKliSH64oM2PD+wj9ioHh/7ptxyNPIleE8FUyjF
 305g==
X-Gm-Message-State: AOAM531rPCXqaIU8ZEO3k5icH1I9Ol43wJS1qolVUlaiSmPLf1oab/v8
 oRqco3lEjycps9vnib6B4UG62w==
X-Google-Smtp-Source: ABdhPJwmTYFLFjsCglaZPEgdM1CIhAAZ1jxn0TT6we5jmR+xwLsDT8Q6dzltbd8VWkwG2nk6WVcdCA==
X-Received: by 2002:a05:6830:16d8:: with SMTP id
 l24mr5473743otr.200.1614898013029; 
 Thu, 04 Mar 2021 14:46:53 -0800 (PST)
Received: from crass-HP-ZBook-15-G2 ([2605:a601:aac5:3700:9763:81c2:19e4:8a8f])
 by smtp.gmail.com with ESMTPSA id o129sm131497oia.25.2021.03.04.14.46.52
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 04 Mar 2021 14:46:52 -0800 (PST)
Date: Thu, 4 Mar 2021 16:46:50 -0600
From: Glenn Washburn <development@efficientek.com>
To: Daniel Kiper <daniel.kiper@oracle.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH] style: Format string macro should have a space between
 quotes
Message-ID: <20210304164650.3bcf7f17@crass-HP-ZBook-15-G2>
In-Reply-To: <20210304190334.d6gnyll4oizmi4ok@tomti.i.net-space.pl>
References: <20210304015104.524019-1-development@efficientek.com>
 <20210304190334.d6gnyll4oizmi4ok@tomti.i.net-space.pl>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 3.17.4 (GTK+ 2.24.32; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::330;
 envelope-from=development@efficientek.com; helo=mail-ot1-x330.google.com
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
X-List-Received-Date: Thu, 04 Mar 2021 22:46:57 -0000

On Thu, 4 Mar 2021 20:03:34 +0100
Daniel Kiper <daniel.kiper@oracle.com> wrote:

> Does this patch fix all such issues in the GRUB source code?
> 
> Daniel

I don't know and its unclear the scope of your question. However, this
is the grep I used to find these instances:

  grep -rnE '\"PRI|PRI[a-zA-Z_0-9]+\"' <repo root>

Glenn

> On Wed, Mar 03, 2021 at 07:51:04PM -0600, Glenn Washburn wrote:
> > Signed-off-by: Glenn Washburn <development@efficientek.com>
> > ---
> >  grub-core/disk/luks2.c | 38 +++++++++++++++++++-------------------
> >  grub-core/fs/xfs.c     |  4 ++--
> >  2 files changed, 21 insertions(+), 21 deletions(-)
> >
> > diff --git a/grub-core/disk/luks2.c b/grub-core/disk/luks2.c
> > index 7460d7b58..125e8609a 100644
> > --- a/grub-core/disk/luks2.c
> > +++ b/grub-core/disk/luks2.c
> > @@ -272,7 +272,7 @@ luks2_get_keyslot (grub_luks2_keyslot_t *k,
> > grub_luks2_digest_t *d, grub_luks2_s grub_json_getuint64 (&k->idx,
> > &keyslot, NULL) || grub_json_getchild (&keyslot, &keyslot, 0) ||
> >        luks2_parse_keyslot (k, &keyslot))
> > -    return grub_error (GRUB_ERR_BAD_ARGUMENT, "Could not parse
> > keyslot index %"PRIuGRUB_SIZE, keyslot_json_idx);
> > +    return grub_error (GRUB_ERR_BAD_ARGUMENT, "Could not parse
> > keyslot index %" PRIuGRUB_SIZE, keyslot_json_idx);

