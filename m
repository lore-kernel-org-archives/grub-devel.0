Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 58553C47079
	for <grub-devel@archiver.kernel.org>; Sat,  6 Jan 2024 15:38:14 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rM8jt-000142-Ec; Sat, 06 Jan 2024 10:37:33 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pascal@plouf.fr.eu.org>)
 id 1rM8jr-00013o-Vk
 for grub-devel@gnu.org; Sat, 06 Jan 2024 10:37:31 -0500
Received: from poutre.nerim.net ([178.132.16.124])
 by eggs.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <pascal@plouf.fr.eu.org>) id 1rM8jq-0008Op-FL
 for grub-devel@gnu.org; Sat, 06 Jan 2024 10:37:31 -0500
Received: from localhost (localhost [127.0.0.1])
 by poutre.nerim.net (Postfix) with ESMTP id 65D9635E978
 for <grub-devel@gnu.org>; Sat,  6 Jan 2024 16:37:29 +0100 (CET)
X-Virus-Scanned: amavisd-new at nerim.net
Received: from poutre.nerim.net ([127.0.0.1])
 by localhost (poutre.nerim.net [127.0.0.1]) (amavisd-new, port 10024)
 with ESMTP id FzJmix+k4Kmc for <grub-devel@gnu.org>;
 Sat,  6 Jan 2024 16:36:12 +0100 (CET)
Received: from [192.168.0.252] (plouf.fr.eu.org [213.41.155.166])
 by poutre.nerim.net (Postfix) with ESMTPS id 2ACB235E992
 for <grub-devel@gnu.org>; Sat,  6 Jan 2024 16:36:11 +0100 (CET)
Message-ID: <0bfa8061-1bae-4c30-a746-333919629228@plouf.fr.eu.org>
Date: Sat, 6 Jan 2024 16:36:11 +0100
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: grub-devel@gnu.org
Content-Language: en-US
From: Pascal Hambourg <pascal@plouf.fr.eu.org>
Subject: [PATCH] util/grub.d/30_os-prober.in: Conditionally show or hide chain
 and efi menu entries
