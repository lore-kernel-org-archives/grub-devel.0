Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nXsvl-00040w-FE
	for mharc-grub-devel@gnu.org; Fri, 25 Mar 2022 19:01:17 -0400
Received: from eggs.gnu.org ([209.51.188.92]:43054)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <chris@colorremedies.com>)
 id 1nXsvi-00040o-BR
 for grub-devel@gnu.org; Fri, 25 Mar 2022 19:01:16 -0400
Received: from [2a00:1450:4864:20::12c] (port=40663
 helo=mail-lf1-x12c.google.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <chris@colorremedies.com>)
 id 1nXsvf-000295-G3
 for grub-devel@gnu.org; Fri, 25 Mar 2022 19:01:14 -0400
Received: by mail-lf1-x12c.google.com with SMTP id t25so15675673lfg.7
 for <grub-devel@gnu.org>; Fri, 25 Mar 2022 16:01:11 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=colorremedies-com.20210112.gappssmtp.com; s=20210112;
 h=mime-version:references:in-reply-to:from:date:message-id:subject:to;
 bh=pSD64XSTym3zfzEc2561zcpi27UEJIdBG+3M1aQbJ0c=;
 b=DCx+cPbwEudcdE5b2vviLfzSMQsVOqv1eyBt8v6ZFTcPdiBjFZm9zdb8KX2MExWdzR
 RLbMIIKqhrTxWLgzoBPFaRR7/Pj9tD9gYAFtTNAf1oE2uras8jsa16JYf8R/UPdf3gYM
 jaPa4RoYlKjtA9Q9rl/rzSJbHExgrU1elSos1z+yNU3CHGfxJ3smznAzRNbiBM5BUGv6
 2pyd4F8yPR1LaYtFkwrM7p2xcEIMzxlpSEzkbrVZ36hyVG7ckCG8dlSdliucQy8cWEEo
 D/YCTcm51WUM9vFH68Z76PKpYqTYQ1z9seZ08zbmcgccFPP/3VDh0xLlULzOdiuvK55n
 F+Eg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:mime-version:references:in-reply-to:from:date
 :message-id:subject:to;
 bh=pSD64XSTym3zfzEc2561zcpi27UEJIdBG+3M1aQbJ0c=;
 b=olA2iHwXgRS2skkYQu/SiQfbHHu/Lo+vb3f2iLxB7LudG1vCMiCTrkLK7hh0ng4yAT
 M162LTJbBW2xV7+q03+1DADnwvnZEi0bJM3vJ4wszVTFF0Jee592GdIPXstD7slopfXk
 8z5+JtRLPIyJBkB/DOiLW9vvy7x7+xMmf90HdiD34uMUOkGYAM2P95DS9RMswL33NCl4
 OA2QLdIz+Fb9eRbjZ+wPoaXedwnz90g3Wbtm4ureDoTSAeIijVPyydBXkFcJhzjIbtUU
 0cKkDGjh0GgrAccfHt9C+3ZO8VENA2ro3tEEXwcOiKB6UNVl6AL+XpCN61/rOFjE1j2O
 jplA==
X-Gm-Message-State: AOAM5328EziB+/MSqZFJX3PznXAoW8cA8UgzJL6it8QQ6aUx6f+h9Aj5
 szCUmocgL6PjeAXg5EIJAT3sDSHAcXj3Tdq0OCwbUjXMO90SG1TB
X-Google-Smtp-Source: ABdhPJyqDEVv5wyiu0CS4X4H4w23/w6yWMhxHl6my/KYTXSlAWA6BiavAwRWoA4ofKwiCWUMwAc5Fkft1vtF5lnNOmA=
X-Received: by 2002:ac2:5bcb:0:b0:44a:1fd6:6b14 with SMTP id
 u11-20020ac25bcb000000b0044a1fd66b14mr9821440lfn.186.1648249269265; Fri, 25
 Mar 2022 16:01:09 -0700 (PDT)
MIME-Version: 1.0
References: <CAJCQCtQFFYgrNy2yO8b3qm0F0cvKsUjojhz00GwmYeCABmEkfw@mail.gmail.com>
 <CAJCQCtTRRxu+WWv_6KXXDhO-tzW27Tc+09fi0ocPEaG-wRd+wg@mail.gmail.com>
 <CAEaD8JPum1h2bFVZrVrRykUetCAtc9bLW3N9m1Q2Q_G_0kt8oQ@mail.gmail.com>
In-Reply-To: <CAEaD8JPum1h2bFVZrVrRykUetCAtc9bLW3N9m1Q2Q_G_0kt8oQ@mail.gmail.com>
From: Chris Murphy <lists@colorremedies.com>
Date: Fri, 25 Mar 2022 17:00:52 -0600
Message-ID: <CAJCQCtQzK-3U+EgOvGKyJD0Qwi4aCLxwFyYbZswuerX5V0fKUA@mail.gmail.com>
Subject: Re: How to boot Windows when Bitlocker enabled with key sealed in TPM
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="UTF-8"
X-Host-Lookup-Failed: Reverse DNS lookup failed for 2a00:1450:4864:20::12c
 (failed)
Received-SPF: pass client-ip=2a00:1450:4864:20::12c;
 envelope-from=chris@colorremedies.com; helo=mail-lf1-x12c.google.com
X-Spam_score_int: -4
X-Spam_score: -0.5
X-Spam_bar: /
X-Spam_report: (-0.5 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, PDS_HP_HELO_NORDNS=0.659, RCVD_IN_DNSWL_NONE=-0.0001,
 RDNS_NONE=0.793, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=no autolearn_force=no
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
X-List-Received-Date: Fri, 25 Mar 2022 23:01:16 -0000

On Fri, Mar 25, 2022 at 2:32 PM Vladimir 'phcoder' Serbinenko
<phcoder@gmail.com> wrote:
>
> On Fri, Mar 25, 2022 at 9:14 PM Chris Murphy <lists@colorremedies.com> wrote:
> >
> > For all practical purposes, this is functionally the end to dual boot
> > in GRUB, if there is no work around, e.g. bootnext. Is that the
> > direction GRUB maintainers want to go in?
> Why don't you just update TPM with new values? Then it will get
> unsealed when booted through GRUB

How?

The key is sealed in the TPM so first we need to get the key in order
to (re)seal it with new PCR values. Correct? So we somehow need a way
to boot only the Windows bootloader in order for measured boot to
unseal the key, and then we'd need to somehow measure
shim+grub+windows bootloaders together in order to seal the key with
the new values for those three bootloaders used in that sequence. I
have no idea if that's practical at all.

The recovery key is not the one sealed in the TPM, they are separate
keys in separate "keyslots".


-- 
Chris Murphy

