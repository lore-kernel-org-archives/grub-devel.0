Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1oqY2n-000061-U3
	for mharc-grub-devel@gnu.org; Thu, 03 Nov 2022 07:05:58 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <wuxiaotian@loongson.cn>)
 id 1oqY2l-0008Rq-GW
 for grub-devel@gnu.org; Thu, 03 Nov 2022 07:05:55 -0400
Received: from mail.loongson.cn ([114.242.206.163] helo=loongson.cn)
 by eggs.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <wuxiaotian@loongson.cn>) id 1oqY2d-0001Gu-QZ
 for grub-devel@gnu.org; Thu, 03 Nov 2022 07:05:55 -0400
Received: from loongson.cn (unknown [10.40.24.50])
 by gateway (Coremail) with SMTP id _____8AxjreAoGNjkDcEAA--.9667S3;
 Thu, 03 Nov 2022 19:05:36 +0800 (CST)
Received: from [10.40.24.50] (unknown [10.40.24.50])
 by localhost.localdomain (Coremail) with SMTP id
 AQAAf8AxkOJ+oGNjWM8LAA--.11334S2; 
 Thu, 03 Nov 2022 19:05:35 +0800 (CST)
Message-ID: <9f22ffb0254b2164d029d55732c1724ca96cf6b0.camel@loongson.cn>
Subject: Re: [v5 PATCH 0/3] Unify ARM64 & RISC-V Linux Loader
From: Xiaotian Wu <wuxiaotian@loongson.cn>
To: The development of GNU GRUB <grub-devel@gnu.org>, Atish Kumar Patra
 <atishp@rivosinc.com>
Cc: Ard Biesheuvel <ardb@kernel.org>, Fu Wei <tekkamanninja@gmail.com>, Leif
 Lindholm <quic_llindhol@quicinc.com>, Nikita Ermakov <arei@altlinux.org>,
 Atish Patra <atishp@atishpatra.org>, Heinrich Schuchardt
 <heinrich.schuchardt@canonical.com>,  Julian Andres Klode
 <julian.klode@canonical.com>, Andreas Schwab <schwab@linux-m68k.org>, Ilias
 Apalodimas <ilias.apalodimas@linaro.org>
Date: Thu, 03 Nov 2022 19:05:24 +0800
In-Reply-To: <20221027191825.xy7q4mdffw5ybbql@tomti.i.net-space.pl>
References: <20221007085030.341045-1-atishp@rivosinc.com>
 <20221010145324.zxuoasdiojx3qx6m@tomti.i.net-space.pl>
 <CAHBxVyGWQU=QzGjsaQhbRG4hyxrGTkUK4MXVkH-O-0sz67C6Mw@mail.gmail.com>
 <20221027191825.xy7q4mdffw5ybbql@tomti.i.net-space.pl>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.44.4 
MIME-Version: 1.0
X-CM-TRANSID: AQAAf8AxkOJ+oGNjWM8LAA--.11334S2
X-CM-SenderInfo: 5zx0xtprwlt0o6or00hjvr0hdfq/1tbiAQATCGNiXeMbhAAAs6
X-Coremail-Antispam: 1Uk129KBjvJXoW7uw4ftFW8ZF1DZFWDXw15XFb_yoW8CFWxpF
 ZYqFZxJrZ8CrZ5Ar1Uuryjqry8X3WrG3Z8Jr1UtFy8JrWDWr12gr42qFnFga4UWr4rGr17
 Zr1UJ347Zry7AF7anT9S1TB71UUUUUDqnTZGkaVYY2UrUUUUj1kv1TuYvTs0mT0YCTnIWj
 qI5I8CrVACY4xI64kE6c02F40Ex7xfYxn0WfASr-VFAUDa7-sFnT9fnUUIcSsGvfJTRUUU
 bzkYFVCjjxCrM7AC8VAFwI0_Jr0_Gr1l1xkIjI8I6I8E6xAIw20EY4v20xvaj40_Wr0E3s
 1l1IIY67AEw4v_Jrv_JF1l8cAvFVAK0II2c7xJM28CjxkF64kEwVA0rcxSw2x7M28EF7xv
 wVC0I7IYx2IY67AKxVWUJVWUCwA2z4x0Y4vE2Ix0cI8IcVCY1x0267AKxVWUJVW8JwA2z4
 x0Y4vEx4A2jsIE14v26F4UJVW0owA2z4x0Y4vEx4A2jsIEc7CjxVAFwI0_Cr1j6rxdM2AI
 xVAIcxkEcVAq07x20xvEncxIr21l57IF6xkI12xvs2x26I8E6xACxx1l5I8CrVACY4xI64
 kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r1Y6r17McIj6I8E87Iv67AKxVWUJVW8JwAm
 72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IY64vIr41l42xK82IYc2Ij64vIr41l4I8I3I0E4I
 kC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWUGVWU
 WwC2zVAF1VAY17CE14v26r1q6r43MIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_Jr
 0_JF4lIxAIcVC0I7IYx2IY6xkF7I0E14v26r1j6r4UMIIF0xvE42xK8VAvwI8IcIk0rVWU
 JVWUCwCI42IY6I8E87Iv67AKxVWUJVW8JwCI42IY6I8E87Iv6xkF7I0E14v26r1j6r4UYx
 BIdaVFxhVjvjDU0xZFpf9x07j1WlkUUUUU=
