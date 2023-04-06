Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1pkL6j-0006Ig-NE
	for mharc-grub-devel@gnu.org; Thu, 06 Apr 2023 04:36:37 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <wuxiaotian@loongson.cn>)
 id 1pkL6g-0006IK-TX
 for grub-devel@gnu.org; Thu, 06 Apr 2023 04:36:34 -0400
Received: from mail.loongson.cn ([114.242.206.163] helo=loongson.cn)
 by eggs.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <wuxiaotian@loongson.cn>) id 1pkL6e-0003ov-DB
 for grub-devel@gnu.org; Thu, 06 Apr 2023 04:36:34 -0400
Received: from loongson.cn (unknown [192.168.200.1])
 by gateway (Coremail) with SMTP id _____8BxYU+EhC5kzTAXAA--.36048S3;
 Thu, 06 Apr 2023 16:36:21 +0800 (CST)
Received: from [10.40.24.23] (unknown [192.168.200.1])
 by localhost.localdomain (Coremail) with SMTP id
 AQAAf8Dxzr6DhC5kLP4WAA--.11647S2; 
 Thu, 06 Apr 2023 16:36:19 +0800 (CST)
Message-ID: <9990cb68fdb76e12f2e508f0b5e8c8153f3eebd7.camel@loongson.cn>
Subject: Re: [PATCH v13 7/9] LoongArch: Add to build system
From: Xiaotian Wu <wuxiaotian@loongson.cn>
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: git@xen0n.name, development@efficientek.com, daniel.kiper@oracle.com, 
 ardb@kernel.org, chenhuacai@kernel.org, atishp@rivosinc.com, Zhou Yang
 <zhouyang@loongson.cn>
Date: Thu, 06 Apr 2023 16:36:10 +0800
In-Reply-To: <20230405170328.joamlwsjp6tirbya@tomti.i.net-space.pl>
References: <20230331061737.22659-1-wuxiaotian@loongson.cn>
 <20230405170328.joamlwsjp6tirbya@tomti.i.net-space.pl>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.46.4 
MIME-Version: 1.0
X-CM-TRANSID: AQAAf8Dxzr6DhC5kLP4WAA--.11647S2
X-CM-SenderInfo: 5zx0xtprwlt0o6or00hjvr0hdfq/1tbiAQANCGQtZPgSowAAsg
X-Coremail-Antispam: 1Uk129KBjvdXoWrZrWUKr1UCFy8uryDurWfXwb_yoWfZFg_Ca
 ykZF97uw4UAw4Utr92qF45X34aq34jvw15Ka4kJw1YqwnI9F4DtrWDAryDXr1UJFy8GF15
 XF1kJrs2k347CjkaLaAFLSUrUUUU1b8apTn2vfkv8UJUUUU8wcxFpf9Il3svdxBIdaVrn0
 xqx4xG64xvF2IEw4CE5I8CrVC2j2Jv73VFW2AGmfu7bjvjm3AaLaJ3UjIYCTnIWjp_UUU5
 A7CY07I20VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM28lY4IEw2IIxxk0rwA2F7IY1VAKz4
 vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Xr0_Ar1l84ACjcxK6xIIjxv20xvEc7Cj
 xVAFwI0_Gr0_Cr1l84ACjcxK6I8E87Iv67AKxVW8Jr0_Cr1UM28EF7xvwVC2z280aVCY1x
 0267AKxVW8Jr0_Cr1UM2kKe7AKxVWUXVWUAwAS0I0E0xvYzxvE52x082IY62kv0487Mc80
 4VCY07AIYIkI8VC2zVCFFI0UMc02F40EFcxC0VAKzVAqx4xG6I80ewAv7VCjz48v1sIEY2
 0_WwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IY64vIr41l42xK82IYc2Ij64vIr41l42xK
 82IY6x8ErcxFaVAv8VWrMxC20s026xCaFVCjc4AY6r1j6r4UMxCIbckI1I0E14v26r1Y6r
 17MI8I3I0E5I8CrVAFwI0_Jr0_Jr4lx2IqxVCjr7xvwVAFwI0_JrI_JrWlx4CE17CEb7AF
 67AKxVWUtVW8ZwCIc40Y0x0EwIxGrwCI42IY6xIIjxv20xvE14v26r1j6r1xMIIF0xvE2I
 x0cI8IcVCY1x0267AKxVWUJVW8JwCI42IY6xAIw20EY4v20xvaj40_Jr0_JF4lIxAIcVC2
 z280aVAFwI0_Jr0_Gr1lIxAIcVC2z280aVCY1x0267AKxVWUJVW8JbIYCTnIWIevJa73Uj
 IFyTuYvj4RKtC7UUUUU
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
X-List-Received-Date: Thu, 06 Apr 2023 08:36:35 -0000

I used "git send-email" to send patches #0 to #9, but after #6 patch
was sent, the mail server told me: "too many commands", so I sent it
again, the error remained.

In the end, I sent #7 #8 #9 patches with "git send-email", so they are
outside the thread.

So, what should I do now? Try resending or just reply to the current
email?

=E5=9C=A8 2023-04-05=E6=98=9F=E6=9C=9F=E4=B8=89=E7=9A=84 19:03 +0200=EF=BC=
=8CDaniel Kiper=E5=86=99=E9=81=93=EF=BC=9A
> On Fri, Mar 31, 2023 at 02:17:37PM +0800, Xiaotian Wu wrote:
> > Signed-off-by: Xiaotian Wu <wuxiaotian@loongson.cn>
> > Signed-off-by: Zhou Yang <zhouyang@loongson.cn>
>=20
> Something is off with the patch #7, #8, #9. They are out of the
> thread.
> Are you sure you are using "git send-email" properly to send the
> patches?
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


