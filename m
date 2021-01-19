Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1l1tAB-0004CG-LY
	for mharc-grub-devel@gnu.org; Tue, 19 Jan 2021 10:43:23 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:60548)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mattst88@gmail.com>)
 id 1l1tA3-00048a-ML
 for grub-devel@gnu.org; Tue, 19 Jan 2021 10:43:17 -0500
Received: from mail-ej1-x62e.google.com ([2a00:1450:4864:20::62e]:45380)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mattst88@gmail.com>)
 id 1l1tA1-000627-LI
 for grub-devel@gnu.org; Tue, 19 Jan 2021 10:43:15 -0500
Received: by mail-ej1-x62e.google.com with SMTP id ke15so21441624ejc.12
 for <grub-devel@gnu.org>; Tue, 19 Jan 2021 07:43:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
 h=mime-version:references:in-reply-to:from:date:message-id:subject:to
 :cc; bh=nasR8fC+GTm0OugqjMn2mkK+UlhyETQ70S2srPloynY=;
 b=BZBkCVPH/4DuAcfANQDL+WCkLws5C38jvVP/xmoqxZ0UMVAr8Gu07NcQkss5RIvgQb
 Mlt5urvAND6uadRSW+Uv2hiADISHwRR5k3WVO1KSQKF3G5wOBLUAqI3nKExZn8Pgq/uB
 yMkRhsKCVH72JS79wkhWbBIm6syIUhkrxKN8JoJBMns/3UnQ73vs7do7cDmy2zu5oK3p
 ymtGlV1bwEi1Cnb0fStN16CWfdAxk5jplSFhsKADlsZSHWD7zVjo//EbrtiMhCiz3sRs
 nzPMCFmhmZ+T5dJ0QnnsNiQD43kPgWT/tjd8ObTJrBO58T4Y6lJyoV9PYZ9ep08pmiDn
 LC+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:mime-version:references:in-reply-to:from:date
 :message-id:subject:to:cc;
 bh=nasR8fC+GTm0OugqjMn2mkK+UlhyETQ70S2srPloynY=;
 b=ZjdiEqmADWI/r61gPzEzKVpopmPeDenta3zxdF2ZZEOD3pkIegrQw0rIsbND1OnyPM
 AFJeX8upHrb2f/MzO79/ifxu7PvZnYRVbCv3otYUbqXYnzdSZBYzci9V48kFHV1GxkTF
 mhu0h0sO/dpJ3IJbzj23YhcrW89TuLu/ACAZlSzi0L/BktjlIie6EbbMCrZXmQWEDWoP
 pcfEi2JDj/r1MtEejiZD5zfkNMqZQCrE1czQ2p7yYphmsk10SH99jcDXQvr8RGT4YUpA
 08wRT6pkhCXcWJCr/wP7eYoe7NbNjJ/1+rNF5Bo1KkNBaSyvMfCM4C0UwobuM0jLd8Hb
 HmCg==
X-Gm-Message-State: AOAM5328++H9DWT43ZrOdr32GZ18A58WlmxVXfCRHBEhpsc6wKRwQ9QG
 RM32PtBu2xVvaugUqJTnB34HRxSxyuFVrsYRhV8SOU9v
X-Google-Smtp-Source: ABdhPJxgzZAxpHn/i6leG1VF8soDXbbfLonvnHFYQmbppngcqyYk/GOXNk8tT01R9mJZCnpsBwAPRPZDUbnM2gN4UWM=
X-Received: by 2002:a17:906:4302:: with SMTP id
 j2mr3375799ejm.217.1611070990806; 
 Tue, 19 Jan 2021 07:43:10 -0800 (PST)
MIME-Version: 1.0
References: <eadc4bcd89070ec5468a9224bbf5fdb708d3d269.1583866610.git.ps@pks.im>
 <20210119000758.GA178434@pevik>
 <CABqXoSd6joYErmLK8XPe5pt4Y_CNyFdtBdaLR8UNOfkRsGMPKg@mail.gmail.com>
 <YAbZR7Qvia/MAuVE@pevik>
In-Reply-To: <YAbZR7Qvia/MAuVE@pevik>
From: Matt Turner <mattst88@gmail.com>
Date: Tue, 19 Jan 2021 10:42:59 -0500
Message-ID: <CAEdQ38H6MW4e7sPtMO3CFeEr59Vx2y-6SL3YQXxGA73XuQ7ZAQ@mail.gmail.com>
Subject: Re: [PATCH v3 3/5] argon2: Import Argon2 from cryptsetup
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Dmitry <reagentoo@gmail.com>, Patrick Steinhardt <ps@pks.im>, 
 Daniel Kiper <daniel.kiper@oracle.com>
Content-Type: text/plain; charset="UTF-8"
Received-SPF: pass client-ip=2a00:1450:4864:20::62e;
 envelope-from=mattst88@gmail.com; helo=mail-ej1-x62e.google.com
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
X-List-Received-Date: Tue, 19 Jan 2021 15:43:17 -0000

On Tue, Jan 19, 2021 at 8:12 AM Petr Vorel <petr.vorel@gmail.com> wrote:
> Therefore postponing Argon2 to another release means users will have it in 2+
> years after 2.06 release (unless distros backport it).

Maybe we can have more frequent releases? Every two years is a pretty
artificial limitation.

