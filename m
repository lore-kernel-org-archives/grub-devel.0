Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id CF672C4332F
	for <grub-devel@archiver.kernel.org>; Mon, 13 Nov 2023 14:38:46 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1r2Y52-0005pO-2r; Mon, 13 Nov 2023 09:38:26 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mpe@ellerman.id.au>)
 id 1r2PyJ-0006d5-6q
 for grub-devel@gnu.org; Mon, 13 Nov 2023 00:58:55 -0500
Received: from mail.ozlabs.org ([2404:9400:2221:ea00::3]
 helo=gandalf.ozlabs.org)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mpe@ellerman.id.au>)
 id 1r2PyF-0003Hc-Kf
 for grub-devel@gnu.org; Mon, 13 Nov 2023 00:58:54 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ellerman.id.au;
 s=201909; t=1699855120;
 bh=A9RBKzwJ8rjKVSMaFus8br0n4wzhL/ooEsVUyJ38h7A=;
 h=From:To:Cc:Subject:In-Reply-To:References:Date:From;
 b=MVU4w8pmpAo3x+t7tnp8/u8AdA7hgLfrZQbSuzIFk8wuAhGU92nhyyvjCO+Q95NxF
 hl0K6m/UTt3qvzhaVVFq7tvLNJcYB9C6x8r2n0mK7qV135bftcSCf5nhzvg6FLlrVr
 dQaTxWaQVC1JXjq+HW/6yFRs/j5YhG/sIsqFGkDL68cDzLpjwIYm6e/WHYTPr2A+iF
 H0T9vhw6bwhA9hB/oUntqi11joZHoWE+6sJNEheYLcm6QJXUyEEHV/rNDYTCAfEUjC
 bbhFCOrIrNtJgn71Kl/Ipwk/rQDUYi9xY5o4VM2rQRKGxpWrjzyOpsMq6Jzle5V3DL
 a/0gM6Auo78Qg==
Received: from authenticated.ozlabs.org (localhost [127.0.0.1])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested)
 by mail.ozlabs.org (Postfix) with ESMTPSA id 4STJdW4S5dz4x3D;
 Mon, 13 Nov 2023 16:58:39 +1100 (AEDT)
From: Michael Ellerman <mpe@ellerman.id.au>
To: Stefan Berger <stefanb@linux.ibm.com>, grub-devel@gnu.org
Cc: dkiper@net-space.pl, hbathini@linux.ibm.com, pavrampu@in.ibm.com,
 cpscherr@us.ibm.com, mahesh@linux.ibm.com, sourabhjain@linux.ibm.com,
 avnish.chouhan@ibm.com, Stefan Berger <stefanb@linux.ibm.com>, Daniel
 Kiper <daniel.kiper@oracle.com>
Subject: Re: [PATCH v4 06/10] kern/ieee1275/cmain: ppc64: Introduce flags to
 identify Power VM and KVM
In-Reply-To: <20231110160953.3918186-7-stefanb@linux.ibm.com>
References: <20231110160953.3918186-1-stefanb@linux.ibm.com>
 <20231110160953.3918186-7-stefanb@linux.ibm.com>
Date: Mon, 13 Nov 2023 16:58:36 +1100
Message-ID: <8734xa8a9f.fsf@mail.lhotse>
MIME-Version: 1.0
Received-SPF: pass client-ip=2404:9400:2221:ea00::3;
 envelope-from=mpe@ellerman.id.au; helo=gandalf.ozlabs.org
