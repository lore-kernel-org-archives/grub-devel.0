Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1qP1rR-0003NJ-PT
	for mharc-grub-devel@gnu.org; Thu, 27 Jul 2023 10:21:01 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <floppym@gentoo.org>)
 id 1qP1rQ-0003KO-Lg
 for grub-devel@gnu.org; Thu, 27 Jul 2023 10:21:00 -0400
Received: from smtp.gentoo.org ([2001:470:ea4a:1:5054:ff:fec7:86e4])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_CHACHA20_POLY1305:256)
 (Exim 4.90_1) (envelope-from <floppym@gentoo.org>)
 id 1qP1rO-0004vd-Av
 for grub-devel@gnu.org; Thu, 27 Jul 2023 10:21:00 -0400
Received: by mail-yw1-f181.google.com with SMTP id
 00721157ae682-583fe10bb3cso11092927b3.2
 for <grub-devel@gnu.org>; Thu, 27 Jul 2023 07:20:54 -0700 (PDT)
X-Gm-Message-State: ABy/qLbelGvYVeX/q8P8N4cUqsBuL1Jx+ymh+VnQZlGKiLoynf+040ZV
 bpAmn+HbKl1HT7uMYn2cxOcfJH8gRWR3pbJHHu0=
X-Google-Smtp-Source: APBJJlHNSwuB2DqsWGwx6GmxZDNSjAxGkEd/dPLblGdbXS//6+AjuRGSTxVrOzTQxJPU4gdGbXFPHL7VLhLnKcbEMes=
X-Received: by 2002:a81:54d5:0:b0:576:a0b8:eb06 with SMTP id
 i204-20020a8154d5000000b00576a0b8eb06mr4570913ywb.52.1690467652806; Thu, 27
 Jul 2023 07:20:52 -0700 (PDT)
MIME-Version: 1.0
References: <20230727102023.1652796-1-julian.klode@canonical.com>
In-Reply-To: <20230727102023.1652796-1-julian.klode@canonical.com>
From: Mike Gilbert <floppym@gentoo.org>
Date: Thu, 27 Jul 2023 10:20:41 -0400
X-Gmail-Original-Message-ID: <CAJ0EP408XY5pL4n9hu9GKfsmsFY2GsgLib530+0kjdF6_o52bA@mail.gmail.com>
Message-ID: <CAJ0EP408XY5pL4n9hu9GKfsmsFY2GsgLib530+0kjdF6_o52bA@mail.gmail.com>
Subject: Re: [PATCH] util/grub.d/25_bli.in: Change shebang from /usr/bin/sh to
 /bin/sh
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Julian Andres Klode <julian.klode@canonical.com>,
 Oliver Steffen <osteffen@redhat.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2001:470:ea4a:1:5054:ff:fec7:86e4;
 envelope-from=floppym@gentoo.org; helo=smtp.gentoo.org
X-Spam_score_int: -41
X-Spam_score: -4.2
X-Spam_bar: ----
X-Spam_report: (-4.2 / 5.0 requ) BAYES_00=-1.9, RCVD_IN_DNSWL_MED=-2.3,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001,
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
X-List-Received-Date: Thu, 27 Jul 2023 14:21:00 -0000

On Thu, Jul 27, 2023 at 6:20=E2=80=AFAM Julian Andres Klode
<julian.klode@canonical.com> wrote:
>
> This fixes an error reported by Debian's lintian program.

A similar patch was sent to the list on July 11 and has already been review=
ed.

