Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1oIubC-0002Bv-R8
	for mharc-grub-devel@gnu.org; Tue, 02 Aug 2022 12:18:26 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:34670)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1oIubB-0002AK-OF
 for grub-devel@gnu.org; Tue, 02 Aug 2022 12:18:25 -0400
Received: from mail-qk1-x732.google.com ([2607:f8b0:4864:20::732]:37615)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1oIub7-0002rZ-Hh
 for grub-devel@gnu.org; Tue, 02 Aug 2022 12:18:25 -0400
Received: by mail-qk1-x732.google.com with SMTP id c24so10967746qkm.4
 for <grub-devel@gnu.org>; Tue, 02 Aug 2022 09:18:21 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc;
 bh=3Zwo1zrrqBJuZ6yzAQKhqqMByxUrIoU2Geoyf9Jmlw8=;
 b=qZD/sJeWAm/Pb2AcvQ/+DmQyVriMCG6XzVk3nzHghlK3ZsXAZvijUVk0961h0Hka03
 OLn+1f9t6WvIA562617iciiD6ZX3LqeIYq5mLRAgsV0b1B1fmXsjGcc15MSOwvp2PYvA
 yBbmDQmgdeU3XERDX3fRrm9mqOquoI235OohTLvQIqhO6rNCezuyrK13fshXZ/8OHx5Y
 lXJu/WJ7hniKi0VsRAUUyekwFAuZttOW/jd28f+3VbgXEBgA5Soj4xjR/GRgEkQgV2vr
 YWIY5YNjRRKiOGgDOZzee1ql5jhblbE0g+LSAI9KiGm8VE9aBTypJQjlTEG6c3dohF4A
 cmLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-message-state
 :from:to:cc;
 bh=3Zwo1zrrqBJuZ6yzAQKhqqMByxUrIoU2Geoyf9Jmlw8=;
 b=uy5jlvUn9uPrbWz1+rmmvr1itVlhGKyLscZuOLLlDxLlaqsjtVr/+Jg42WDQ+MemsW
 IitMuOIvaIIVQEe5fdx2qtyHWuBUV8r0ATAdQSY4f4Id7odPjWsuWbVvHZjFdWupV4x2
 Wdz9aA43s6z2lo8iGbnGoqMTD0O4KWbcQ9h8PW6mMeOVjzeSv3LlAwm5kP8YSybBRbY+
 pv911UYbRiT03YyoUhS3sJTsPMxHyEBuB0aAo+8slmZpJoirIbPdlRy95wr1GTx8Z98q
 Wfb7K4BiK+mdRgaj/TTPHvN4MkJwUyr6mU9sgWVCxkfQJV/q2H9qwLFgi/1YX3Yu4t2J
 1ayw==
X-Gm-Message-State: AJIora+ppqHdFtJcNmrmrhZQN8sHeHORMin+t7C3FoZAiolgdpLBvkL8
 ArNSKhp7mfHUFsb+o8EAkqFR1hyapoZqloaH
X-Google-Smtp-Source: AGRyM1sJJb3CohKVT/2dE3EN3q169Ainm1TzbZxychXHPomVKTp9HIsh13Y3AJQ9xAyagKG9JMn3oQ==
X-Received: by 2002:a05:620a:4503:b0:6b4:6ae5:d524 with SMTP id
 t3-20020a05620a450300b006b46ae5d524mr15265958qkp.445.1659457089598; 
 Tue, 02 Aug 2022 09:18:09 -0700 (PDT)
Received: from crass-HP-ZBook-15-G2 ([185.220.103.12])
 by smtp.gmail.com with ESMTPSA id
 t17-20020a37ea11000000b006b5bf5d45casm10674935qkj.27.2022.08.02.09.18.08
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 02 Aug 2022 09:18:09 -0700 (PDT)
Date: Tue, 2 Aug 2022 11:18:05 -0500
From: Glenn Washburn <development@efficientek.com>
To: Daniel Kiper <dkiper@net-space.pl>
Cc: grub-devel@gnu.org, Paul Menzel <pmenzel@molgen.mpg.de>, Gerd Hoffmann
 <kraxel@redhat.com>
Subject: Re: [PATCH v3] efi: Add efitextmode command for getting/setting the
 text mode resolution
Message-ID: <20220802111805.05541e19@crass-HP-ZBook-15-G2>
In-Reply-To: <20220802153913.t32t7dvkh4o7ssjc@tomti.i.net-space.pl>
References: <20220722071633.1287796-1-development@efficientek.com>
 <20220802153913.t32t7dvkh4o7ssjc@tomti.i.net-space.pl>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 4.1.0 (GTK 3.24.34; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::732;
 envelope-from=development@efficientek.com; helo=mail-qk1-x732.google.com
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
X-List-Received-Date: Tue, 02 Aug 2022 16:18:26 -0000

On Tue, 2 Aug 2022 17:39:13 +0200
Daniel Kiper <dkiper@net-space.pl> wrote:

> On Fri, Jul 22, 2022 at 02:16:33AM -0500, Glenn Washburn wrote:
> > This command is meant to behave similarly to the 'mode' command of the EFI
> > Shell application. In addition to allowing mode selection by giving the
> > number of columns and rows as arguments, the command allows specifying the
> > mode number to select the mode. Also supported are the arguments "min" and
> > "max", which set the mode to the minimum and maximum mode respectively as
> > calculated by the columns * rows of that mode.
> >
> > Signed-off-by: Glenn Washburn <development@efficientek.com>
> 
> Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
> 
> I assume this patch evolved from earlier patch called "efi: Set text-mode console
> resolution to maximum supported" [1]. If that is true I will ignore it...

Yes, that patch can be ignored.

Glenn

> 
> Thank you for adding this functionality.
> 
> Daniel
> 
> [1] https://lists.gnu.org/archive/html/grub-devel/2022-05/msg00029.html