Received-SPF: pass client-ip=114.242.206.163;
 envelope-from=wuxiaotian@loongson.cn; helo=loongson.cn
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, SPF_HELO_PASS=-0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Thu, 03 Nov 2022 11:05:55 -0000

Is there any new message?

=E5=9C=A8 2022-10-27=E6=98=9F=E6=9C=9F=E5=9B=9B=E7=9A=84 21:18 +0200=EF=BC=
=8CDaniel Kiper=E5=86=99=E9=81=93=EF=BC=9A
> On Mon, Oct 10, 2022 at 11:12:16AM -0700, Atish Kumar Patra wrote:
> > On Mon, Oct 10, 2022 at 7:54 AM Daniel Kiper <dkiper@net-space.pl>
> > wrote:
> > =C2=A0=C2=A0=C2=A0=C2=A0 On Fri, Oct 07, 2022 at 01:50:27AM -0700, Atis=
h Patra wrote:
> > =C2=A0=C2=A0=C2=A0=C2=A0 > This series unifies the linux loader for ARM=
64 & RISC-V. The
> > linux
> > =C2=A0=C2=A0=C2=A0=C2=A0 loader
> > =C2=A0=C2=A0=C2=A0=C2=A0 > for ARM64 is pretty much arch independent. T=
hus, this series
> > just
> > =C2=A0=C2=A0=C2=A0=C2=A0 moves
> > =C2=A0=C2=A0=C2=A0=C2=A0 > it to the common directory and update the ma=
ke files.
> > =C2=A0=C2=A0=C2=A0=C2=A0 >
> > =C2=A0=C2=A0=C2=A0=C2=A0 > This series is rebased on top of Ard's LoadF=
ile2 series[1].
> > =C2=A0=C2=A0=C2=A0=C2=A0 >
> > =C2=A0=C2=A0=C2=A0=C2=A0 > The unification effort was a little mess and=
 I was to blame
> > :(.
> > =C2=A0=C2=A0=C2=A0=C2=A0 > I started the effort but couldn't follow up =
after. Nikita
> > picked it
> > =C2=A0=C2=A0=C2=A0=C2=A0 up
> > =C2=A0=C2=A0=C2=A0=C2=A0 > and rebased all the patches along with LoadF=
ile2.
> > =C2=A0=C2=A0=C2=A0=C2=A0 >
> > =C2=A0=C2=A0=C2=A0=C2=A0 > However, Nikita did not follow up after v3 a=
s well. Ard
> > revised his
> > =C2=A0=C2=A0=C2=A0=C2=A0 > LoadFile2 series few weeks back. As the ocot=
ober deadline
> > for next
> > =C2=A0=C2=A0=C2=A0=C2=A0 grub
> > =C2=A0=C2=A0=C2=A0=C2=A0 > release is closing, I decided to rebase the =
patches so that
> > RISC-
> > =C2=A0=C2=A0=C2=A0=C2=A0 V support
> > =C2=A0=C2=A0=C2=A0=C2=A0 > can be officially part of the release. Sorry=
 for the mess/
> > =C2=A0=C2=A0=C2=A0=C2=A0 confusion.
> >=20
> > =C2=A0=C2=A0=C2=A0=C2=A0 No worries, I know how it works. Thank you for=
 rebase.
> >=20
> > =C2=A0=C2=A0=C2=A0=C2=A0 Ard, Atish, your patch series seem to conflict=
. I think I
> > would
> > =C2=A0=C2=A0=C2=A0=C2=A0 review
> > =C2=A0=C2=A0=C2=A0=C2=A0 and take Atish first. Then Ard would need to r=
ebase. Any
> > objections?
> >=20
> > I have rebased this series on top of Ard's series already. So I
> > think it would
> > be easier if Ard's series=C2=A0
> > is merged first. As this series has minimal changes, it won't take
> > much time to
> > rebase once again
> > if required.
>=20
> Aitsh, right now Ard's LoadFile2 series is in. Please rebase and
> repost
> your patch set.
>=20
> Daniel


