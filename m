Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1pi87f-0006iX-FC
	for mharc-grub-devel@gnu.org; Fri, 31 Mar 2023 02:20:27 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <wuxiaotian@loongson.cn>)
 id 1pi87d-0006he-80
 for grub-devel@gnu.org; Fri, 31 Mar 2023 02:20:25 -0400
Received: from mail.loongson.cn ([114.242.206.163] helo=loongson.cn)
 by eggs.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <wuxiaotian@loongson.cn>) id 1pi87a-0001c3-FW
 for grub-devel@gnu.org; Fri, 31 Mar 2023 02:20:25 -0400
Received: from loongson.cn (unknown [192.168.200.1])
 by gateway (Coremail) with SMTP id _____8Dxj82ieyZk2NoUAA--.32317S3;
 Fri, 31 Mar 2023 14:20:18 +0800 (CST)
Received: from [10.40.24.23] (unknown [192.168.200.1])
 by localhost.localdomain (Coremail) with SMTP id
 AQAAf8Cxb+SfeyZkR9gRAA--.9585S2; 
 Fri, 31 Mar 2023 14:20:15 +0800 (CST)
Message-ID: <59cff67c9590378caa573ea4930db1945ed4c82b.camel@loongson.cn>
Subject: Re: [PATCH v12 00/10]  Add support for LoongArch
From: Xiaotian Wu <wuxiaotian@loongson.cn>
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: git@xen0n.name, development@efficientek.com, daniel.kiper@oracle.com, 
 ardb@kernel.org, chenhuacai@kernel.org, atishp@rivosinc.com
Date: Fri, 31 Mar 2023 14:20:15 +0800
In-Reply-To: <20230330180525.ui6lev4maxg47jyu@tomti.i.net-space.pl>
References: <20221205104637.21760-1-wuxiaotian@loongson.cn>
 <20230330180525.ui6lev4maxg47jyu@tomti.i.net-space.pl>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.46.4 
MIME-Version: 1.0
X-CM-TRANSID: AQAAf8Cxb+SfeyZkR9gRAA--.9585S2
X-CM-SenderInfo: 5zx0xtprwlt0o6or00hjvr0hdfq/1tbiAQAHCGQle-cUowAGsy
X-Coremail-Antispam: 1Uk129KBjvdXoW7Jr48WF15tw45tFy3GrW5Awb_yoW3Cwb_WF
 4DCF9Ykw1UJw1rtr4DtF43AFnIyFyYqw4Ut3srAwn2vr9xur1qvryjkrWavr12gFy8GFn8
 Cr97Jr4Ykw17ujkaLaAFLSUrUUUUUb8apTn2vfkv8UJUUUU8wcxFpf9Il3svdxBIdaVrn0
 xqx4xG64xvF2IEw4CE5I8CrVC2j2Jv73VFW2AGmfu7bjvjm3AaLaJ3UjIYCTnIWjp_UUU5
 a7CY07I20VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM28lY4IEw2IIxxk0rwA2F7IY1VAKz4
 vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Xr0_Ar1l84ACjcxK6xIIjxv20xvEc7Cj
 xVAFwI0_Gr0_Cr1l84ACjcxK6I8E87Iv67AKxVW8Jr0_Cr1UM28EF7xvwVC2z280aVCY1x
 0267AKxVW8Jr0_Cr1UM2AIxVAIcxkEcVAq07x20xvEncxIr21l57IF6xkI12xvs2x26I8E
 6xACxx1l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6x8ErcxFaVAv8VWrMcvjeVCFs4IE7x
 kEbVWUJVW8JwACjcxG0xvEwIxGrwCF04k20xvY0x0EwIxGrwCF04k20xvE74AGY7Cv6cx2
 6rWl4I8I3I0E4IkC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8Gjc
 xK67AKxVWUGVWUWwC2zVAF1VAY17CE14v26r126r1DMIIYrxkI7VAKI48JMIIF0xvE2Ix0
 cI8IcVAFwI0_Gr0_Xr1lIxAIcVC0I7IYx2IY6xkF7I0E14v26r4j6F4UMIIF0xvE42xK8V
 AvwI8IcIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxVW8Jr0_Cr1UMIIF0xvEx4A2jsIEc7Cj
 xVAFwI0_Gr1j6F4UJbIYCTnIWIevJa73UjIFyTuYvj4RC_MaUUUUU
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
X-List-Received-Date: Fri, 31 Mar 2023 06:20:25 -0000

Thanks for the reminder, I've sent the v13 patch to the mailing list.
But sorry, there may be a problem with our company's mail server, so
the v13 patch was sent twice.

=E5=9C=A8 2023-03-30=E6=98=9F=E6=9C=9F=E5=9B=9B=E7=9A=84 20:05 +0200=EF=BC=
=8CDaniel Kiper=E5=86=99=E9=81=93=EF=BC=9A
> Hey,
>=20
> On Mon, Dec 05, 2022 at 06:46:28PM +0800, Xiaotian Wu wrote:
> > This patchset adds support for the LoongArch instruction set.
> >=20
> > Please review the patches and let me know if changes are needed.
>=20
> I have merged Atish's EFI loader unification patches yesterday. Could
> you
> rebase your patch set on top of that and resend it to the grub-devel?
>=20
> Daniel
>=20
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel

--=20
Best Regards
Xiaotian Wu


