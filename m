Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lWxpl-000653-9c
	for mharc-grub-devel@gnu.org; Thu, 15 Apr 2021 04:58:45 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:52094)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <rosen644835@gmail.com>)
 id 1lWxpk-00064m-1P
 for grub-devel@gnu.org; Thu, 15 Apr 2021 04:58:44 -0400
Received: from mail-wm1-x32e.google.com ([2a00:1450:4864:20::32e]:36581)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <rosen644835@gmail.com>)
 id 1lWxpi-0007Tf-4E
 for grub-devel@gnu.org; Thu, 15 Apr 2021 04:58:43 -0400
Received: by mail-wm1-x32e.google.com with SMTP id
 o9-20020a1c41090000b029012c8dac9d47so4764019wma.1
 for <grub-devel@gnu.org>; Thu, 15 Apr 2021 01:58:41 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
 h=from:to:cc:subject:references:date:in-reply-to:message-id
 :user-agent:mime-version:content-transfer-encoding;
 bh=I8skvZ1YIVO67SpE2dz4ZDvJQKtICSq6RoYTj9UmxjU=;
 b=VC2OmrBBtHUOO4HXTV7TZvowPrRF5imvSBvlE5dxBB3b4PfygwZHK/t0DQ+zb/zkU+
 wEgKNDKGYDjSbg4b6e2dh5HqbPATVK49N84HNh6nj469rEO1yQhQLPq8XIvFtUn+Ztrb
 18EO3NqGy3nFGNMAsAPdOSFG9miXaKwZqKmx8sUd1yMuBIG5QjhTGHwqFnlRR14469xQ
 Zo7HDrrkop7mOphmSKF4byukcClVuMqdFcUZvZDRwSUHk1zzpAHHK8HN73ZwIeqQfUFp
 Al7rIrRdovUT9TbRufhMzaWXJAphfh2IHiq0YOgk+FRKZTEXAZnw4V6I8bspAnLcnLqA
 kFuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:from:to:cc:subject:references:date:in-reply-to
 :message-id:user-agent:mime-version:content-transfer-encoding;
 bh=I8skvZ1YIVO67SpE2dz4ZDvJQKtICSq6RoYTj9UmxjU=;
 b=OnVa7guEzTaw4BFqJDDlmppH3t2D3+9guBjLybVzpXgUQEVRyApL5Ef9AQsAnb/+sr
 AhdUCclkRKJSNj0BEmpEEiTCfQRnxgDPTaiQFUtH5xRUZvkvv5G6T7PNA5JE3pBLy2Gi
 6akEUrll+EalCOeA4zQyc1YifUowAnaMfhiKTYgR57hb3dw8uw6mXrekd4wsXMttE3EU
 fn4uOpLSDVGlWCgCjN0t50A5x9Eydsy7DzjioBitjdYWHxRpVYhUKNzFx6dcbcuOG1dd
 hSoe8C+6CvZ/mqPl+NP+Y/ExjepviaZrar52q878Fw6uEZ04qb5HEhdPM57A936Vq0Mc
 ganQ==
X-Gm-Message-State: AOAM531ewFyHrAKzUo54hdaGjQD53ZYkejeYnu8nGdumZg1aG/sCRXAf
 gskTxEhcPjkDSr0hGjlPheg=
X-Google-Smtp-Source: ABdhPJy20tt/xcAIqWfdtMa6Bfe039zK/1rrBX/T9We45WLLNjE59jmwxqKn/vLmissrGqK4W8PTdw==
X-Received: by 2002:a7b:c098:: with SMTP id r24mr2044762wmh.179.1618477119938; 
 Thu, 15 Apr 2021 01:58:39 -0700 (PDT)
Received: from unfall (107.194.158.146.dynamic.jazztel.es. [146.158.194.107])
 by smtp.gmail.com with ESMTPSA id
 a15sm1942127wrr.53.2021.04.15.01.58.38
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 15 Apr 2021 01:58:39 -0700 (PDT)
From: =?utf-8?Q?Miguel_=C3=81ngel_Arruga_Vivas?= <rosen644835@gmail.com>
To: Daniel Kiper <dkiper@net-space.pl>
Cc: grub-devel@gnu.org,  Glenn Washburn <development@efficientek.com>
Subject: Re: [PATCH 0/1] PRI* translation issues.
References: <20210403133333.25955-1-rosen644835@gmail.com>
 <20210408124006.c53jdut2xtcdtapd@tomti.i.net-space.pl>
Date: Thu, 15 Apr 2021 10:58:38 +0200
In-Reply-To: <20210408124006.c53jdut2xtcdtapd@tomti.i.net-space.pl> (Daniel
 Kiper's message of "Thu, 8 Apr 2021 14:40:06 +0200")
Message-ID: <87im4nzzy9.fsf@gmail.com>
User-Agent: Gnus/5.13 (Gnus v5.13) Emacs/27.2 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2a00:1450:4864:20::32e;
 envelope-from=rosen644835@gmail.com; helo=mail-wm1-x32e.google.com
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
X-List-Received-Date: Thu, 15 Apr 2021 08:58:44 -0000

Hi,

Daniel Kiper <dkiper@net-space.pl> writes:

[...]
> Signed-off-by: Miguel =C3=81ngel Arruga Vivas <rosen644835@gmail.com>
>
> I can add this for you before committing the patch.

That'd be great, thank you.

>> I added a description of the change there too instead of only making
>> the reference to the manual, but certainly I don't know what SOB means
>
> Great! Though I will tweak it a bit before committing.

Thanks again. I'm not a great writer even on my mother tongue, any
improvement is always welcome.

[...]
>> I wasn't quite sure about this, as the column count goes high on my
>> Emacs, should I remove some indentation?  Perhaps three lines could be
>> another compromise with N_ and rel_info on separate lines as the other
>> code?
>
> Yep.

Which one of the three options do you mean? In any case, it goes without
saying that I'm thankful to any tweak performed before pushing the patch
to the working branch.

Best regards,
Miguel

