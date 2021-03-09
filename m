Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lJekT-0002Cf-RA
	for mharc-grub-devel@gnu.org; Tue, 09 Mar 2021 10:58:17 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:38292)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ngompa13@gmail.com>)
 id 1lJekS-00029O-FO
 for grub-devel@gnu.org; Tue, 09 Mar 2021 10:58:16 -0500
Received: from mail-yb1-xb2f.google.com ([2607:f8b0:4864:20::b2f]:47058)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <ngompa13@gmail.com>)
 id 1lJekQ-0003DJ-82
 for grub-devel@gnu.org; Tue, 09 Mar 2021 10:58:16 -0500
Received: by mail-yb1-xb2f.google.com with SMTP id h82so14410182ybc.13
 for <grub-devel@gnu.org>; Tue, 09 Mar 2021 07:58:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
 h=mime-version:references:in-reply-to:from:date:message-id:subject:to
 :cc:content-transfer-encoding;
 bh=bQN2kaTdpJTueG6IE/3Ysq8rq14XC3skJOQCLqVVDs4=;
 b=N67yL2mZsEw7npwcTIFRjZMqxAfipAI9DHgwQQSoG9EcSPsypARH08vCFpi0qyQpYL
 DQ6zyuljf6LCwvlqCQPfFzRDZXWODD6fAllDeoSsC9nehsKV79Hf4RK0mck3KbaU04zP
 YQ+oTFR94AcjfAMKg5x8F7ttGQ0MpB0KEghFOogtRlFd6YWVG2JaBWFY9in9gTjcctlZ
 qIOi77K4eofMfnD9OsUvUjjrh28XxQVsi4dbspMZHKIKj5bIYUoYmL0KzhGR5k3wmD5G
 qyVromghHMS4gAs+eUDWsZZr4MdGXA8VjosN5yOYxz80NTnjIpub0rHJAB01Q6+Gdhxw
 aM2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:mime-version:references:in-reply-to:from:date
 :message-id:subject:to:cc:content-transfer-encoding;
 bh=bQN2kaTdpJTueG6IE/3Ysq8rq14XC3skJOQCLqVVDs4=;
 b=JNa0Vi0FHYMYqdQV+Hl6iSieBRyfIcvuz9YAWqqE4Tj/S2Hv3GXiFO+o5kyha8Qj0h
 EnUwBn1tEiGJBmQuKB0OLadmIQzYSCiuhpoMVIZdkXwsXY5deJfV1cahXIlCe4d+0wYP
 ZPqR/AINwv4oKJQ5/oaaL4LP0hRCqrO3gmC5e2E+r2w0iVq5tyxas1nH2lhGjcrhet37
 pXEu5bc0Z55cbz7tsA7vqOKoKX6ICk/pSUSIQKVQrOhP3y0oNOyQ/oWklRbenmhkSqHm
 m7FKQst6AtZFyH6X1kJWj/i2KC5wnkEE4rp+av2YzswY662tNT4riVHKPdV3gj1DUoeY
 ZHuA==
X-Gm-Message-State: AOAM531DydmMIFDdXIxI2xoF/q/7smqfi5dxg8AzkwR/m/Qw6uU5yf7K
 a4jwAxVPoox4O0Ou8YxkLAMhRxi1vE6s4Q2CFT2qc52eDzzzqg==
X-Google-Smtp-Source: ABdhPJya2aipogDlGxdue/Xh93s6axDjlMJJvIQHqQvtXOVbyqHLt9ZSyJB+Rrsh/dLYB6lk6k9Tr0k0uUOc8BFdOZw=
X-Received: by 2002:a25:c60c:: with SMTP id k12mr41223879ybf.59.1615305492609; 
 Tue, 09 Mar 2021 07:58:12 -0800 (PST)
