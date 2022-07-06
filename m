Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1o8sW8-0003ns-Ha
	for mharc-grub-devel@gnu.org; Tue, 05 Jul 2022 20:03:44 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:39234)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <btrotter@gmail.com>)
 id 1o8sW1-0003mJ-Og
 for grub-devel@gnu.org; Tue, 05 Jul 2022 20:03:37 -0400
Received: from mail-io1-xd2c.google.com ([2607:f8b0:4864:20::d2c]:36517)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <btrotter@gmail.com>)
 id 1o8sW0-0006NN-5A
 for grub-devel@gnu.org; Tue, 05 Jul 2022 20:03:37 -0400
Received: by mail-io1-xd2c.google.com with SMTP id r133so12653522iod.3
 for <grub-devel@gnu.org>; Tue, 05 Jul 2022 17:03:35 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20210112;
 h=mime-version:references:in-reply-to:from:date:message-id:subject:to
 :cc; bh=F0Ccarqv3YPNINqL0C4ffqq3Htqc+EP6UGzPhZZVQoI=;
 b=pPMrOYPVZaO9h5iMRrcjWH4fvow/bdaWIh8gFkmc6I5gCr6Nf7belaC+1eZsdcMWcA
 oWLUW0MwolBZD3PDy+g+4WiLlahbkJIsgBQA81MdV1ffwIEVow/OZLZO/H/kuZao40x7
 Yv4AZv0q/hd7AJ+N6zcDPVKQH2K8xdDUrQ30Px7eLZUivPlvnmvo+zYnLtWw4UOew6DQ
 y49JUwpfBJIV2rjyCB+pXKL3KRvwXLeeMOvhng5QrXSmDHeTFZd4CpmulmsOl+khX04Q
 9W6/EhVNfd/SALcBHZfAPLMML5pZd+oVRAWvqTeKQtRAtBo6ofnweVXFBcs10HfQIRhD
 XleQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:mime-version:references:in-reply-to:from:date
 :message-id:subject:to:cc;
 bh=F0Ccarqv3YPNINqL0C4ffqq3Htqc+EP6UGzPhZZVQoI=;
 b=cQ3v1tFpKU+m6gqbJIqI8lGgiXcF3hR8sgO0FyxPnTTE0DVePqlfC5oFPjubJDfm/G
 dVRZn/nASl8uNtS4XxQR4Ut0Hs4YajQFboKiav9kQmdzFpMT2Ln+HfZjiMdo+2//PJXq
 muYsmi5F7zQihQTXxD4OkjFDgHjxWwKpsb+AiD4uWFM4jy0gdwZGh3rQjvdOcCBwulg6
 HTcsVx3hEENEUJ2VOnCh5MJiXR1YK6diPHZitdSS9juN89DF4CAiU8djGl0cTPys5oeN
 iMFFRP375ubIESM+0FwjKM5Zoz9uQVisXRyB9ZKg3OWRq7YkO32Q8QQCBibGA3OBmHBH
 iRuQ==
X-Gm-Message-State: AJIora+FZ6VEmOa61qU57Zs0fq4/26NI1M3fR9SnRTBn2MzAa6jHhrLI
 x836poae6uBBM3jCFHlIYT5wJCJETtayWTbuibZzvZpSdLysWA==
X-Google-Smtp-Source: AGRyM1t5keDX3DEeai2I+bmif5q4ftQ8GJWwJnAyAoQOoXCTHPXFPc4g75qrHDEZRz5VSx1zkrzfu6to8Me8nAaO/KI=
X-Received: by 2002:a05:6602:1802:b0:675:7d87:aacf with SMTP id
 t2-20020a056602180200b006757d87aacfmr20814174ioh.110.1657065814544; Tue, 05
 Jul 2022 17:03:34 -0700 (PDT)
MIME-Version: 1.0
References: <20220329174057.GA17778@srcf.ucam.org>
 <f9622b47-c45f-8c91-cb85-e5db7fd541cf@apertussolutions.com>
 <CAMj1kXEUT8BK_akqjF1Wx0JkLniFyV_h9s1TfQnPqfxCHsKfWw@mail.gmail.com>
 <7aab2990-9c57-2456-b08d-299ae96ac919@apertussolutions.com>
In-Reply-To: <7aab2990-9c57-2456-b08d-299ae96ac919@apertussolutions.com>
From: Brendan Trotter <btrotter@gmail.com>
Date: Wed, 6 Jul 2022 09:33:23 +0930
Message-ID: <CAELHeEfZ-feZnexp7Gx3VAJPerENcoO1Uccbe3xxUX95jvLUdA@mail.gmail.com>
Subject: Re: Linux DRTM on UEFI platforms
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Ard Biesheuvel <ardb@kernel.org>, Matthew Garrett <mjg59@srcf.ucam.org>, 
 Daniel Kiper <daniel.kiper@oracle.com>,
 Alec Brown <alec.r.brown@oracle.com>, 
 Kanth Ghatraju <kanth.ghatraju@oracle.com>,
 Ross Philipson <ross.philipson@oracle.com>, 
 "piotr.krol@3mdeb.com" <piotr.krol@3mdeb.com>, 
 "krystian.hebel@3mdeb.com" <krystian.hebel@3mdeb.com>,
 "persaur@gmail.com" <persaur@gmail.com>, 
 "Yoder, Stuart" <stuart.yoder@arm.com>,
 Andrew Cooper <andrew.cooper3@citrix.com>, 
 "michal.zygowski@3mdeb.com" <michal.zygowski@3mdeb.com>, 
 James Bottomley <James.Bottomley@hansenpartnership.com>, 
 "lukasz@hawrylko.pl" <lukasz@hawrylko.pl>, linux-efi@vger.kernel.org, 
 linux-kernel@vger.kernel.org, James Morris <jmorris@namei.org>
Content-Type: text/plain; charset="UTF-8"
Received-SPF: pass client-ip=2607:f8b0:4864:20::d2c;
 envelope-from=btrotter@gmail.com; helo=mail-io1-xd2c.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Wed, 06 Jul 2022 00:03:38 -0000

Hi,

On Wed, Jul 6, 2022 at 4:52 AM Daniel P. Smith
<dpsmith@apertussolutions.com> wrote:
> On 6/10/22 12:40, Ard Biesheuvel wrote:> On Thu, 19 May 2022 at 22:59,
> To help provide clarity, consider the following flows for comparison,
>
> Normal/existing efi-stub:
>   EFI -> efi-stub -> head_64.S
>
> Proposed secure launch:
>   EFI -> efi-stub -> dl-handler -> [cpu] -> sl_stub ->head_64.S

For more clarity; the entire point is to ensure that the kernel only
has to trust itself and the CPU/TPM hardware (and does not have to
trust a potentially malicious boot loader)..Any attempt to avoid a
one-off solution for Linux is an attempt to weaken security.

The only correct approach is "efi-stub -> head_64.S -> kernel's own
secure init"; where (on UEFI systems) neither GRUB nor Trenchboot has
a valid reason to exist and should never be installed.


Cheers,

Brendan

