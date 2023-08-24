Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id DB668C6FA8F
	for <grub-devel@archiver.kernel.org>; Thu, 24 Aug 2023 13:04:59 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qZA0j-0003cn-Kb; Thu, 24 Aug 2023 09:04:29 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <wuxiaotian@loongson.cn>)
 id 1qZA0h-0003Zf-5N
 for grub-devel@gnu.org; Thu, 24 Aug 2023 09:04:27 -0400
Received: from mail.loongson.cn ([114.242.206.163])
 by eggs.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <wuxiaotian@loongson.cn>) id 1qZA0c-0008Da-Jk
 for grub-devel@gnu.org; Thu, 24 Aug 2023 09:04:26 -0400
Received: from loongson.cn (unknown [10.40.24.15])
 by gateway (Coremail) with SMTP id _____8DxfetJVedkOIcbAA--.54020S3;
 Thu, 24 Aug 2023 21:04:10 +0800 (CST)
Received: from loongson-pc.loongson.cn (unknown [10.40.24.15])
 by localhost.localdomain (Coremail) with SMTP id
 AQAAf8BxxsxIVedkEmdiAA--.19459S2; 
 Thu, 24 Aug 2023 21:04:08 +0800 (CST)
From: Xiaotian Wu <wuxiaotian@loongson.cn>
To: grub-devel@gnu.org
Cc: Xiaotian Wu <wuxiaotian@loongson.cn>
Subject: [PATCH] LoongArch: Eliminate cmodel compilation warnings
Date: Thu, 24 Aug 2023 21:04:01 +0800
Message-Id: <20230824130400.5851-1-wuxiaotian@loongson.cn>
X-Mailer: git-send-email 2.20.1
MIME-Version: 1.0
X-CM-TRANSID: AQAAf8BxxsxIVedkEmdiAA--.19459S2
X-CM-SenderInfo: 5zx0xtprwlt0o6or00hjvr0hdfq/1tbiAQANCGTm2LMJvgAAsa
X-Coremail-Antispam: 1Uk129KBj9xXoWruryUZF1DXryUXF13urW8Xwc_yoWfKFXE9a
 1kXryj93y5urZIkrZ8CFs5Wa40qF4xur1fZF4UKFW2kFy3Xw43Wwn2qFy7Xr18uayjqF9I
 vrWxtr1kG3W2vosvyTuYvTs0mTUanT9S1TB71UUUUUUqnTZGkaVYY2UrUUUUj1kv1TuYvT
 s0mT0YCTnIWjqI5I8CrVACY4xI64kE6c02F40Ex7xfYxn0WfASr-VFAUDa7-sFnT9fnUUI
 cSsGvfJTRUUUbzAYFVCjjxCrM7AC8VAFwI0_Jr0_Gr1l1xkIjI8I6I8E6xAIw20EY4v20x
 vaj40_Wr0E3s1l1IIY67AEw4v_Jr0_Jr4l8cAvFVAK0II2c7xJM28CjxkF64kEwVA0rcxS
 w2x7M28EF7xvwVC0I7IYx2IY67AKxVW5JVW7JwA2z4x0Y4vE2Ix0cI8IcVCY1x0267AKxV
 W8JVWxJwA2z4x0Y4vEx4A2jsIE14v26rxl6s0DM28EF7xvwVC2z280aVCY1x0267AKxVW0
 oVCq3wAS0I0E0xvYzxvE52x082IY62kv0487Mc804VCY07AIYIkI8VC2zVCFFI0UMc02F4
 0EFcxC0VAKzVAqx4xG6I80ewAv7VC0I7IYx2IY67AKxVWUJVWUGwAv7VC2z280aVAFwI0_
 Jr0_Gr1lOx8S6xCaFVCjc4AY6r1j6r4UM4x0Y48IcxkI7VAKI48JMxAIw28IcxkI7VAKI4
 8JMxC20s026xCaFVCjc4AY6r1j6r4UMI8I3I0E5I8CrVAFwI0_Jr0_Jr4lx2IqxVCjr7xv
 wVAFwI0_JrI_JrWlx4CE17CEb7AF67AKxVWUXVWUAwCIc40Y0x0EwIxGrwCI42IY6xIIjx
 v20xvE14v26r1j6r1xMIIF0xvE2Ix0cI8IcVCY1x0267AKxVWUJVW8JwCI42IY6xAIw20E
 Y4v20xvaj40_Jr0_JF4lIxAIcVC2z280aVAFwI0_Jr0_Gr1lIxAIcVC2z280aVCY1x0267
 AKxVWUJVW8JbIYCTnIWIevJa73UjIFyTuYvjxUzsqWUUUUU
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

