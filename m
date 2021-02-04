Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1l7Yl3-0007CG-QX
	for mharc-grub-devel@gnu.org; Thu, 04 Feb 2021 02:08:54 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:44710)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <petr.vorel@gmail.com>)
 id 1l7Yl2-0007C8-Hs
 for grub-devel@gnu.org; Thu, 04 Feb 2021 02:08:52 -0500
Received: from mail-wm1-x331.google.com ([2a00:1450:4864:20::331]:35673)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <petr.vorel@gmail.com>)
 id 1l7Yl0-0000sV-JZ
 for grub-devel@gnu.org; Thu, 04 Feb 2021 02:08:52 -0500
Received: by mail-wm1-x331.google.com with SMTP id e15so2053744wme.0
 for <grub-devel@gnu.org>; Wed, 03 Feb 2021 23:08:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
 h=date:from:to:cc:subject:message-id:reply-to:references:mime-version
 :content-disposition:content-transfer-encoding:in-reply-to;
 bh=rF7D2ZUuxwHj1acpVoNB3iVyJfwoQ5lT+i+gYtQwBCw=;
 b=UlTMsAPpg4qNyiG8RwY+FuBTsxlu0a5zDz8SYXSPD2t9+Fqa9kjAF9/z/Q3yBoAStG
 7yJd/D1HWIg3Cjn8DRQy8e1K09TTwLJfKl2mxvkVctF8K8p68xWAUKH1B6AfGNTwdPYu
 Wb/6/WmN/0YAG5ckqexlVsg3yBvmPGF8anYqjXfK6qrQPCpguKZRLYU4cqcRxT6dMIWD
 4Q2jJjHBibGb49HZqdeI5eTjhbeK6UJSB3CvGHVSJKNG0p0pglsMHU7BqaE/61JxLafy
 rhITuuMZhRinMSG7STvyimY+S3TLJzybjiIpHakQAXushjHI1+rgVNk1qu9fplOb2DJj
 dbQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:date:from:to:cc:subject:message-id:reply-to
 :references:mime-version:content-disposition
 :content-transfer-encoding:in-reply-to;
 bh=rF7D2ZUuxwHj1acpVoNB3iVyJfwoQ5lT+i+gYtQwBCw=;
 b=MiBgMcYKoa7Pv73SV1FGVyT0VQQtiffo7L52yCsZlmyAjdud0tWujuI4bHYy0EdMaG
 1rlO/My/GifjMDq4IEjyaz4T9JtHViDQZxPLJHiAQivjcYWv1SOsj2yyhz3cTc3nnh57
 NJ2TZ5yBeVmroQUXzxRt110KbpJxZfoQ+MYjTLUU7QeSxpOisMxkov8pPT+9CwJl0kc3
 oEHUWVxQk68Ml+AypnZFZJLFDILjGLGQJwWJNGgEYvNw5J4VgXtCiE0uu/T84UaZWyVb
 WpztJxR2MUg+xsY0TCDzVRGbUP6rUjS73w9VsKG+LTH15UnQDhQcTa5xqidI2uapgBDV
 yUAA==
X-Gm-Message-State: AOAM530KkyXgJatZVx+SVh2IZ5Qxc7s4KEi8YcwS3FaOXJTCntdx55Uz
 SSAc5EbZboqE9enEoLnp9NZ/2vU7DwPEPw==
X-Google-Smtp-Source: ABdhPJx56feHHexKwW91dGp8SeMInLM3jFsIAPflOiEwedx2Gs8vhK3YW3aZVtPAjebooeRknEPjLQ==
X-Received: by 2002:a7b:c08f:: with SMTP id r15mr6107473wmh.22.1612422528230; 
 Wed, 03 Feb 2021 23:08:48 -0800 (PST)
Received: from pevik ([62.201.25.198])
 by smtp.gmail.com with ESMTPSA id w4sm7103903wrt.69.2021.02.03.23.08.47
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 03 Feb 2021 23:08:47 -0800 (PST)
Date: Thu, 4 Feb 2021 08:08:45 +0100
From: Petr Vorel <petr.vorel@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Petr Vorel <pvorel@suse.cz>, Patrick Steinhardt <ps@pks.im>,
 Daniel Kiper <daniel.kiper@oracle.com>
Subject: Re: [PATCH 1/1] docs: luks2: Mention key derival function support
Message-ID: <YBudfdNtJpj2sojK@pevik>
Reply-To: Petr Vorel <petr.vorel@gmail.com>
References: <20210203110219.11390-1-pvorel@suse.cz>
 <3930b875-1777-f654-78b9-26101898515c@molgen.mpg.de>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <3930b875-1777-f654-78b9-26101898515c@molgen.mpg.de>
Received-SPF: pass client-ip=2a00:1450:4864:20::331;
 envelope-from=petr.vorel@gmail.com; helo=mail-wm1-x331.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Thu, 04 Feb 2021 07:08:52 -0000

Hi Paul, Patrick,

> Dear Petr,


> Thank you for your patch.
thanks for your review!

...
> > -before this command can be used.
> > +before this command can be used. For LUKS2 only the PBKDF2 key derival
> > +function is supported (Argon2 is not yet supported).

> Nit: I’d get rid of the parentheses.
That's indeed better, thanks!
Sending v2 so that maintainers does not have to amend the patch.

Kind regards,
Petr

> > For LUKS2 only the PBKDF2 key derival function is supported, as
> > Argon2 is not yet supported.

> Either way:

> Acked-by: Paul Menzel <pmenzel@molgen.mpg.de>


> Kind regards,

> Paul

