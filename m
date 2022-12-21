Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1p83ik-0007Cv-Dm
	for mharc-grub-devel@gnu.org; Wed, 21 Dec 2022 13:21:38 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1p83ii-0007Cj-14
 for grub-devel@gnu.org; Wed, 21 Dec 2022 13:21:37 -0500
Received: from mail-pj1-x102e.google.com ([2607:f8b0:4864:20::102e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1p83if-0007ZY-Oc
 for grub-devel@gnu.org; Wed, 21 Dec 2022 13:21:34 -0500
Received: by mail-pj1-x102e.google.com with SMTP id fy4so16607863pjb.0
 for <grub-devel@gnu.org>; Wed, 21 Dec 2022 10:21:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to;
 bh=2U8C025oS5ULMCzCP6txOObEWwHe0xIW1Th/6nt80YM=;
 b=uXjymseEr1Gr+5rnltb2cZWjSl+GIAclD0+I4mvt7R5UExhOdHbiMhsi/i4x5vJheK
 75hgpKCjRjZlwQn7GMd61Laj0rctecLuxaTvRk/Xag3UtwHBS+15egsUQad8ls9tE5JH
 5e7vwOxPCNV8yClpcVfovZHpPWDave4peF7zFhCLNlZnA8AfU4oBjKNTmOYU79P6Z1Bw
 tpu07VvRrxm324mSukNsIqmiEUdx+peBNVo3LgETQHYawBTB/mfgYMrqogiPxarYvR1e
 nhZS4tBfa5C9J94C28F5IpvqewuKg1vJdo+RiDK23CLY5Vl8stUjcQHLqpVE3pLxq3GE
 uMhQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to;
 bh=2U8C025oS5ULMCzCP6txOObEWwHe0xIW1Th/6nt80YM=;
 b=jvs2kgsdThOKbbpNA5uS0ZUTHvK7YKqlV6kubMPyJawppE5jAJvL3r8r90CExQW46p
 QLR/FlekP6ysAkjahT+z1pJZh0JJgij0shgGkbzingPLJWAMbe1rqryo6HAGuOsbAZiB
 wiOhqmsjzj6YGRqUe/7RlI348OcVPhhFVJ9AT14J3kHMuojY7sQQSUbk+zvW+CAgn1vu
 YFBKbQ49V6hpeEvKERAn9nXGt/lkPkVIUAFCwhdKI2XUP/YbG4oxTfIZc3hGSho85Dlf
 d+i/FnzrcjrSlHjvleiCG1Ay104Xbal5yxubzW3ZaFZdgUsexEdHAyO0gMxAJU8docx7
 8cqA==
X-Gm-Message-State: AFqh2kpXSUnSKXVL15kmR7NVgZ/sbLNkP3CRNi8PIbU9LIN6bFHZyHfD
 Flq9HFT96g8+3spi36i0gH9nToo7UsDwY815
X-Google-Smtp-Source: AMrXdXsEB8FLk5pqjtk0P09yKogpmUyvlaBxNVNwHrkxs7zynFuJ3DupQtT7gEwi98bdREL3C6ERKQ==
X-Received: by 2002:a17:902:74ca:b0:186:af3d:dd6e with SMTP id
 f10-20020a17090274ca00b00186af3ddd6emr3309876plt.21.1671646892168; 
 Wed, 21 Dec 2022 10:21:32 -0800 (PST)
Received: from crass-HP-ZBook-15-G2 ([204.13.164.84])
 by smtp.gmail.com with ESMTPSA id
 x1-20020a170902ec8100b001895b2c4cf6sm11767115plg.297.2022.12.21.10.21.31
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 21 Dec 2022 10:21:31 -0800 (PST)
Date: Wed, 21 Dec 2022 12:21:26 -0600
From: Glenn Washburn <development@efficientek.com>
To: Daniel Kiper <dkiper@net-space.pl>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH v4 13/15] gdb: Add extra early initialization symbols
 for i386-pc
Message-ID: <20221221122126.1da0a6b5@crass-HP-ZBook-15-G2>
In-Reply-To: <20221221152835.bqs77ligewppowss@tomti.i.net-space.pl>
References: <20221216052938.224564-1-development@efficientek.com>
 <20221216052938.224564-14-development@efficientek.com>
 <20221221152835.bqs77ligewppowss@tomti.i.net-space.pl>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 4.1.0 (GTK 3.24.34; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::102e;
 envelope-from=development@efficientek.com; helo=mail-pj1-x102e.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Wed, 21 Dec 2022 18:21:37 -0000

On Wed, 21 Dec 2022 16:28:35 +0100
Daniel Kiper <dkiper@net-space.pl> wrote:

> On Thu, Dec 15, 2022 at 11:29:36PM -0600, Glenn Washburn wrote:
> > Add symbols for boot.image, disk.image, and lzma_decompress.image
> > if the target is i386-pc.
> 
> Why?

Why not? I'm not clear on what your objection is. This is for debugging
the code that has those symbols, eg. to break on those symbols.

Glenn

> > Signed-off-by: Glenn Washburn <development@efficientek.com>
> > ---
> >  grub-core/gdb_grub.in | 6 ++++++
> >  1 file changed, 6 insertions(+)
> >
> > diff --git a/grub-core/gdb_grub.in b/grub-core/gdb_grub.in
> > index 3b3cea1a4d..a9c9d00430 100644
> > --- a/grub-core/gdb_grub.in
> > +++ b/grub-core/gdb_grub.in
> > @@ -181,12 +181,18 @@ set confirm off
> >  # fail.
> >
> >  set $platform_efi = $_streq("@platform@", "efi")
> > +set $target = "@target_cpu@-@platform@"
> >
> >  if ! $runonce
> >  	if $platform_efi
> >  		# Only load the executable file, not the symbols
> >  		exec-file kernel.exec
> >  	else
> > +		if $_streq($target, "i386-pc")
> > +			add-symbol-file boot.image
> > +			add-symbol-file diskboot.image
> > +			add-symbol-file lzma_decompress.image
> > +		end
> >  		file kernel.exec
> >  		run_on_start
> >  		runtime_load_module
> 
> Daniel

