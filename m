Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1kaHll-0005eZ-9o
	for mharc-grub-devel@gnu.org; Wed, 04 Nov 2020 07:20:05 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:36550)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ardb@kernel.org>) id 1kaHlk-0005dK-6G
 for grub-devel@gnu.org; Wed, 04 Nov 2020 07:20:04 -0500
Received: from mail.kernel.org ([198.145.29.99]:51228)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ardb@kernel.org>) id 1kaHli-00007X-Ek
 for grub-devel@gnu.org; Wed, 04 Nov 2020 07:20:03 -0500
Received: from mail-oi1-f174.google.com (mail-oi1-f174.google.com
 [209.85.167.174])
 (using TLSv1.2 with cipher ECDHE-RSA-AES128-GCM-SHA256 (128/128 bits))
 (No client certificate requested)
 by mail.kernel.org (Postfix) with ESMTPSA id 7864F208C7
 for <grub-devel@gnu.org>; Wed,  4 Nov 2020 12:19:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=kernel.org;
 s=default; t=1604492399;
 bh=PPmfgF6j0XJ+9iXetO3G4OZyvWJKZDAB9USuCWVQbwg=;
 h=References:In-Reply-To:From:Date:Subject:To:Cc:From;
 b=HAHWApHouB31cocPkUknsl7jEuptZ5XxU2Yk3kyClw6edkKg67nvs6p8JV1ZOYyLE
 w45hcXmTUErZFW5+BJl2ZmqvH+6CJIz+FE86QaSz1YVJ9gZTWrh6HJlNlEd5ZRh1Tl
 X+Rs+UFtHSKA9dgzWwrFCS5qXE2sdwTI42kfbrT8=
Received: by mail-oi1-f174.google.com with SMTP id c80so10447645oib.2
 for <grub-devel@gnu.org>; Wed, 04 Nov 2020 04:19:59 -0800 (PST)
X-Gm-Message-State: AOAM531ymJQcYjVs3oHX3j3LvFFb0+EHucZMfr5zRszidTt/FpOnbb65
 zvxtQtBnmFSXN8nWQak5gMfoKrUkIPBqGVs6wZU=
X-Google-Smtp-Source: ABdhPJwO2j5Eb3lf+poDrQIw4SUkyfzKB2GZ5QRWZdk0gaHgE5XkcpyH8D9v6FQ7uuVPqmFDqRowcDqzxzG4sQ+PWGs=
X-Received: by 2002:aca:c60c:: with SMTP id w12mr2561078oif.174.1604492398763; 
 Wed, 04 Nov 2020 04:19:58 -0800 (PST)
MIME-Version: 1.0
References: <20201025134941.4805-1-ard.biesheuvel@arm.com>
 <20201025134941.4805-2-ard.biesheuvel@arm.com>
 <20201104121146.GT1664@vanye>
In-Reply-To: <20201104121146.GT1664@vanye>
From: Ard Biesheuvel <ardb@kernel.org>
Date: Wed, 4 Nov 2020 13:19:47 +0100
X-Gmail-Original-Message-ID: <CAMj1kXHfqcDpkPekm7jjgxi5KGCWnBTygrTgBoK2A74MZ6MvkQ@mail.gmail.com>
Message-ID: <CAMj1kXHfqcDpkPekm7jjgxi5KGCWnBTygrTgBoK2A74MZ6MvkQ@mail.gmail.com>
Subject: Re: [PATCH v2 1/8] linux/arm: fix ARM Linux header layout
To: Leif Lindholm <leif@nuviainc.com>
Cc: Ard Biesheuvel <ard.biesheuvel@arm.com>,
 linux-efi <linux-efi@vger.kernel.org>, 
 The development of GNU GRUB <grub-devel@gnu.org>,
 Daniel Kiper <daniel.kiper@oracle.com>
Content-Type: text/plain; charset="UTF-8"
Received-SPF: pass client-ip=198.145.29.99; envelope-from=ardb@kernel.org;
 helo=mail.kernel.org
X-detected-operating-system: by eggs.gnu.org: First seen = 2020/11/04 07:19:59
X-ACL-Warn: Detected OS   = Linux 3.11 and newer
X-Spam_score_int: -70
X-Spam_score: -7.1
X-Spam_bar: -------
X-Spam_report: (-7.1 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_HI=-5, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Wed, 04 Nov 2020 12:20:04 -0000

On Wed, 4 Nov 2020 at 13:11, Leif Lindholm <leif@nuviainc.com> wrote:
>
> On Sun, Oct 25, 2020 at 14:49:34 +0100, Ard Biesheuvel wrote:
> > The hdr_offset member of the ARM Linux image header appears at
> > offset 0x3c, matching the PE/COFF spec's placement of the COFF
> > header offset in the MS-DOS header. We're currently off by four,
> > so fix that.
> >
> > Signed-off-by: Ard Biesheuvel <ard.biesheuvel@arm.com>
> > ---
> >  include/grub/arm/linux.h | 2 +-
> >  1 file changed, 1 insertion(+), 1 deletion(-)
> >
> > diff --git a/include/grub/arm/linux.h b/include/grub/arm/linux.h
> > index 2e98a6689696..bcd5a7eb186e 100644
> > --- a/include/grub/arm/linux.h
> > +++ b/include/grub/arm/linux.h
> > @@ -30,7 +30,7 @@ struct linux_arm_kernel_header {
> >    grub_uint32_t magic;
> >    grub_uint32_t start; /* _start */
> >    grub_uint32_t end;   /* _edata */
> > -  grub_uint32_t reserved2[4];
> > +  grub_uint32_t reserved2[3];
> >    grub_uint32_t hdr_offset;
>
> How did this ever work?
>

By ignoring the value of hdr_offset entirely everywhere else

