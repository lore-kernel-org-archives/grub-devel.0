Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1pzTzE-0005VU-M3
	for mharc-grub-devel@gnu.org; Wed, 17 May 2023 23:07:28 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <wuxiaotian@loongson.cn>)
 id 1pzTzB-0005VI-SI
 for grub-devel@gnu.org; Wed, 17 May 2023 23:07:25 -0400
Received: from mail.loongson.cn ([114.242.206.163] helo=loongson.cn)
 by eggs.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <wuxiaotian@loongson.cn>) id 1pzTz9-0004kW-Ct
 for grub-devel@gnu.org; Wed, 17 May 2023 23:07:25 -0400
Received: from loongson.cn (unknown [192.168.100.1])
 by gateway (Coremail) with SMTP id _____8Cx9ehflmVkHrsJAA--.17150S3;
 Thu, 18 May 2023 11:07:12 +0800 (CST)
Received: from [10.40.24.23] (unknown [192.168.100.1])
 by localhost.localdomain (Coremail) with SMTP id
 AQAAf8Axz7dflmVksCNnAA--.4706S2; 
 Thu, 18 May 2023 11:07:11 +0800 (CST)
Message-ID: <9157ce9a69f9cb53ea7c111ad25c9592382c5948.camel@loongson.cn>
Subject: Re: [PATCH] loongarch: Avoid undefined behavior when popping from
 an empty reloc stack
From: Xiaotian Wu <wuxiaotian@loongson.cn>
To: The development of GNU GRUB <grub-devel@gnu.org>, Daniel Kiper
 <daniel.kiper@oracle.com>
Cc: WANG Xuerui <git@xen0n.name>
Date: Thu, 18 May 2023 11:07:11 +0800
In-Reply-To: <20230518025257.3011532-1-git@xen0n.name>
References: <20230518025257.3011532-1-git@xen0n.name>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.46.4 
MIME-Version: 1.0
X-CM-TRANSID: AQAAf8Axz7dflmVksCNnAA--.4706S2
X-CM-SenderInfo: 5zx0xtprwlt0o6or00hjvr0hdfq/1tbiAQAOCGRjcn4cDQA2sr
X-Coremail-Antispam: 1Uk129KBjvJXoW7ZFyDArWUZry5Kw4DJFyfXrb_yoW8GF47pF
 Z3AF43KrW7GFn2y3WDWa98Z3Wjvrs7KF13XFn3trnYyF45Gr1IgFyrJFsYvF47Zw42q3Wj
 vF4UKas5AayDXaDanT9S1TB71UUUUUDqnTZGkaVYY2UrUUUUj1kv1TuYvTs0mT0YCTnIWj
 qI5I8CrVACY4xI64kE6c02F40Ex7xfYxn0WfASr-VFAUDa7-sFnT9fnUUIcSsGvfJTRUUU
 b78YFVCjjxCrM7AC8VAFwI0_Jr0_Gr1l1xkIjI8I6I8E6xAIw20EY4v20xvaj40_Wr0E3s
 1l1IIY67AEw4v_Jr0_Jr4l8cAvFVAK0II2c7xJM28CjxkF64kEwVA0rcxSw2x7M28EF7xv
 wVC0I7IYx2IY67AKxVW8JVW5JwA2z4x0Y4vE2Ix0cI8IcVCY1x0267AKxVW8JVWxJwA2z4
 x0Y4vEx4A2jsIE14v26r4UJVWxJr1l84ACjcxK6I8E87Iv6xkF7I0E14v26r4UJVWxJr1l
 e2I262IYc4CY6c8Ij28IcVAaY2xG8wAqjxCEc2xF0cIa020Ex4CE44I27wAqx4xG64xvF2
 IEw4CE5I8CrVC2j2WlYx0E2Ix0cI8IcVAFwI0_Jrv_JF1lYx0Ex4A2jsIE14v26r4j6F4U
 McvjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvEwIxGrwCF04k20xvY0x0EwIxGrwCFx2IqxV
 CFs4IE7xkEbVWUJVW8JwC20s026c02F40E14v26r1j6r18MI8I3I0E7480Y4vE14v26r10
 6r1rMI8E67AF67kF1VAFwI0_Jrv_JF1lIxkGc2Ij64vIr41lIxAIcVC0I7IYx2IY67AKxV
 WUJVWUCwCI42IY6xIIjxv20xvEc7CjxVAFwI0_Jr0_Gr1lIxAIcVCF04k26cxKx2IYs7xG
 6r1j6r1xMIIF0xvEx4A2jsIE14v26r1j6r4UMIIF0xvEx4A2jsIEc7CjxVAFwI0_Jr0_Gr
 UvcSsGvfC2KfnxnUUI43ZEXa7IU8oGQDUUUUU==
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
X-List-Received-Date: Thu, 18 May 2023 03:07:26 -0000

LGTM, thank you.

=E5=9C=A8 2023-05-18=E6=98=9F=E6=9C=9F=E5=9B=9B=E7=9A=84 10:52 +0800=EF=BC=
=8CWANG Xuerui=E5=86=99=E9=81=93=EF=BC=9A
> The return value of grub_loongarch64_stack_pop is unsigned, so -1
> should
> not be used in the first place. Replacing with 0 is enough to avoid
> the
> UB in this edge case.
>=20
> Technically though, proper error handling is needed throughout the
> management of the reloc stack, so no unexpected behavior will happen
> even in case of malformed object code input (right now, pushes become
> no-ops when the stack is full, and garbage results if the stack does
> not
> contain enough operands for an op). The refactor would touch some
> more
> places so would be best done in a separate series.
>=20
> Fixes: CID 407777
> Fixes: CID 407778
>=20
> Signed-off-by: WANG Xuerui <git@xen0n.name>
> ---
> =C2=A0grub-core/kern/loongarch64/dl_helper.c | 2 +-
> =C2=A01 file changed, 1 insertion(+), 1 deletion(-)
>=20
> diff --git a/grub-core/kern/loongarch64/dl_helper.c b/grub-
> core/kern/loongarch64/dl_helper.c
> index e8ec1219f..cda1a53c8 100644
> --- a/grub-core/kern/loongarch64/dl_helper.c
> +++ b/grub-core/kern/loongarch64/dl_helper.c
> @@ -46,7 +46,7 @@ static grub_uint64_t
> =C2=A0grub_loongarch64_stack_pop (grub_loongarch64_stack_t stack)
> =C2=A0{
> =C2=A0=C2=A0 if (stack->top =3D=3D -1)
> -=C2=A0=C2=A0=C2=A0 return -1;
> +=C2=A0=C2=A0=C2=A0 return 0;
> =C2=A0=C2=A0 return stack->data[stack->top--];
> =C2=A0}
> =C2=A0

--=20
Best Regards
Xiaotian Wu


