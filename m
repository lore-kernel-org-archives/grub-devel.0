Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lWxtG-0007m9-Pg
	for mharc-grub-devel@gnu.org; Thu, 15 Apr 2021 05:02:24 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:52870)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <rosen644835@gmail.com>)
 id 1lWxtE-0007m3-E8
 for grub-devel@gnu.org; Thu, 15 Apr 2021 05:02:20 -0400
Received: from mail-wm1-x332.google.com ([2a00:1450:4864:20::332]:44030)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <rosen644835@gmail.com>)
 id 1lWxtC-0001Bq-1x
 for grub-devel@gnu.org; Thu, 15 Apr 2021 05:02:19 -0400
Received: by mail-wm1-x332.google.com with SMTP id
 u5-20020a7bcb050000b029010e9316b9d5so11932152wmj.2
 for <grub-devel@gnu.org>; Thu, 15 Apr 2021 02:02:17 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
 h=from:to:cc:subject:references:date:in-reply-to:message-id
 :user-agent:mime-version:content-transfer-encoding;
 bh=SO6RlL8H4ZDyf0UYhXrlaoyFPPrzYcfkDKKiQ8PRrkE=;
 b=q42c99fSr7fzLaU19VstArJ1D8M/yOePqNwr66j1ileLSPxTdIaTesrPYYQvQNCL6h
 q+8qRwM6PoGrA7JlNS6BE3dN1DIhR506n7dMMZ/r+E3UFs02Z9ue9ga0g5Jbu/TfqrWm
 Yauv0IrDWOUGoRu98qR9gdF9r4HiHliLSQx6ncy/JPyVCQQIaOxGxvUid99Q5kyBuHjr
 wGXgmO5ELtyoC9pQWt9iK0YpqIh4bqSTx4cGdCh0MavM7ylGC47osTwmjCGr1mvv6Vo8
 9NG7i3NWvcnIHF/84Y+KaoEIZc3Z9ij9xcaytKTrL4iBZD4ueXYd0Vv3B+UjnNSjV9Yn
 /o+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:from:to:cc:subject:references:date:in-reply-to
 :message-id:user-agent:mime-version:content-transfer-encoding;
 bh=SO6RlL8H4ZDyf0UYhXrlaoyFPPrzYcfkDKKiQ8PRrkE=;
 b=EKmjgjLMCOogy2YTzuvK0RqAkOtcWlaSjGko2EA7e86KX+W306Ynqkc3uGtFVSO68q
 1ABMoV7XwTLgkjfO5RTgmM2V0lMpB9nF+5bnOGxKKOdQXFVl/UKJ9rkOP8YIvzX5MCah
 fLkSnlW30Q2yg5Ovh7MyAztUVB+EjAf4rFX9sptw2R4LSkkZmNJC99Im154zTunFZ5M7
 GstS7vWxlBzMwJ8Ydf6+OJTcqeJp4+cQGeBy/9NIdlLebE62e8Nnvdt3rRrgLm2/UV73
 WzhjIZmu1QGbM2n4+lMbw7/BkLBcNEqXY5bFmPzKgFPqJRiKOWQ+H5un/OtsfoHo7DFX
 JEbA==
X-Gm-Message-State: AOAM531/lI3NwI7yzEC1uFk5/CSBmW2OuangTUOh8Z057VO8kbmeoVAx
 BdDHoDKlHnCzYnMLoVBlkNXifqhHbV5IpQ==
X-Google-Smtp-Source: ABdhPJz4eXhv3f/Pga176KUAyDspu8kVKbBX/3xVVXg67b2UoqV8IMB83wNkOopYc8pbLYVeKDEQ5A==
X-Received: by 2002:a7b:cbc7:: with SMTP id n7mr2011293wmi.56.1618477336513;
 Thu, 15 Apr 2021 02:02:16 -0700 (PDT)
Received: from unfall (107.194.158.146.dynamic.jazztel.es. [146.158.194.107])
 by smtp.gmail.com with ESMTPSA id
 p18sm1929545wrs.68.2021.04.15.02.02.15
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 15 Apr 2021 02:02:15 -0700 (PDT)
From: =?utf-8?Q?Miguel_=C3=81ngel_Arruga_Vivas?= <rosen644835@gmail.com>
To: Mihai Moldovan <ionic@ionic.de>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH 0/1] PRI* translation issues.
References: <20210403133333.25955-1-rosen644835@gmail.com>
 <6e0264a8-68b7-d9a5-29f9-a3a0f83c6d46@ionic.de>
Date: Thu, 15 Apr 2021 11:02:14 +0200
In-Reply-To: <6e0264a8-68b7-d9a5-29f9-a3a0f83c6d46@ionic.de> (Mihai Moldovan's
 message of "Sun, 4 Apr 2021 00:12:02 +0200")
Message-ID: <87eefbzzs9.fsf@gmail.com>
User-Agent: Gnus/5.13 (Gnus v5.13) Emacs/27.2 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2a00:1450:4864:20::332;
 envelope-from=rosen644835@gmail.com; helo=mail-wm1-x332.google.com
X-Spam_score_int: -17
X-Spam_score: -1.8
X-Spam_bar: -
X-Spam_report: (-1.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001,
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
X-List-Received-Date: Thu, 15 Apr 2021 09:02:21 -0000

Hi,

Mihai Moldovan <ionic@ionic.de> writes:

> * On 4/3/21 3:33 PM, Miguel =C3=81ngel Arruga Vivas wrote:
>> Daniel Kiper <dkiper@net-space.pl> writes:
>> I have some doubts regarding this acryonym:
>>=20
>>> Could you add your SOB here?
>>=20
>> I added a description of the change there too instead of only making
>> the reference to the manual, but certainly I don't know what SOB means
>> in this context, sorry. :-(
>
> SOB means Signed-Off-By. See the -s flag to git-commit(1).

Thank you very much for the explanation; it makes total sense now.

Best regards,
Miguel

