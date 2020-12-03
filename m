Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1kkt6b-00023C-6X
	for mharc-grub-devel@gnu.org; Thu, 03 Dec 2020 13:13:26 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:41266)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <andy.shevchenko@gmail.com>)
 id 1kkrVb-0002YL-CO
 for grub-devel@gnu.org; Thu, 03 Dec 2020 11:31:07 -0500
Received: from mail-pl1-x632.google.com ([2607:f8b0:4864:20::632]:39003)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <andy.shevchenko@gmail.com>)
 id 1kkrVW-0000pX-SY
 for grub-devel@gnu.org; Thu, 03 Dec 2020 11:31:07 -0500
Received: by mail-pl1-x632.google.com with SMTP id p6so1428182plo.6
 for <grub-devel@gnu.org>; Thu, 03 Dec 2020 08:31:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
 h=mime-version:references:in-reply-to:from:date:message-id:subject:to
 :cc; bh=UUlsCpyemxPUGQpIBc3drhb3sc/Fkh4PtlzYbjVQNa8=;
 b=HZ6E/ni9UlGIxxR2BMbpyFFrvxiyLLK/RkdhroUMEVqnOWKmVXyd9TZmPMSfFUiNe2
 BCXQhAC+V52TJMomN/Y3bN74/vuS4dIRpmRLM5l0NrZmyhQFlUL6tpnRHXqGCeh5Htwu
 FSPGqArFMdbtiIMrB/2MxotpFJWUIfEFnsm6rtlkL2RisaEVCIMrwl6eeV8ex4CmavCb
 E1UbVC3eRxmq/0VcQHcrxfMnvmO8mitkiqwbiSmNwcT7BYmgzBWFyyA4AzvULuotN+XY
 W2JdAPYMGXHpnY6QS+75KG+QsnepLi8V6AUYw2qCGQ0lfVrI2G/MfrlyFcPfOWC1b6XY
 ceLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:mime-version:references:in-reply-to:from:date
 :message-id:subject:to:cc;
 bh=UUlsCpyemxPUGQpIBc3drhb3sc/Fkh4PtlzYbjVQNa8=;
 b=SCr4/0nTVELPtf4CuFfYN4Ody2urHI3tB/MD1oRM+bgwn1ahmErbKv77OnLfvd4jrZ
 SGq2jEvCRrCL/QkJaGSyYoxbD5cLny2jl1YYH9Nnf7ifPprad/5j3WQ3cwnsG5N8fK5f
 T2F5jPOpqik+7FMTjkn4C23M4l2zZJ/sd1WoShDzSNCLdZhupqU9NXFeDICnSrp+2BHX
 tw3Yrq1/6Cz5jn9czEdrdJ/SggTK0BURsspa1zrnqM3YCoMrAwm3wLuD3qCK+hUQwMV+
 BlsnjDEoB8pHD66Drl0G+0tvagnR9UFUW9XQ+K4O72W9U1Zj9jyfMzRgY4er5c7wPhHX
 yqkQ==
X-Gm-Message-State: AOAM533ZumT+xJLLA7V9urlxFitif/0DLxexmuOoEcLsSePAvFvh32+n
 w2OaCUalzBHxvrzU7n3DZxraBcOSFM58JiviCa8=
X-Google-Smtp-Source: ABdhPJyGpaBbPYigJz61z6dE/n5rsekW4wIydbSaYp/wf1bKc73V+I0B8uhEJRMvQA5TE3/pm31rBwrkVMh+3O6XPns=
X-Received: by 2002:a17:90a:34cb:: with SMTP id
 m11mr3783185pjf.181.1607013060896; 
 Thu, 03 Dec 2020 08:31:00 -0800 (PST)
MIME-Version: 1.0
References: <20201113235242.k6fzlwmwm2xqhqsi@tomti.i.net-space.pl>
In-Reply-To: <20201113235242.k6fzlwmwm2xqhqsi@tomti.i.net-space.pl>
From: Andy Shevchenko <andy.shevchenko@gmail.com>
Date: Thu, 3 Dec 2020 18:31:49 +0200
Message-ID: <CAHp75Ve4jSBXfeyMQHn1=T21Dkf4q4DF7DWPTc2U_QO79Pn_TQ@mail.gmail.com>
Subject: Re: [SPECIFICATION RFC] The firmware and bootloader log specification
To: Daniel Kiper <daniel.kiper@oracle.com>
Cc: coreboot@coreboot.org, grub-devel@gnu.org, 
 Linux Kernel Mailing List <linux-kernel@vger.kernel.org>,
 systemd-devel@lists.freedesktop.org, 
 trenchboot-devel@googlegroups.com, U-Boot Mailing List <u-boot@lists.denx.de>, 
 "maintainer:X86 ARCHITECTURE (32-BIT AND 64-BIT)" <x86@kernel.org>,
 xen-devel@lists.xenproject.org, alecb@umass.edu, 
 alexander.burmashev@oracle.com, allen.cryptic@gmail.com, 
 andrew.cooper3@citrix.com, Ard Biesheuvel <ard.biesheuvel@linaro.org>,
 btrotter@gmail.com, 
 dpsmith@apertussolutions.com, eric.devolder@oracle.com, 
 eric.snowberg@oracle.com, "H. Peter Anvin" <hpa@zytor.com>,
 hun@n-dimensional.de, 
 Javier Martinez Canillas <javierm@redhat.com>, joao.m.martins@oracle.com,
 kanth.ghatraju@oracle.com, 
 Konrad Rzeszutek Wilk <konrad.wilk@oracle.com>, krystian.hebel@3mdeb.com, 
 Leif Lindholm <leif@nuviainc.com>, lukasz.hawrylko@intel.com, 
 Andy Lutomirski <luto@amacapital.net>, michal.zygowski@3mdeb.com, 
 Matthew Garrett <mjg59@google.com>, mtottenh@akamai.com, phcoder@gmail.com, 
 piotr.krol@3mdeb.com, Peter Jones <pjones@redhat.com>, 
 Paul Menzel <pmenzel@molgen.mpg.de>, roger.pau@citrix.com,
 ross.philipson@oracle.com, tyhicks@linux.microsoft.com
Content-Type: text/plain; charset="UTF-8"
Received-SPF: pass client-ip=2607:f8b0:4864:20::632;
 envelope-from=andy.shevchenko@gmail.com; helo=mail-pl1-x632.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Thu, 03 Dec 2020 13:13:21 -0500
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
X-List-Received-Date: Thu, 03 Dec 2020 16:31:07 -0000

On Sat, Nov 14, 2020 at 2:01 AM Daniel Kiper <daniel.kiper@oracle.com> wrote:

...

> The log specification should be as much as possible platform agnostic
> and self contained. The final version of this spec should be merged into
> existing specifications, e.g. UEFI, ACPI, Multiboot2, or be a standalone
> spec, e.g. as a part of OASIS Standards. The former seems better but is
> not perfect too...

With all respect... https://xkcd.com/927/


-- 
With Best Regards,
Andy Shevchenko