X-Spam_score_int: -43
X-Spam_score: -4.4
X-Spam_bar: ----
X-Spam_report: (-4.4 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_MED=-2.3, SPF_HELO_PASS=-0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Mon, 13 Nov 2023 09:38:08 -0500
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
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

U3RlZmFuIEJlcmdlciA8c3RlZmFuYkBsaW51eC5pYm0uY29tPiB3cml0ZXM6Cj4gSW50cm9kdWNl
IGZsYWdzIHRvIGlkZW50aWZ5IFBvd2VyVk0gYW5kIFBvd2VyS1ZNIGFuZCBzZXQgdGhlbSB3aGVy
ZQo+IGVhY2ggdHlwZSBvZiBob3N0IGhhcyBiZWVuIGRldGVjdGVkLgoKTWlub3Igbml0LCAiUG93
ZXJLVk0iIHdhcyB0aGUgbmFtZSBvZiBhIHByb2R1Y3Rpc2VkIHZlcnNpb24gb2YgS1ZNIG9uClBv
d2VyLCBidXQgaXQgd2FzIGRpc2NvbnRpbnVlZCBtYW55IHllYXJzIGFnby4KClRoZSB0aGluZyB0
aGF0IGV4aXN0cyB0aGVzZSBkYXlzIGlzIGp1c3QgIktWTSIgcnVubmluZyBvbiBQb3dlci4KCmNo
ZWVycwoKPiBkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL2tlcm4vaWVlZTEyNzUvY21haW4uYyBiL2dy
dWItY29yZS9rZXJuL2llZWUxMjc1L2NtYWluLmMKPiBpbmRleCA0MDBkODVkMjguLmNjN2MzMjg3
MyAxMDA2NDQKPiAtLS0gYS9ncnViLWNvcmUva2Vybi9pZWVlMTI3NS9jbWFpbi5jCj4gKysrIGIv
Z3J1Yi1jb3JlL2tlcm4vaWVlZTEyNzUvY21haW4uYwo+IEBAIC0xMjYsNyArMTI2LDEwIEBAIGdy
dWJfaWVlZTEyNzVfZmluZF9vcHRpb25zICh2b2lkKQo+ICAKPiAgI2lmIGRlZmluZWQoX19wb3dl
cnBjX18pCj4gICAgICAgIGlmIChncnViX3N0cm5jbXAgKHRtcCwgIklCTSwiLCA0KSA9PSAwKQo+
IC0JZ3J1Yl9pZWVlMTI3NV9zZXRfZmxhZyAoR1JVQl9JRUVFMTI3NV9GTEFHX0NBTl9UUllfQ0FT
X0ZPUl9NT1JFX01FTU9SWSk7Cj4gKwl7Cj4gKwkgIGdydWJfaWVlZTEyNzVfc2V0X2ZsYWcgKEdS
VUJfSUVFRTEyNzVfRkxBR19DQU5fVFJZX0NBU19GT1JfTU9SRV9NRU1PUlkpOwo+ICsJICBncnVi
X2llZWUxMjc1X3NldF9mbGFnIChHUlVCX0lFRUUxMjc1X0ZMQUdfUE9XRVJfVk0pOwo+ICsJfQo+
ICAjZW5kaWYKPiAgICAgIH0KPiAgCj4gQEAgLTE5Myw2ICsxOTYsNyBAQCBncnViX2llZWUxMjc1
X2ZpbmRfb3B0aW9ucyAodm9pZCkKPiAgICAgICAgZ3J1Yl9pZWVlMTI3NV9zZXRfZmxhZyAoR1JV
Ql9JRUVFMTI3NV9GTEFHX05PX1BSRTFfNU1fQ0xBSU0pOwo+ICAKPiAgICAgICAgZ3J1Yl9pZWVl
MTI3NV9zZXRfZmxhZyAoR1JVQl9JRUVFMTI3NV9GTEFHX0hBU19DVVJTT1JPTk9GRik7Cj4gKyAg
ICAgIGdydWJfaWVlZTEyNzVfc2V0X2ZsYWcgKEdSVUJfSUVFRTEyNzVfRkxBR19QT1dFUl9LVk0p
Owo+ICAgICAgfQo+ICB9Cj4gIAo+IGRpZmYgLS1naXQgYS9pbmNsdWRlL2dydWIvaWVlZTEyNzUv
aWVlZTEyNzUuaCBiL2luY2x1ZGUvZ3J1Yi9pZWVlMTI3NS9pZWVlMTI3NS5oCj4gaW5kZXggOWY2
NjlmYmVlLi41YjdhMzZhZDggMTAwNjQ0Cj4gLS0tIGEvaW5jbHVkZS9ncnViL2llZWUxMjc1L2ll
ZWUxMjc1LmgKPiArKysgYi9pbmNsdWRlL2dydWIvaWVlZTEyNzUvaWVlZTEyNzUuaAo+IEBAIC0x
NDAsNiArMTQwLDEwIEBAIGVudW0gZ3J1Yl9pZWVlMTI3NV9mbGFnCj4gICAgICogb25seSAyNTZN
QiBpbiBzaXplLCB0cnkgYXNraW5nIGZvciBtb3JlIHdpdGggQ0FTLgo+ICAgICAqLwo+ICAgIEdS
VUJfSUVFRTEyNzVfRkxBR19DQU5fVFJZX0NBU19GT1JfTU9SRV9NRU1PUlksCj4gKwo+ICsgIEdS
VUJfSUVFRTEyNzVfRkxBR19QT1dFUl9WTSwKPiArCj4gKyAgR1JVQl9JRUVFMTI3NV9GTEFHX1BP
V0VSX0tWTSwKPiAgI2VuZGlmCj4gIH07Cj4gIAo+IC0tIAo+IDIuMjUuMQoKX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxp
c3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3Rp
bmZvL2dydWItZGV2ZWwK
