Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1pWAxW-00014x-Qy
	for mharc-grub-devel@gnu.org; Sun, 26 Feb 2023 01:56:34 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1pWAxU-00014P-TK
 for grub-devel@gnu.org; Sun, 26 Feb 2023 01:56:32 -0500
Received: from mail-qt1-x832.google.com ([2607:f8b0:4864:20::832])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1pWAxS-0002xu-Un
 for grub-devel@gnu.org; Sun, 26 Feb 2023 01:56:32 -0500
Received: by mail-qt1-x832.google.com with SMTP id z6so3769327qtv.0
 for <grub-devel@gnu.org>; Sat, 25 Feb 2023 22:56:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to;
 bh=CM5jbBU4Lsm6KjO+2sCxwyWf7KXKf6cOl7cfgFlBhoQ=;
 b=ICtFridHlSY0RFklW6GBX3DEsE/63bUQ85++A2nyaEjyymD5EntQtLZHTa40h1JK7L
 ysVtamDaGNOVkN4SFbOzXA3mUlMZsG+oIyrR3qU06SLbMDzsIb4p4RnPem5+/Ne3FtOc
 opUOkxpHhyGKDBdpzr4j8qCAjH4ymqgLeBSEiZx6SsV5R/zam29iPtFfDOVO5hpMNk2E
 73AwaMBfIFF8/TbQuPDeVgdWI7tmWsiLdfFYH0UslmfdGtc9DpRrsOyDG9ZfXnyObgCS
 shegXAHsJZOtbnc0MORdjP5r1Tfe3yHRqvFFjGwt1q601fVC6/vMiBMfLzT6RfHX/nvP
 RXlw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to;
 bh=CM5jbBU4Lsm6KjO+2sCxwyWf7KXKf6cOl7cfgFlBhoQ=;
 b=cXfB74VL+IF+LWEVtUtvgmhmai8xHWbxuYfTeY7FzGq9QXGcttPheODPpmUXqKRMWU
 gUTQ66/jkTK3IkwPRwBnFdPp+c7ltoie1Hx8KIpsQfG+Gf36sr/q61XmyW8oMU6HVpCS
 Tf4VU8wbmJ50oPtNTX2xWeuhF3xk1mcGSBsnptKhVQ3Vjr15QV1Du0y+R79/xnUeMoCG
 F3oscyhiEB1izYufE7JO5l2gZNPRpZLnBYsbOt8dvD5GLyCjS43XBqqVWKx3/2gPN1TF
 +2UO/Gjf0jnerpnNWj3b7VJrj1DhY1iMU2Mtmg7iCWgw+4bd1yocoBu3zmRqWV+OF00e
 Bkkw==
X-Gm-Message-State: AO0yUKWuDV6p4yyJdvVwkq72W1Kt+K5P9P7o4NZZkz/06kq8mkYlb43d
 h9G/+vIHUG6Xyxiq9Y35CKIYkg==
X-Google-Smtp-Source: AK7set/QIekFsnKTzGpiaTO2mEfcQirUQuJIpL9RTWu0AWS62sNEh7rs45dyAO5FESgXhIoHNH05FQ==
X-Received: by 2002:ac8:5a0a:0:b0:3bf:b8ae:fa7d with SMTP id
 n10-20020ac85a0a000000b003bfb8aefa7dmr15324247qta.55.1677394589176; 
 Sat, 25 Feb 2023 22:56:29 -0800 (PST)
Received: from crass-HP-ZBook-15-G2 ([37.218.244.251])
 by smtp.gmail.com with ESMTPSA id
 o12-20020ac8698c000000b003ba19e53e43sm2544482qtq.25.2023.02.25.22.56.28
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 25 Feb 2023 22:56:28 -0800 (PST)
Date: Sun, 26 Feb 2023 00:56:22 -0600
From: Glenn Washburn <development@efficientek.com>
To: Daniel Kiper <dkiper@net-space.pl>
Cc: grub-devel@gnu.org, Thomas Schmitt <scdbackup@gmx.net>
Subject: Re: [PATCH 2/2] docs: Document that the functional test requires
 the package xfonts-unifont
Message-ID: <20230226005622.669c9f1d@crass-HP-ZBook-15-G2>
In-Reply-To: <20230224155428.afamuvrb4gabhztf@tomti.i.net-space.pl>
References: <cover.1676531227.git.development@efficientek.com>
 <bdc156866475e12adb2576185024750501f2d856.1676531227.git.development@efficientek.com>
 <20230224155428.afamuvrb4gabhztf@tomti.i.net-space.pl>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 4.1.0 (GTK 3.24.34; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::832;
 envelope-from=development@efficientek.com; helo=mail-qt1-x832.google.com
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
X-List-Received-Date: Sun, 26 Feb 2023 06:56:33 -0000

On Fri, 24 Feb 2023 16:54:28 +0100
Daniel Kiper <dkiper@net-space.pl> wrote:

> On Thu, Feb 16, 2023 at 01:15:01AM -0600, Glenn Washburn wrote:
> > Signed-off-by: Glenn Washburn <development@efficientek.com>
> > ---
> >  INSTALL | 1 +
> >  1 file changed, 1 insertion(+)
> >
> > diff --git a/INSTALL b/INSTALL
> > index 620dcceb48..d1d5a6b88a 100644
> > --- a/INSTALL
> > +++ b/INSTALL
> > @@ -70,6 +70,7 @@ Prerequisites for make-check:
> >  * xorriso 1.2.9 or later, for grub-mkrescue and grub-shell
> >  * wamerican, for grub-fs-tester
> >  * mtools, FAT tools for EFI platforms
> > +* xfonts-unifont, for the functional tests
> 
> I would just add it is needed for grub-mkfont build too. I can do it
> for you before push...

Sure, although, the note that xfonts-unifont is needed for grub-mkfont
makes more sense to me up in the build requirements. The above line is
in a section specifically for make check testing prereqs. I would expect
someone trying to figure out why grub-mkfont is failing to build would
look in the build requirements section.

Glenn

> 
> Otherwise Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com> for
> both patches...
> 
> Daniel

