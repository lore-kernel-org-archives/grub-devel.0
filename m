Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1pUJ0O-0007Da-E8
	for mharc-grub-devel@gnu.org; Mon, 20 Feb 2023 22:07:49 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1pUJ0M-0007DQ-3S
 for grub-devel@gnu.org; Mon, 20 Feb 2023 22:07:46 -0500
Received: from mail-pl1-x632.google.com ([2607:f8b0:4864:20::632])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1pUJ0K-0000mt-2P
 for grub-devel@gnu.org; Mon, 20 Feb 2023 22:07:45 -0500
Received: by mail-pl1-x632.google.com with SMTP id l15so4699555pls.1
 for <grub-devel@gnu.org>; Mon, 20 Feb 2023 19:07:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to;
 bh=rWfpfwCFveAaGguv1xEG8PPBnZtvZxExH+jjyzWIaUY=;
 b=LVdQP1GnDRJ/IGWC7Y/YO60Kj+whgNEQcWpz7dqMxv5aG0N/Ma6a6OkYIca3OtViVZ
 aW5MrzAygg4EYHzaHvS6+SqXdSenVAiwDw8JQrq5N9OWoWhG+oJcGUg/hXclROKjqSrR
 goJ8t1rMp7b3oMiD0nvXChOuBSuXKCfNWBoH5XsTmPfq8/07RBYVEbdNgxbiquVOywhL
 /P6DksDzQUhj8JNxZssrTn8MEbIv7GRvEZKaBEqTXZVehosouD6z0x8AliBq53QszThX
 nmgopl0CXdV2GX6lVzcLSuT+hQ8fEMeD0aGVHjcItTzzWJH9mLYj76CwfHShHeO+rF4+
 xgFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to;
 bh=rWfpfwCFveAaGguv1xEG8PPBnZtvZxExH+jjyzWIaUY=;
 b=N89K1QV8Kk2lrMqIYzu6MjLojOxAga12PUTSxh5kxQrBxvLY+AfV7ZbT9LDSK6pbvI
 U4d2IuYu+BHdKvlhEt5khniGYvvz4x461wUI6wvQBzaS5pX/ejYGmh48lFlcrUpc/GHP
 Pvzgi2kHTBkaCO7I/2ax13BN5+IFQ4qRLvUeL2hi76zbLcqKvYDQMVb0rpA74nBJzbZb
 Ce2eLMnWnLBAH4j5oMnGbN5ctsGmGDGToWJg47+CrC92xyu5E5CTyal31OW/suHEBbYu
 7nAbvC/4/6lYoMXmMZ1y6S1mEO+7vVA9OtI+prk9VqWns3G7ElFVNpSn7rUcJeqJlIT5
 3SCQ==
X-Gm-Message-State: AO0yUKUVAPcwgCwSSdSrjLTjY8dIjFJvYVkCiUeXYDKR3wpDxvuUrJ1M
 jC/kKkCiSfxViF7loC8Ow9ZU2A==
X-Google-Smtp-Source: AK7set9m7wvcvCE+Dj3zv3hiDFuaENZVnUSypoiC2JhKFQKrOrRZ5lY6QUL7rl3cj81DhLeQVWJXCw==
X-Received: by 2002:a17:902:d2c2:b0:198:b284:c2ca with SMTP id
 n2-20020a170902d2c200b00198b284c2camr7244502plc.51.1676948858754; 
 Mon, 20 Feb 2023 19:07:38 -0800 (PST)
Received: from crass-HP-ZBook-15-G2 ([37.218.244.251])
 by smtp.gmail.com with ESMTPSA id
 u2-20020a170902bf4200b0019a7d58e595sm8658636pls.143.2023.02.20.19.07.36
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 20 Feb 2023 19:07:38 -0800 (PST)
Date: Mon, 20 Feb 2023 21:07:28 -0600
From: Glenn Washburn <development@efficientek.com>
To: Robbie Harwood <rharwood@redhat.com>
Cc: grub-devel@gnu.org, Daniel Kiper <dkiper@net-space.pl>, Peter Jones
 <pjones@redhat.com>
Subject: Re: [PATCH v6 09/14] gdb: Add more support for debugging on EFI
 platforms
Message-ID: <20230220210728.038264c1@crass-HP-ZBook-15-G2>
In-Reply-To: <jlgmt58kso9.fsf@redhat.com>
References: <20230110215041.1247699-1-development@efficientek.com>
 <20230110215041.1247699-10-development@efficientek.com>
 <jlgmt58kso9.fsf@redhat.com>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 4.1.0 (GTK 3.24.34; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::632;
 envelope-from=development@efficientek.com; helo=mail-pl1-x632.google.com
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
X-List-Received-Date: Tue, 21 Feb 2023 03:07:46 -0000

On Mon, 20 Feb 2023 15:06:46 -0500
Robbie Harwood <rharwood@redhat.com> wrote:

> Glenn Washburn <development@efficientek.com> writes:
> 
> > If the configure option --enable-efi-debug is given, then enable the
> > printing early in EFI startup of the command needed to load symbols
> > for the GRUB EFI kernel. This is needed because EFI firmware
> > determines where to load the GRUB EFI at runtime, and so the
> > relevant addresses are not known ahead of time.
> 
> Does this actually need to be configurable as opposed to always
> enabled where applicable?  I would want to turn it on in distro
> builds, much like the similar patch we carry is.

Daniel suggested to make it configurable, originally it wasn't. I could
see someone annoyed with the flash of text and rather have it disabled.
Personally, I don't care much. I don't think it makes sense to have the
gdbinfo module configurable, it should always be enabled (which it
isn't currently).

Also, Daniel was concerned about this breaking silent boot. How does this affect things for you?

> > This is not printed when secure boot is enabled.
> 
> This will mean that any debugging first requires disabling secureboot.
> That's potentially annoying and I'm not sure I see a security benefit
> to doing so.

This was also requested by Daniel, and I have no preference. I confess
to not seeing a security benefit also. It also seems reasonable to
think that it might. Perhaps Daniel has something specific in mind.

Glenn

