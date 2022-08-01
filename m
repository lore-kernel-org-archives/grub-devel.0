Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1oINYs-0000uT-9J
	for mharc-grub-devel@gnu.org; Mon, 01 Aug 2022 01:01:50 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:55960)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <wuxiaotian@loongson.cn>)
 id 1oINYj-0000t5-EL
 for grub-devel@gnu.org; Mon, 01 Aug 2022 01:01:41 -0400
Received: from mail.loongson.cn ([114.242.206.163]:58826 helo=loongson.cn)
 by eggs.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <wuxiaotian@loongson.cn>) id 1oINYg-00054G-BT
 for grub-devel@gnu.org; Mon, 01 Aug 2022 01:01:41 -0400
Received: from [10.40.24.50] (unknown [96.126.101.125])
 by mail.loongson.cn (Coremail) with SMTP id AQAAf9AxX+IhXudixjRIAA--.13165S2; 
 Mon, 01 Aug 2022 13:01:25 +0800 (CST)
Message-ID: <df8f35a15f603d2a77c5ef4350da8b715516caad.camel@loongson.cn>
Subject: Re: [PATCH v5 2/9] Add LoongArch definitions
From: Xiaotian Wu <wuxiaotian@loongson.cn>
To: WANG Xuerui <i.grub@xen0n.name>, grub-devel@gnu.org
Cc: git@xen0n.name, daniel.kiper@oracle.com, Zhou Yang <zhouyang@loongson.cn>
Date: Mon, 01 Aug 2022 13:01:18 +0800
In-Reply-To: <8da0df18-649e-84e7-a4fd-1f12f453fbd7@xen0n.name>
References: <20220729071201.26223-1-wuxiaotian@loongson.cn>
 <20220729071201.26223-3-wuxiaotian@loongson.cn>
 <8da0df18-649e-84e7-a4fd-1f12f453fbd7@xen0n.name>
Content-Type: text/plain; charset="UTF-8"
User-Agent: Evolution 3.42.4 
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: AQAAf9AxX+IhXudixjRIAA--.13165S2
X-Coremail-Antispam: 1UD129KBjvJXoWxZw13uFy5Xw18JFyfWw47CFg_yoW5tF18pr
 18AF15JrWUtFn7Gw1jqrn8Jry7Jr18tw1UGryUJF1UJF1UJ34jgr1UXr1Ygr1UWrs5tr1U
 Jr1UXw15Zr1DXrDanT9S1TB71UUUUUUqnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
 9KBjDU0xBIdaVrnRJUUUy2b7Iv0xC_Kw4lb4IE77IF4wAFF20E14v26r1j6r4UM7CY07I2
 0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rw
 A2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_JFI_Gr1l84ACjcxK6xII
 jxv20xvEc7CjxVAFwI0_Gr0_Cr1l84ACjcxK6I8E87Iv67AKxVW8Jr0_Cr1UM28EF7xvwV
 C2z280aVCY1x0267AKxVW0oVCq3wAS0I0E0xvYzxvE52x082IY62kv0487Mc02F40EFcxC
 0VAKzVAqx4xG6I80ewAv7VC0I7IYx2IY67AKxVWUJVWUGwAv7VC2z280aVAFwI0_Jr0_Gr
 1lOx8S6xCaFVCjc4AY6r1j6r4UM4x0Y48IcVAKI48JMxAIw28IcxkI7VAKI48JMxC20s02
 6xCaFVCjc4AY6r1j6r4UMI8I3I0E5I8CrVAFwI0_Jr0_Jr4lx2IqxVCjr7xvwVAFwI0_Jr
 I_JrWlx4CE17CEb7AF67AKxVWUAVWUtwCIc40Y0x0EwIxGrwCI42IY6xIIjxv20xvE14v2
 6r1j6r1xMIIF0xvE2Ix0cI8IcVCY1x0267AKxVWUJVW8JwCI42IY6xAIw20EY4v20xvaj4
 0_WFyUJVCq3wCI42IY6I8E87Iv67AKxVWUJVW8JwCI42IY6I8E87Iv6xkF7I0E14v26r1j
 6r4UYxBIdaVFxhVjvjDU0xZFpf9x07bOoGdUUUUU=
