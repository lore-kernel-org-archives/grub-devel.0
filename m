Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1o19vR-0004BF-4O
	for mharc-grub-devel@gnu.org; Tue, 14 Jun 2022 13:01:57 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:53780)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glaubitz@zedat.fu-berlin.de>)
 id 1o19vO-00048x-KS
 for grub-devel@gnu.org; Tue, 14 Jun 2022 13:01:54 -0400
Received: from outpost1.zedat.fu-berlin.de ([130.133.4.66]:60455)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glaubitz@zedat.fu-berlin.de>)
 id 1o19vM-0004Qg-7P
 for grub-devel@gnu.org; Tue, 14 Jun 2022 13:01:54 -0400
Received: from inpost2.zedat.fu-berlin.de ([130.133.4.69])
 by outpost.zedat.fu-berlin.de (Exim 4.95) with esmtps (TLS1.3)
 tls TLS_AES_256_GCM_SHA384
 (envelope-from <glaubitz@zedat.fu-berlin.de>)
 id 1o19uv-000OzD-GE; Tue, 14 Jun 2022 19:01:25 +0200
Received: from tmo-086-95.customers.d1-online.com ([80.187.86.95]
 helo=smtpclient.apple) by inpost2.zedat.fu-berlin.de (Exim 4.95)
 with esmtpsa (TLS1.3) tls TLS_AES_128_GCM_SHA256
 (envelope-from <glaubitz@physik.fu-berlin.de>)
 id 1o19uv-003I71-78; Tue, 14 Jun 2022 19:01:25 +0200
Content-Type: multipart/alternative;
 boundary=Apple-Mail-57B16F0D-CEE7-4842-B20D-E26C9AA78F41
Content-Transfer-Encoding: 7bit
From: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>
Mime-Version: 1.0 (1.0)
Subject: Re: GRUB 2.12 release, etc.
Date: Tue, 14 Jun 2022 19:01:23 +0200
Message-Id: <83EE171B-6B86-4EB7-BB9F-9291F46AA16E@physik.fu-berlin.de>
References: <8de55d6a-3c1a-e803-b1b7-cf17c89607f4@loongson.cn>
Cc: Daniel Kiper <daniel.kiper@oracle.com>, WANG Xuerui <git@xen0n.name>
In-Reply-To: <8de55d6a-3c1a-e803-b1b7-cf17c89607f4@loongson.cn>
To: The development of GNU GRUB <grub-devel@gnu.org>
X-Mailer: iPhone Mail (19F77)
X-Original-Sender: glaubitz@physik.fu-berlin.de
X-Originating-IP: 80.187.86.95
X-ZEDAT-Hint: A
Received-SPF: pass client-ip=130.133.4.66;
 envelope-from=glaubitz@zedat.fu-berlin.de; helo=outpost1.zedat.fu-berlin.de
X-Spam_score_int: -41
X-Spam_score: -4.2
X-Spam_bar: ----
X-Spam_report: (-4.2 / 5.0 requ) BAYES_00=-1.9, HTML_MESSAGE=0.001,
 RCVD_IN_DNSWL_MED=-2.3, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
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
X-List-Received-Date: Tue, 14 Jun 2022 17:01:54 -0000


--Apple-Mail-57B16F0D-CEE7-4842-B20D-E26C9AA78F41
Content-Type: text/plain;
	charset=us-ascii
Content-Transfer-Encoding: quoted-printable

Hello!

> On Jun 14, 2022, at 11:52 AM, Xiaotian Wu <wuxiaotian@loongson.cn> wrote:
>=20
> I would like to ask, can GRUB-2.12 add a new LoongArch architecture suppor=
t?

It would also be great if the patches that add support for 64-bit MIPS EFI c=
ould be added as well.


See: https://github.com/AOSC-Dev/grub-loongson3

I have hardware available for testing these.

Adrian=

--Apple-Mail-57B16F0D-CEE7-4842-B20D-E26C9AA78F41
Content-Type: text/html;
	charset=utf-8
Content-Transfer-Encoding: 7bit

<html><head><meta http-equiv="content-type" content="text/html; charset=utf-8"></head><body dir="auto"><div dir="ltr"></div><div dir="ltr">Hello!</div><div dir="ltr"><br><blockquote type="cite">On Jun 14, 2022, at 11:52 AM, Xiaotian Wu &lt;wuxiaotian@loongson.cn&gt; wrote:<br><br></blockquote></div><blockquote type="cite"><div dir="ltr"><span>I would like to ask, can GRUB-2.12 add a new LoongArch architecture support?</span><br></div></blockquote><br><div>It would also be great if the patches that add support for 64-bit MIPS EFI could be added as well.</div><div><br></div><div><br></div><div>See:&nbsp;<a href="https://github.com/AOSC-Dev/grub-loongson3">https://github.com/AOSC-Dev/grub-loongson3</a></div><div><br></div><div>I have hardware available for testing these.</div><div><br></div><div>Adrian</div></body></html>
--Apple-Mail-57B16F0D-CEE7-4842-B20D-E26C9AA78F41--