SW4gdGhlIGNvbmZpZ3VyZSBwaGFzZSwgdGhlICItbWNtb2RlbD1sYXJnZSIgQ0ZMQUdTIHBhc3Nl
ZCB0aGUgdGVzdCwgYnV0CmJlY2F1c2UgaXQgaGFzIG5vdCBiZWVuIGltcGxlbWVudGVkIGluIGdj
YywgdGhlIGZvbGxvd2luZyB3YXJuaW5nIHdpbGwgYXBwZWFyCndoZW4gY29tcGlsaW5nOgoKICAg
IGdjYzogd2FybmluZzogJ2xhcmdlJyBpcyBub3Qgc3VwcG9ydGVkLCBub3cgY21vZGVsIGlzIHNl
dCB0byAnbm9ybWFsJwotLS0KIGNvbmZpZ3VyZS5hYyB8IDMgKy0tCiAxIGZpbGUgY2hhbmdlZCwg
MSBpbnNlcnRpb24oKyksIDIgZGVsZXRpb25zKC0pCgpkaWZmIC0tZ2l0IGEvY29uZmlndXJlLmFj
IGIvY29uZmlndXJlLmFjCmluZGV4IDI3YzU5MThmYS4uYTVlNWY1NGNmIDEwMDY0NAotLS0gYS9j
b25maWd1cmUuYWMKKysrIGIvY29uZmlndXJlLmFjCkBAIC0xMjYyLDggKzEyNjIsNyBAQCBBQ19T
VUJTVChUQVJHRVRfTERGTEFHU19PTERNQUdJQykKIAogTERGTEFHUz0iJFRBUkdFVF9MREZMQUdT
IgogCi1pZiB0ZXN0ICIkdGFyZ2V0X2NwdSIgPSB4ODZfNjQgfHwgdGVzdCAiJHRhcmdldF9jcHUi
ID0gc3BhcmM2NCB8fCB0ZXN0ICIkdGFyZ2V0X2NwdSIgPSByaXNjdjY0IFwKLSAgfHwgdGVzdCAi
JHRhcmdldF9jcHUiID0gbG9vbmdhcmNoNjQgOyB0aGVuCitpZiB0ZXN0ICIkdGFyZ2V0X2NwdSIg
PSB4ODZfNjQgfHwgdGVzdCAiJHRhcmdldF9jcHUiID0gc3BhcmM2NCB8fCB0ZXN0ICIkdGFyZ2V0
X2NwdSIgPSByaXNjdjY0IDsgdGhlbgogICAjIFVzZSBsYXJnZSBtb2RlbCB0byBzdXBwb3J0IDRH
IG1lbW9yeQogICBBQ19DQUNIRV9DSEVDSyhbd2hldGhlciBvcHRpb24gLW1jbW9kZWw9bGFyZ2Ug
d29ya3NdLCBncnViX2N2X2NjX21jbW9kZWwsIFsKICAgICBDRkxBR1M9IiRUQVJHRVRfQ0ZMQUdT
IC1tY21vZGVsPWxhcmdlIgotLSAKMi40MS4wCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBn
bnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
