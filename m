Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1oisYY-0006XP-II
	for mharc-grub-devel@gnu.org; Thu, 13 Oct 2022 03:23:08 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:37092)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <wuxiaotian@loongson.cn>)
 id 1oisXz-0006Ua-Te
 for grub-devel@gnu.org; Thu, 13 Oct 2022 03:22:37 -0400
Received: from mail.loongson.cn ([114.242.206.163]:39792 helo=loongson.cn)
 by eggs.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <wuxiaotian@loongson.cn>) id 1oisXv-0002q4-Vr
 for grub-devel@gnu.org; Thu, 13 Oct 2022 03:22:27 -0400
Received: from localhost (unknown [10.40.24.50])
 by localhost.localdomain (Coremail) with SMTP id
 AQAAf8AxDGugvEdj08wsAA--.57754S2; 
 Thu, 13 Oct 2022 15:22:09 +0800 (CST)
Date: Thu, 13 Oct 2022 15:22:05 +0800
From: Xiaotian Wu <wuxiaotian@loongson.cn>
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Atish Kumar Patra <atishp@rivosinc.com>, Ard Biesheuvel <ardb@kernel.org>,
 Daniel Kiper <daniel.kiper@oracle.com>, Fu Wei <tekkamanninja@gmail.com>,
 Leif Lindholm <quic_llindhol@quicinc.com>,
 Nikita Ermakov <arei@altlinux.org>, Atish Patra <atishp@atishpatra.org>,
 Heinrich Schuchardt <heinrich.schuchardt@canonical.com>,
 Julian Andres Klode <julian.klode@canonical.com>,
 Andreas Schwab <schwab@linux-m68k.org>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>
Subject: Re: [v5 PATCH 0/3] Unify ARM64 & RISC-V Linux Loader
Message-ID: <Y0e8nXC5Igl6PMlK@localhost>
References: <20221007085030.341045-1-atishp@rivosinc.com>
 <20221010145324.zxuoasdiojx3qx6m@tomti.i.net-space.pl>
 <CAHBxVyGWQU=QzGjsaQhbRG4hyxrGTkUK4MXVkH-O-0sz67C6Mw@mail.gmail.com>
 <20221010202626.26c6vkff7cv32bma@tomti.i.net-space.pl>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20221010202626.26c6vkff7cv32bma@tomti.i.net-space.pl>
X-CM-TRANSID: AQAAf8AxDGugvEdj08wsAA--.57754S2
X-Coremail-Antispam: 1UD129KBjvJXoW7uw4ftFWUGw1DWr43WFyfWFg_yoW8AF1kpa
 yFgFZxKw4kJrs8A3sru3WxXF10v3Z8X345Xr4Yqrykt34Dur4xWFs2gF15uFy7Wr13Cr1j
 vFyjg34Uury8AaDanT9S1TB71UUUUUUqnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
 9KBjDU0xBIdaVrnRJUUUvYb7Iv0xC_Kw4lb4IE77IF4wAFF20E14v26r4j6ryUM7CY07I2
 0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rw
 A2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Xr0_Ar1l84ACjcxK6xII
 jxv20xvEc7CjxVAFwI0_Cr0_Gr1UM28EF7xvwVC2z280aVAFwI0_Cr1j6rxdM28EF7xvwV
 C2z280aVCY1x0267AKxVW0oVCq3wAS0I0E0xvYzxvE52x082IY62kv0487Mc02F40EFcxC
 0VAKzVAqx4xG6I80ewAv7VC0I7IYx2IY67AKxVWUJVWUGwAv7VC2z280aVAFwI0_Jr0_Gr
 1lOx8S6xCaFVCjc4AY6r1j6r4UM4x0Y48IcVAKI48JM4IIrI8v6xkF7I0E8cxan2IY04v7
 MxkIecxEwVCm-wCF04k20xvY0x0EwIxGrwCFx2IqxVCFs4IE7xkEbVWUJVW8JwC20s026c
 02F40E14v26r1j6r18MI8I3I0E7480Y4vE14v26r106r1rMI8E67AF67kF1VAFwI0_Jw0_
 GFylIxkGc2Ij64vIr41lIxAIcVC0I7IYx2IY67AKxVWUJVWUCwCI42IY6xIIjxv20xvEc7
 CjxVAFwI0_Gr0_Cr1lIxAIcVCF04k26cxKx2IYs7xG6r1j6r1xMIIF0xvEx4A2jsIE14v2
 6r1j6r4UMIIF0xvEx4A2jsIEc7CjxVAFwI0_Gr0_Gr1UYxBIdaVFxhVjvjDU0xZFpf9x07
 beAp5UUUUU=
X-CM-SenderInfo: 5zx0xtprwlt0o6or00hjvr0hdfq/1tbiAQASCGNGrmAaXQABs2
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
X-List-Received-Date: Thu, 13 Oct 2022 07:22:50 -0000

On 22-10-10 22:26:26, Daniel Kiper wrote:
> On Mon, Oct 10, 2022 at 11:12:16AM -0700, Atish Kumar Patra wrote:
> > On Mon, Oct 10, 2022 at 7:54 AM Daniel Kiper <dkiper@net-space.pl> wrote:
> >      On Fri, Oct 07, 2022 at 01:50:27AM -0700, Atish Patra wrote:
> >      > This series unifies the linux loader for ARM64 & RISC-V. The linux
> >      loader
> >      > for ARM64 is pretty much arch independent. Thus, this series just
> >      moves
> >      > it to the common directory and update the make files.
> >      >
> >      > This series is rebased on top of Ard's LoadFile2 series[1].
> >      >
> >      > The unification effort was a little mess and I was to blame :(.
> >      > I started the effort but couldn't follow up after. Nikita picked it
> >      up
> >      > and rebased all the patches along with LoadFile2.
> >      >
> >      > However, Nikita did not follow up after v3 as well. Ard revised his
> >      > LoadFile2 series few weeks back. As the ocotober deadline for next
> >      grub
> >      > release is closing, I decided to rebase the patches so that RISC-
> >      V support
> >      > can be officially part of the release. Sorry for the mess/
> >      confusion.
> >
> >      No worries, I know how it works. Thank you for rebase.
> >
> >      Ard, Atish, your patch series seem to conflict. I think I would
> >      review
> >      and take Atish first. Then Ard would need to rebase. Any objections?
> >
> > I have rebased this series on top of Ard's series already. So I think it would
> > be easier if Ard's series 
> > is merged first. As this series has minimal changes, it won't take much time to
> > rebase once again
> > if required.
> 
> Cool! Thanks a lot!
> 
> Daniel
 
Great, I hope the v4 and v5 patches are merged into the master branch soon.
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel


