Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1knj6O-0004Un-EC
	for mharc-grub-devel@gnu.org; Fri, 11 Dec 2020 09:08:56 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:35672)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1knj6N-0004T7-BU
 for grub-devel@gnu.org; Fri, 11 Dec 2020 09:08:55 -0500
Received: from mail-ej1-x642.google.com ([2a00:1450:4864:20::642]:43107)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1knj6L-0003Sa-RR
 for grub-devel@gnu.org; Fri, 11 Dec 2020 09:08:55 -0500
Received: by mail-ej1-x642.google.com with SMTP id jx16so12492376ejb.10
 for <grub-devel@gnu.org>; Fri, 11 Dec 2020 06:08:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
 h=mime-version:references:in-reply-to:from:date:message-id:subject:to
 :content-transfer-encoding;
 bh=Xzgim7KYVcDPAhuXDRRN0oNDI7aqCj1gFrg65ldhC9s=;
 b=UaSYLlkeTrRwDiXwdQCqFVShIjlVVEcaUu5p5i+UWgzNY41jT6N3LbBDDyAQ1vABv5
 gGJPmML6b54+MiceW53Yn/OMqTwM0vreyow3k+i6NXFV2kXotterT9fSEokQQeVZtM3U
 DBnJKuizltNTLF8n61636MjbAzG2mL2aCn3z73S6PSx0ZElC/MLr7dFnWdntNCeDjHfj
 552kbHhvmXZZwpq2PNduRuRE6ZpPqDEg8YvkyflVPI1XOsFF0sReOQNZ3mZtAgEp5BqE
 EfuhlOUXy7HyTsmyNCm+sq1e0BmvERDqbCqYxGuYb6MbpIHvqIkDzLWYFqh1MH9P9jXv
 cRuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:mime-version:references:in-reply-to:from:date
 :message-id:subject:to:content-transfer-encoding;
 bh=Xzgim7KYVcDPAhuXDRRN0oNDI7aqCj1gFrg65ldhC9s=;
 b=HzsAH1fyALO+EJuxauz/r5yIgDJOfqhAwDJuua1cGV+kt+fyQtkDswqC/Wa0rjzypt
 OvXseTIjJ4kHXL3aK0FEIT7vu5h5ZHuqxWDOaCWwtzji71hKXDqTVDpLSu7OLH49edzQ
 hhss5M0nX0HwL9ghPW/1Th2olnsCDuIDyIAoQ1DWVsL4qeMRvkMYN7ZsuBGX5p0ig/MX
 UJ4nKjPaErmVH/NhMb0bTyyQFxS0Mn7opI8qL9g8mWx2Ce21m5963VTkuT0vAaA1jk2s
 xpCGJ5YGa4j9yc+BIHuR52th+1cEntr7qHAWkfvas/7PqQtPlEjhbn026OMud+qmDOZ9
 K0ew==
X-Gm-Message-State: AOAM530uniKJ4JuiVw0tdeHGfehz5ZRFnQf19CawpOYz3Q4gvT57/uCX
 Uppe+qa7YAebNr31BcpwJ/oxDWK3qTXAny6ucGsRokHYpv+HmQ==
X-Google-Smtp-Source: ABdhPJy8waCwLV8pEqI+B6K3ET4t/r6yYZOYPBorNCXq/dao79xeMtiG0lstpVJ26ezlxzkss/2OnBGDqtYU4WMXi6Q=
X-Received: by 2002:a17:906:4304:: with SMTP id
 j4mr10760543ejm.304.1607695731350; 
 Fri, 11 Dec 2020 06:08:51 -0800 (PST)
MIME-Version: 1.0
References: <20201106134816.1202249-1-javierm@redhat.com>
 <8546ac2a-2a89-9fc2-3f6e-2aa27b56267f@redhat.com>
In-Reply-To: <8546ac2a-2a89-9fc2-3f6e-2aa27b56267f@redhat.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Fri, 11 Dec 2020 06:08:40 -0800
Message-ID: <CAEaD8JOxYrqF04UCeV+GVP9qsQi4KH5FCMfwQYiYah5vP_4xFQ@mail.gmail.com>
Subject: Re: [PATCH] at_keyboard: Fix keyboards that report IBM PC AT scan
 codes
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2a00:1450:4864:20::642;
 envelope-from=phcoder@gmail.com; helo=mail-ej1-x642.google.com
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
X-List-Received-Date: Fri, 11 Dec 2020 14:08:55 -0000

On Fri, Dec 4, 2020 at 5:53 AM Renaud M=C3=A9trich <rmetrich@redhat.com> wr=
ote:
>
> Hi,
>
> Testing the proposed patch on my old Asus N53SN in Legacy failed: as soon=
 as at_keyboard is selected, the keys are corrupted and it's impossible to =
do anything.
>
> Digging into this, it appears that query_mode() returns 2 (so set2 needs =
to be used), but in fact internally the keycode are the ones expected by se=
t1.

This is because the patch doesn't take into account that controller is
in "translate" mode.
@Javier Martinez Canillas : Can you make your patch check whether
KEYBOARD_AT_TRANSLATE is set ?