MIME-Version: 1.0
References: <20210302180056.zq4bk2w2cuqhbvx3@tomti.i.net-space.pl>
 <438b7657-f167-63fe-1989-90b5eac8ec31@physik.fu-berlin.de>
 <20210302204950.fbppqrmkm5bmhnvz@tomti.i.net-space.pl>
In-Reply-To: <20210302204950.fbppqrmkm5bmhnvz@tomti.i.net-space.pl>
From: Neal Gompa <ngompa13@gmail.com>
Date: Tue, 9 Mar 2021 10:57:36 -0500
Message-ID: <CAEg-Je8DUUYQh1G2jxv8kbYrUr1AUhp2zwdqGxhJ3RHqVE-5xA@mail.gmail.com>
Subject: Re: [SECURITY PATCH 000/117] Multiple GRUB2 vulnerabilities -
 2021/03/02 round
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>, 93sam@debian.org,
 alexander.burmashev@oracle.com, chrco@microsoft.com, 
 chris.coulson@canonical.com, cjwatson@debian.org, corsac@debian.org, 
 cperry@redhat.com, darren.kenny@oracle.com, dja@axtens.net, 
 eric.snowberg@oracle.com, ilya.okomin@oracle.com, ivansprundel@ioactive.com, 
 jan.setjeeilers@oracle.com, jaredz@redhat.com, 
 Javier Martinez Canillas <javierm@redhat.com>, jerecox@microsoft.com,
 john.haxby@oracle.com, 
 joseph.tartaro@ioactive.com, Julian Andres Klode <julian.klode@canonical.com>, 
 kanth.ghatraju@oracle.com, km@mkukri.xyz, konrad.wilk@oracle.com, 
 mario.limonciello@dell.com, mbenatto@redhat.com, mjg59@google.com, 
 noamr@ssd-disclosure.com, nyanko@10x.moe, pfsmorigo@canonical.com, 
 phcoder@gmail.com, Peter Jones <pjones@redhat.com>,
 Richard Hughes <rhughes@redhat.com>, 
 sajacobu@microsoft.com, teddy.reed@gmail.com, tf@miray.de, u.bauer@miray.de, 
 xnox@ubuntu.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::b2f;
 envelope-from=ngompa13@gmail.com; helo=mail-yb1-xb2f.google.com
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
X-List-Received-Date: Tue, 09 Mar 2021 15:58:16 -0000

On Tue, Mar 2, 2021 at 4:08 PM Daniel Kiper <daniel.kiper@oracle.com> wrote=
:
>
> Hi Adrian,
>
> On Tue, Mar 02, 2021 at 08:37:14PM +0100, John Paul Adrian Glaubitz wrote=
:
> > Hi Daniel!
> >
> > On 3/2/21 7:00 PM, Daniel Kiper wrote:
> > > The BootHole vulnerability [1][2] announced last year encouraged many=
 people to
> > > take a closer look at the security of boot process in general and the=
 GRUB
> > > bootloader in particular. Due to that, during past few months we were=
 getting
> > > reports of, and also discovering various security flaws in the GRUB o=
urselves.
> > > You can find the list of most severe ones which got CVEs assigned at =
the end of
> > > this message. The patch bundle fixing all these issues in the upstrea=
m GRUB
> > > contains 117 patches.
> >
> > Huge thanks and kudos to everyone involved fixing all these vulnerabili=
ties!
> >
> > Given the amount of patches, wouldn't it make sense to push an RC candi=
date
> > for 2.06 in the near future so that distributions can start shipping th=
e pre-
> > release and avoiding to carry this large amount of patches?
>
> I am planning to cut 2.06-rc1 in matter of days...
>

Any status update on this? The delta between 2.04 and HEAD is huge,
and I'd rather have a release to work from now...


--=20
=E7=9C=9F=E5=AE=9F=E3=81=AF=E3=81=84=E3=81=A4=E3=82=82=E4=B8=80=E3=81=A4=EF=
=BC=81/ Always, there's only one truth!

