Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1kKIOJ-0003HV-Ne
	for mharc-grub-devel@gnu.org; Mon, 21 Sep 2020 05:45:47 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:43914)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>)
 id 1kKIOH-0003Fh-P3; Mon, 21 Sep 2020 05:45:45 -0400
Received: from mail-ej1-x641.google.com ([2a00:1450:4864:20::641]:35274)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>)
 id 1kKIOG-0003Kg-1x; Mon, 21 Sep 2020 05:45:45 -0400
Received: by mail-ej1-x641.google.com with SMTP id u21so16810731eja.2;
 Mon, 21 Sep 2020 02:45:42 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
 h=mime-version:references:in-reply-to:from:date:message-id:subject:to
 :cc; bh=woKsbpHGyP+w6jOR9RPh9uVna5vuZGy7uVczlomnXOU=;
 b=c5BfDIpizbsSONcDnsdpv/niHFyw/W+GISMWtUOqN4sm8PsDl7VBkvoqBij8waA16S
 L+a+BqGY/AsoCziQsapIYGn7hPcuqQcpJvrGuH10XQoLzH8uxX1FH8usSWYya/sF/ZSe
 a3nUTuz6L+3MQ1Uq0jiNoQjnR2scYH48UQGI4LJhe1bNqSzQbtgaGKkR9nWfcPF1FSGM
 LdqB1LFs+w35te1gtRJaVgIL90uqwIyaJMzQI1yagzd8YECBlZrGZYpgVjcEl+4bRBsJ
 /hYeodnCU9lkHH37HYCBoxUkTdVhCbFsPhJdLq4wd+FWazL5r6mx/55AUBIk/9WcNs3G
 IVkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:mime-version:references:in-reply-to:from:date
 :message-id:subject:to:cc;
 bh=woKsbpHGyP+w6jOR9RPh9uVna5vuZGy7uVczlomnXOU=;
 b=EINsdJKB8iizHiHPXsq2aLy+Rmuo1D9BuRi1fFboTMXUWhEUDVRV256jw7NOE/oU1z
 dbQri6DT56Ss7Xkzd2RZk2w4yEEMBXYJ2NWpysLr2kvOx+k5lL6hIqDiJ1cS8RjDTN2X
 5bAJ7ZjM6F1RQ8xr3c0q8adrO9SwCPE5KcCdsqOZY+SXr4xJaAMA8f+DXZESU+2LNUVC
 H1Dtmw9VsXbAx9JWBQNXRrAAjQoDpm1rOpv09euLvls+PWlNUuSFnQcpPT7xVhA7JFIn
 QHFqWJGkxEqYDcl2QARNc4b9QLq0ujHs6W0n5c2wwUMKnVeLmV+xDQ/Lr6tRX6kQLvmL
 MA6w==
X-Gm-Message-State: AOAM532iNpG9UVWu0AcGB0yux+J51sd472vY4mWridFHazO7IqNTU5RV
 OS+I4pftdZhuTuFDC1Yg4EoWXD4ezf9aR3nTG28=
X-Google-Smtp-Source: ABdhPJzpNFXD5MfPbZYDoDz7Zc/4F0yhVCwzPHLZ83Z0UoL4bJxbgZ7vNB9r7K4ihyqlIUXzpe6STmwAIUL10m1UjT0=
X-Received: by 2002:a17:906:ae45:: with SMTP id
 lf5mr47495937ejb.339.1600681540889; 
 Mon, 21 Sep 2020 02:45:40 -0700 (PDT)
MIME-Version: 1.0
References: <VE1PR04MB67027E976A4DC0DF84F0E337903A0@VE1PR04MB6702.eurprd04.prod.outlook.com>
In-Reply-To: <VE1PR04MB67027E976A4DC0DF84F0E337903A0@VE1PR04MB6702.eurprd04.prod.outlook.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Mon, 21 Sep 2020 11:45:28 +0200
Message-ID: <CAEaD8JOh9RjJRaiUgqfgKQY9Cit_npQTfFFtKnQL-Bwxn4=QJA@mail.gmail.com>
Subject: Re: grub-mkstandalone Error
To: Wasim Khan <wasim.khan@nxp.com>
Cc: "grub-devel@gnu.org" <grub-devel@gnu.org>,
 "bug-grub@gnu.org" <bug-grub@gnu.org>, 
 "help-grub@gnu.org" <help-grub@gnu.org>,
 "commit-grub@gnu.org" <commit-grub@gnu.org>
Content-Type: text/plain; charset="UTF-8"
Received-SPF: pass client-ip=2a00:1450:4864:20::641;
 envelope-from=phcoder@gmail.com; helo=mail-ej1-x641.google.com
X-detected-operating-system: by eggs.gnu.org: No matching host in p0f cache.
 That's all we know.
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
X-List-Received-Date: Mon, 21 Sep 2020 09:45:46 -0000

On Mon, Sep 21, 2020 at 10:53 AM Wasim Khan <wasim.khan@nxp.com> wrote:
>
> Hi,
>
> I am facing below error while generating standalone image if I use Linaro GCC 7.4-2019.02 toolchain.
>
> $ grub-mkstandalone --directory=./grub-core -O arm64-efi -o grub.efi --modules "tftp net efinet gzio linux efifwsetup part_gpt part_msdos font gfxterm all_video" /boot/grub/grub.cfg=./grub.cfg
> grub-mkstandalone: error: relocation 0x113 is not implemented yet.
This is relocation R_AARCH64_ADR_PREL_PG_HI21
The weird part is that I implemented it back in 2016. Can you retest
with official source?
>
> Above command works fine if I use linaro-5.4.1 toolchain.
> Can somebody please help to know why the issues is coming with newer toolchain (like GCC 7.4-2019.02) and any fix for that ?
>
>
> Regards,
> Wasim
>


-- 
Regards
Vladimir 'phcoder' Serbinenko