Organization: Plouf !
Received-SPF: pass client-ip=178.132.16.124;
 envelope-from=pascal@plouf.fr.eu.org; helo=poutre.nerim.net
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, RCVD_IN_DNSWL_NONE=-0.0001,
 RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001, SPF_HELO_NONE=0.001,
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
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Transfer-Encoding: base64
Content-Type: text/plain; charset="utf-8"; Format="flowed"
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gc3lzdGVtcyB3aGljaCBzdXBwb3J0IGJvdGggQklPUy9sZWdhY3kgYW5kIEVGSSBib290LCBp
dCBtYWtlcyBubwpzZW5zZSB0byBzaG93IG1lbnUgZW50cmllcyBmb3IgRUZJIGJvb3Rsb2FkZXJz
IHdoZW4gYm9vdGVkIGluCkJJT1MvbGVnYWN5IG1vZGUgYW5kIHNob3cgbWVudSBlbnRyaWVzIGZv
ciBCSU9TL2xlZ2FjeSBib290IGxvYWRlcnMKd2hlbiBib290ZWQgaW4gRUZJIG1vZGUuCgpTaG93
ICdjaGFpbicgbWVudSBlbnRyaWVzIG9ubHkgaWYgbm90IGJvb3RlZCBpbiBFRkkgbW9kZS4KU2hv
dyAnZWZpJyBtZW51IGVudHJpZXMgb25seSBpZiBib290ZWQgaW4gRUZJIG1vZGUuCgpUaGlzIHdp
bGwgYWxsb3cgb3MtcHJvYmVyIHRvIHJlcG9ydCBib3RoIEVGSSBhbmQgQklPUyBsZWdhY3kgYm9v
dApsb2FkZXJzIHJlZ2FyZGxlc3Mgb2YgdGhlIGN1cnJlbnQgYm9vdCBtb2RlIG9uIHN5c3RlbXMg
d2hpY2ggc3VwcG9ydApib3RoIEVGSSBhbmQgQklPUy9sZWdhY3kgYm9vdC4KCk5vdGU6CkkgZGlk
IG5vdCBjaGFuZ2UgaW5kZW50YXRpb24gdG8ga2VlcCB0aGUgcGF0Y2ggbWluaW1hbC4KClNpZ25l
ZC1vZmYtYnk6IFBhc2NhbCBIYW1ib3VyZyA8cGFzY2FsQHBsb3VmLmZyLmV1Lm9yZz4KLS0tCiAg
dXRpbC9ncnViLmQvMzBfb3MtcHJvYmVyLmluIHwgNCArKysrCiAgMSBmaWxlIGNoYW5nZWQsIDQg
aW5zZXJ0aW9ucygrKQoKZGlmZiAtLWdpdCBhL3V0aWwvZ3J1Yi5kLzMwX29zLXByb2Jlci5pbiBi
L3V0aWwvZ3J1Yi5kLzMwX29zLXByb2Jlci5pbgppbmRleCA4ZTVjYmI1MGUuLmExNmY3NTQ5YiAx
MDA2NDQKLS0tIGEvdXRpbC9ncnViLmQvMzBfb3MtcHJvYmVyLmluCisrKyBiL3V0aWwvZ3J1Yi5k
LzMwX29zLXByb2Jlci5pbgpAQCAtMTU1LDYgKzE1NSw3IEBAIGZvciBPUyBpbiAke09TUFJPQkVE
fSA7IGRvCgogIAkgIG9uc3RyPSIkKGdldHRleHRfcHJpbnRmICIob24gJXMpIiAiJHtERVZJQ0V9
IikiCiAgICAgICAgY2F0IDw8IEVPRgoraWYgWyAiXCRncnViX3BsYXRmb3JtIiAhPSAiZWZpIiBd
OyB0aGVuCiAgbWVudWVudHJ5ICckKGVjaG8gIiR7TE9OR05BTUV9ICRvbnN0ciIgfCBncnViX3F1
b3RlKScgJENMQVNTIC0tY2xhc3Mgb3MgXCRtZW51ZW50cnlfaWRfb3B0aW9uICdvc3Byb2Jlci1j
aGFpbi0kKGdydWJfZ2V0X2RldmljZV9pZCAiJHtERVZJQ0V9IiknIHsKICBFT0YKICAgICAgICBz
YXZlX2RlZmF1bHRfZW50cnkgfCBncnViX2FkZF90YWIKQEAgLTE3OSw2ICsxODAsNyBAQCBFT0YK
ICAgICAgICBjYXQgPDxFT0YKICAJY2hhaW5sb2FkZXIgKzEKICB9CitmaQogIEVPRgogICAgICA7
OwogICAgICBlZmkpCkBAIC0xODcsNiArMTg5LDcgQEAgRU9GCiAgCURFVklDRT0ke0RFVklDRSVA
Kn0KICAJb25zdHI9IiQoZ2V0dGV4dF9wcmludGYgIihvbiAlcykiICIke0RFVklDRX0iKSIKICAg
ICAgICBjYXQgPDwgRU9GCitpZiBbICJcJGdydWJfcGxhdGZvcm0iID0gImVmaSIgXTsgdGhlbgog
IG1lbnVlbnRyeSAnJChlY2hvICIke0xPTkdOQU1FfSAkb25zdHIiIHwgZ3J1Yl9xdW90ZSknICRD
TEFTUyAtLWNsYXNzIG9zIFwkbWVudWVudHJ5X2lkX29wdGlvbiAnb3Nwcm9iZXItZWZpLSQoZ3J1
Yl9nZXRfZGV2aWNlX2lkICIke0RFVklDRX0iKScgewogIEVPRgogICAgICAgIHNhdmVfZGVmYXVs
dF9lbnRyeSB8IHNlZCAtZSAicy9eL1x0LyIKQEAgLTE5NSw2ICsxOTgsNyBAQCBFT0YKICAgICAg
ICBjYXQgPDxFT0YKICAJY2hhaW5sb2FkZXIgJHtFRklQQVRIfQogIH0KK2ZpCiAgRU9GCiAgICAg
IDs7CiAgICAgIGxpbnV4KQotLSAKMi4zMC4yCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdu
dS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
