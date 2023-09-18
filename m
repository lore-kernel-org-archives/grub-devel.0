Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id EAFB2C46CA1
	for <grub-devel@archiver.kernel.org>; Mon, 18 Sep 2023 06:43:27 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qi7yJ-0004a3-Hy; Mon, 18 Sep 2023 02:43:03 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <wuxiaotian@loongson.cn>)
 id 1qi7yF-0004Y5-8S
 for grub-devel@gnu.org; Mon, 18 Sep 2023 02:42:59 -0400
Received: from mail.loongson.cn ([114.242.206.163])
 by eggs.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <wuxiaotian@loongson.cn>) id 1qi7yC-0001By-CG
 for grub-devel@gnu.org; Mon, 18 Sep 2023 02:42:59 -0400
Received: from loongson.cn (unknown [10.40.24.11])
 by gateway (Coremail) with SMTP id _____8Bx5fBj8Qdl64YpAA--.14439S3;
 Mon, 18 Sep 2023 14:42:45 +0800 (CST)
Received: from [10.40.24.11] (unknown [10.40.24.11])
 by localhost.localdomain (Coremail) with SMTP id
 AQAAf8Axrt5i8Qdlry0KAA--.1184S2; 
 Mon, 18 Sep 2023 14:42:42 +0800 (CST)
Message-ID: <7876f4f311725791b1f9b0d163440dba52097f98.camel@loongson.cn>
Subject: Re: [PATCH] LoongArch: Eliminate cmodel compilation warnings
From: Xiaotian Wu <wuxiaotian@loongson.cn>
To: The development of GNU GRUB <grub-devel@gnu.org>
Date: Mon, 18 Sep 2023 14:42:42 +0800
In-Reply-To: <20230914142636.wt3efxoco2i43mxv@tomti.i.net-space.pl>
References: <20230824130400.5851-1-wuxiaotian@loongson.cn>
 <20230829143909.6jafq6czvy572ajc@tomti.i.net-space.pl>
 <20230914142636.wt3efxoco2i43mxv@tomti.i.net-space.pl>
User-Agent: Evolution 3.48.4 
MIME-Version: 1.0
X-CM-TRANSID: AQAAf8Axrt5i8Qdlry0KAA--.1184S2
X-CM-SenderInfo: 5zx0xtprwlt0o6or00hjvr0hdfq/1tbiAQASCGUHs6IABgAYs2
X-Coremail-Antispam: 1Uk129KBj9xXoWrtr1rKw1rAryftFykuw1kXrc_yoWfAFc_ZF
 4kZr1kuw17Ja18twsIvFZ8Xr9rWw1jvr13GFy7Jry3X3Z7ur4q9r1rC348Zr1UWrWUtF98
 WFykJr15K3W3CosvyTuYvTs0mTUanT9S1TB71UUUUUUqnTZGkaVYY2UrUUUUj1kv1TuYvT
 s0mT0YCTnIWjqI5I8CrVACY4xI64kE6c02F40Ex7xfYxn0WfASr-VFAUDa7-sFnT9fnUUI
 cSsGvfJTRUUUb78YFVCjjxCrM7AC8VAFwI0_Jr0_Gr1l1xkIjI8I6I8E6xAIw20EY4v20x
 vaj40_Wr0E3s1l1IIY67AEw4v_Jr0_Jr4l8cAvFVAK0II2c7xJM28CjxkF64kEwVA0rcxS
 w2x7M28EF7xvwVC0I7IYx2IY67AKxVW5JVW7JwA2z4x0Y4vE2Ix0cI8IcVCY1x0267AKxV
 W8JVWxJwA2z4x0Y4vEx4A2jsIE14v26r4UJVWxJr1l84ACjcxK6I8E87Iv6xkF7I0E14v2
 6r4UJVWxJr1le2I262IYc4CY6c8Ij28IcVAaY2xG8wAqjxCEc2xF0cIa020Ex4CE44I27w
 Aqx4xG64xvF2IEw4CE5I8CrVC2j2WlYx0E2Ix0cI8IcVAFwI0_Jr0_Jr4lYx0Ex4A2jsIE
 14v26r1j6r4UMcvjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvEwIxGrwCF04k20xvY0x0EwI
 xGrwCFx2IqxVCFs4IE7xkEbVWUJVW8JwC20s026c02F40E14v26r1j6r18MI8I3I0E7480
 Y4vE14v26r106r1rMI8E67AF67kF1VAFwI0_Jr0_JrylIxkGc2Ij64vIr41lIxAIcVC0I7
 IYx2IY67AKxVWUJVWUCwCI42IY6xIIjxv20xvEc7CjxVAFwI0_Jr0_Gr1lIxAIcVCF04k2
 6cxKx2IYs7xG6r1j6r1xMIIF0xvEx4A2jsIE14v26r1j6r4UMIIF0xvEx4A2jsIEc7CjxV
 AFwI0_Jr0_GrUvcSsGvfC2KfnxnUUI43ZEXa7IU1CPfJUUUUU==
