Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1psYGP-0008Mv-Q0
	for mharc-grub-devel@gnu.org; Fri, 28 Apr 2023 20:16:33 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <wuxiaotian@loongson.cn>)
 id 1psYGM-0008Kz-BF
 for grub-devel@gnu.org; Fri, 28 Apr 2023 20:16:30 -0400
Received: from mail.loongson.cn ([114.242.206.163] helo=loongson.cn)
 by eggs.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <wuxiaotian@loongson.cn>) id 1psYGJ-0007KO-JY
 for grub-devel@gnu.org; Fri, 28 Apr 2023 20:16:29 -0400
Received: from loongson.cn (unknown [192.168.200.1])
 by gateway (Coremail) with SMTP id _____8DxSuoxVUpk1ZABAA--.2700S3;
 Thu, 27 Apr 2023 18:57:53 +0800 (CST)
Received: from [10.40.24.23] (unknown [192.168.200.1])
 by localhost.localdomain (Coremail) with SMTP id
 AQAAf8Cx77cwVUpkIZU+AA--.2269S2; 
 Thu, 27 Apr 2023 18:57:52 +0800 (CST)
Message-ID: <a5dcca7c1bf12603e97d14c8d2b5843c40ca903b.camel@loongson.cn>
Subject: Re: [PATCH v15 00/10] Add LoongArch support
From: Xiaotian Wu <wuxiaotian@loongson.cn>
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: git@xen0n.name, development@efficientek.com, ardb@kernel.org, 
 chenhuacai@kernel.org, atishp@rivosinc.com
Date: Thu, 27 Apr 2023 18:57:52 +0800
In-Reply-To: <ZEftnVlNuppsLLOj@tomti.i.net-space.pl>
References: <20230418120417.20398-1-wuxiaotian@loongson.cn>
 <ZEftnVlNuppsLLOj@tomti.i.net-space.pl>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.46.4 
MIME-Version: 1.0
X-CM-TRANSID: AQAAf8Cx77cwVUpkIZU+AA--.2269S2
X-CM-SenderInfo: 5zx0xtprwlt0o6or00hjvr0hdfq/1tbiAQAOCGRJFHsUxAAAsV
X-Coremail-Antispam: 1Uk129KBjvJXoW7WrW3Cr4xXF1rWr4DJw4fKrg_yoW8Wr13pF
 WSqF4agF4kJr4ktw1xK348ZF1YvryfJayUJ345Zr1qkFWUWF1Dtay0q3WrW3sxXr93Wayj
 va15Gr4UWa45ZaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUj1kv1TuYvTs0mT0YCTnIWj
 qI5I8CrVACY4xI64kE6c02F40Ex7xfYxn0WfASr-VFAUDa7-sFnT9fnUUIcSsGvfJTRUUU
 b0xFc2x0x2IEx4CE42xK8VAvwI8IcIk0rVWrJVCq3wA2ocxC64kIII0Yj41l84x0c7CEw4
 AK67xGY2AK021l84ACjcxK6xIIjxv20xvE14v26r1I6r4UM28EF7xvwVC0I7IYx2IY6xkF
 7I0E14v26r1j6r4UM28EF7xvwVC2z280aVAFwI0_Cr1j6rxdM28EF7xvwVC2z280aVCY1x
 0267AKxVWxJr0_GcWle2I262IYc4CY6c8Ij28IcVAaY2xG8wAqjxCEc2xF0cIa020Ex4CE
 44I27wAqx4xG64xvF2IEw4CE5I8CrVC2j2WlYx0E74AGY7Cv6cx26rWlOx8S6xCaFVCjc4
 AY6r1j6r4UM4x0Y48IcVAKI48JMxAIw28IcxkI7VAKI48JMxAIw28IcVCjz48v1sIEY20_
 WwCFx2IqxVCFs4IE7xkEbVWUJVW8JwC20s026c02F40E14v26r1j6r18MI8I3I0E7480Y4
 vE14v26r106r1rMI8E67AF67kF1VAFwI0_JF0_Jw1lIxkGc2Ij64vIr41lIxAIcVC0I7IY
 x2IY67AKxVWUJVWUCwCI42IY6xIIjxv20xvEc7CjxVAFwI0_Jr0_Gr1lIxAIcVCF04k26c
 xKx2IYs7xG6r1j6r1xMIIF0xvEx4A2jsIE14v26F4j6r4UJwCI42IY6I8E87Iv6xkF7I0E
 14v26r4j6r4UJbIYCTnIWIevJa73UjIFyTuYvj4RC_MaUUUUU
X-Gw-Check: 481b6af273df9c51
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
X-List-Received-Date: Sat, 29 Apr 2023 00:16:30 -0000

=E5=9C=A8 2023-04-25=E6=98=9F=E6=9C=9F=E4=BA=8C=E7=9A=84 17:11 +0200=EF=BC=
=8CDaniel Kiper=E5=86=99=E9=81=93=EF=BC=9A
> On Tue, Apr 18, 2023 at 08:04:07PM +0800, Xiaotian Wu wrote:
> > LoongArch is a new Loongson 3A5000 CPU instruction set, you can
> > read
> > documents [1] or visit the development community [2] to get more
> > information.
> >=20
> > [1]:
> > https://loongson.github.io/LoongArch-Documentation/README-EN.html
> > [2]: https://github.com/loongson
> >=20
> > This patch series adds support for the Loongarch architecture,
> > which can
> > compile and run the linux-6.2+ kernel on LoongArch.
> >=20
> > Please review the patches, thank you.
> >=20
> > v14->v15:
> > - Update test code to pass more test cases.
>=20
> In general LGTM except a few things:
> =C2=A0 - please explain in the #10 commit message how did you run tests,
> =C2=A0=C2=A0=C2=A0 on which platform, why some tests fail, which failures=
/errors
> =C2=A0=C2=A0=C2=A0 can be safely ignored, etc.,
> =C2=A0 - please change 2022 year to 2023 in all copyright texts which you
> add,
> =C2=A0 - please use "asm volatile" instead of "__asm__ __volatile__",
> =C2=A0 - all casts should be in form "(grub_addr_t)(void *) var", extra
> space
> =C2=A0=C2=A0=C2=A0 before variable name, instead of "(grub_addr_t)(void *=
)var",
> =C2=A0 - in general stick to GRUB coding style [1].
>=20
> Daniel

Thank you, it has been fixed, please see the v16 patch.
> [1]
> https://www.gnu.org/software/grub/manual/grub-dev/grub-dev.html#Coding-st=
yle
>=20
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel

--=20
Best Regards
Xiaotian Wu