X-CM-SenderInfo: 5zx0xtprwlt0o6or00hjvr0hdfq/1tbiAQAFCF3QvP9MIgAAss
Received-SPF: pass client-ip=114.242.206.163;
 envelope-from=wuxiaotian@loongson.cn; helo=loongson.cn
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, SPF_HELO_PASS=-0.001,
 SPF_PASS=-0.001, T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Mon, 01 Aug 2022 05:01:42 -0000

在 2022-07-29星期五的 15:31 +0800，WANG Xuerui写道：
> On 2022/7/29 15:11, Xiaotian Wu wrote:
> > Signed-off-by: Xiaotian Wu <wuxiaotian@loongson.cn>
> > Signed-off-by: Zhou Yang <zhouyang@loongson.cn>
> > ---
> >   include/grub/elf.h | 23 +++++++++++++++++++++++
> >   1 file changed, 23 insertions(+)
> > 
> > diff --git a/include/grub/elf.h b/include/grub/elf.h
> > index c478933ee..1c8d4f5d5 100644
> > --- a/include/grub/elf.h
> > +++ b/include/grub/elf.h
> > @@ -248,6 +248,7 @@ typedef struct
> >   #define EM_NUM                95
> >   #define EM_AARCH64    183             /* ARM 64-bit architecture
> > */
> >   #define EM_RISCV      243             /* RISC-V */
> > +#define EM_LOONGARCH   258             /* LoongArch */
> >   
> >   /* If it is necessary to assign new unofficial EM_* values,
> > please
> >      pick large random numbers (0x8523, 0xa7f2, etc.) to minimize
> > the
> > @@ -2531,6 +2532,28 @@ typedef Elf32_Addr Elf32_Conflict;
> >   #define R_RISCV_SET32           56
> >   #define R_RISCV_32_PCREL        57
> >   
> > +/* LoongArch relocations */
> > +#define R_LARCH_NONE                         0
> > +#define R_LARCH_64                           2
> > +#define R_LARCH_MARK_LA                              20
> > +#define R_LARCH_SOP_PUSH_PCREL               22
> > +#define R_LARCH_SOP_PUSH_ABSOLUTE            23
> > +#define R_LARCH_SOP_PUSH_PLT_PCREL           29
> > +#define R_LARCH_SOP_SUB                              32
> > +#define R_LARCH_SOP_SL                       33
> > +#define R_LARCH_SOP_SR                       34
> > +#define R_LARCH_SOP_ADD                              35
> > +#define R_LARCH_SOP_AND                              36
> > +#define R_LARCH_SOP_IF_ELSE                  37
> > +#define R_LARCH_SOP_POP_32_S_10_5            38
> > +#define R_LARCH_SOP_POP_32_U_10_12           39
> > +#define R_LARCH_SOP_POP_32_S_10_12           40
> > +#define R_LARCH_SOP_POP_32_S_10_16           41
> > +#define R_LARCH_SOP_POP_32_S_10_16_S2        42
> > +#define R_LARCH_SOP_POP_32_S_5_20            43
> > +#define R_LARCH_SOP_POP_32_S_0_5_10_16_S2     44
> > +#define R_LARCH_SOP_POP_32_S_0_10_10_16_S2    45
> > +
> 
> Welp. This almost certainly needs some additional work, now that the 
> new-style relocs [1][2] are upstreamed, and bound to be generated
> with 
> the combo of binutils 2.40 trunk and gcc 13.0 trunk. So we'll need to
> support both flavors in order to stay compatible with both older and 
> newer toolchains.
> 
> Do you think this part could be finished relatively quickly so as to
> not 
> miss the next grub release?

Yes, the new style relocation patch is done and visible on github[1],
needs more testing and will be sent to the mailing list for review.


[1] https://github.com/loongarch64/grub/pull/5