Received-SPF: pass client-ip=114.242.206.163;
 envelope-from=wuxiaotian@loongson.cn; helo=mail.loongson.cn
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, SPF_HELO_NONE=0.001,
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
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

5ZyoIDIwMjMtMDktMTTmmJ/mnJ/lm5vnmoQgMTY6MjYgKzAyMDDvvIxEYW5pZWwgS2lwZXLlhpnp
gZPvvJoKPiBPbiBUdWUsIEF1ZyAyOSwgMjAyMyBhdCAwNDozOTowOVBNICswMjAwLCBEYW5pZWwg
S2lwZXIgd3JvdGU6Cj4gPiBPbiBUaHUsIEF1ZyAyNCwgMjAyMyBhdCAwOTowNDowMVBNICswODAw
LCBYaWFvdGlhbiBXdSB3cm90ZToKPiA+ID4gSW4gdGhlIGNvbmZpZ3VyZSBwaGFzZSwgdGhlICIt
bWNtb2RlbD1sYXJnZSIgQ0ZMQUdTIHBhc3NlZCB0aGUKPiA+ID4gdGVzdCwgYnV0Cj4gPiA+IGJl
Y2F1c2UgaXQgaGFzIG5vdCBiZWVuIGltcGxlbWVudGVkIGluIGdjYywgdGhlIGZvbGxvd2luZyB3
YXJuaW5nCj4gPiA+IHdpbGwgYXBwZWFyCj4gPiA+IHdoZW4gY29tcGlsaW5nOgo+ID4gPiAKPiA+
ID4gwqDCoMKgIGdjYzogd2FybmluZzogJ2xhcmdlJyBpcyBub3Qgc3VwcG9ydGVkLCBub3cgY21v
ZGVsIGlzIHNldCB0bwo+ID4gPiAnbm9ybWFsJwo+ID4gCj4gPiBNaXNzaW5nIFNpZ25lZC1vZmYt
YnkuIEkgY2FuIGFkZCBpdCBvbiB5b3VyIGJlaGFsZiBpZiB5b3UgYXJlIE9LCj4gPiB3aXRoIGl0
Lgo+IAo+IFBpbmc/CgpQbGVhc2UgaGVscCBtZSB0byBhZGQgdGhlIFNpZ25lZC1vZmYtYnkgaW5m
b3JtYXRpb24sIHRoYW5rIHlvdS4KClNpZ25lZC1vZmYtYnk6IFhpYW90aWFuIFd1IDx3dXhpYW90
aWFuQGxvb25nc29uLmNuPgoKPiAKPiBEYW5pZWwKPiAKPiBfX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fXwo+IEdydWItZGV2ZWwgbWFpbGluZyBsaXN0Cj4gR3J1
Yi1kZXZlbEBnbnUub3JnCj4gaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8v
Z3J1Yi1kZXZlbAoKLS0gCkJlc3QgUmVnYXJkcwpYaWFvdGlhbiBXdQoKCl9fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0
CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5m
by9ncnViLWRldmVsCg==
