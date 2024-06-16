Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 192BFC27C79
	for <grub-devel@archiver.kernel.org>; Sun, 16 Jun 2024 15:18:33 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sIrdo-0006Dn-9R; Sun, 16 Jun 2024 11:18:00 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <scdbackup@gmx.net>) id 1sIrdm-0006DI-I8
 for grub-devel@gnu.org; Sun, 16 Jun 2024 11:17:58 -0400
Received: from mout.gmx.net ([212.227.15.15])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <scdbackup@gmx.net>) id 1sIrdk-0004q3-LW
 for grub-devel@gnu.org; Sun, 16 Jun 2024 11:17:58 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.net;
 s=s31663417; t=1718551065; x=1719155865; i=scdbackup@gmx.net;
 bh=JjjajL7j/ye6ffJUYAg9CCniu4mzhnTpk2FaN0TC2vI=;
 h=X-UI-Sender-Class:Date:From:To:Subject:Content-Type:Cc:
 References:In-Reply-To:Message-Id:cc:content-transfer-encoding:
 content-type:date:from:message-id:mime-version:reply-to:subject:
 to;
 b=OZ69XZODonmqHZHmrhwYvg8FejLUEqfBpQF1MP1hTIktqBAfo1+/z3YsE8tS/jrp
 7czYWdgs6oUOIabZe2S1Ub54pwzQ954wwVXB+8lQ/JpEMRkhLLrn+uz5rSi+T3sRz
 M+JFt2x3CVXV9YjXkpADU6cVjDtnk2B3GNurmJKo5/9zSSQxlge6uuTHCfYXQIkmY
 bK5WLXjdAnp8jFIcdOdNCiApbWzdbOz1d0MV13PTv5P/eB2UqUzeMDhc9tSSZBCQ2
 I0jnzCLs/oB2LA0TG/6leugwUQoZQH2qS8l2UHwtqmh0XP75AijjFDW5QZsJAwMG3
 7zomFXteOm4SfDR5Aw==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from scdbackup.webframe.org ([84.179.232.55]) by mail.gmx.net
 (mrgmx005 [212.227.17.190]) with ESMTPSA (Nemesis) id
 1MmDIo-1sjR1t0A64-00gUVM; Sun, 16 Jun 2024 17:17:45 +0200
Date: Sun, 16 Jun 2024 17:18:24 +0200
To: grub-devel@gnu.org
Subject: Re: [PATCH v2] util/grub-mkrescue: use capitalised paths for
 removable EFI images
References: <958414047b2e8c305dd4d73feb9718e6@aosc.io>
In-Reply-To: <958414047b2e8c305dd4d73feb9718e6@aosc.io>
Message-Id: <29226315238780841912@scdbackup.webframe.org>
X-Provags-ID: V03:K1:u8iUQnFlDaMRLiK7HLwZ332Pg2yQNRzfKidc7pSxcr86TPhiaHR
 +A/C/2wZS3lt5UrVGI1XXzRVxGchx8sGYH1NxHE3Dmat0tC5MQpy1BJP8FMZ59LFzMm09ED
 QG5U5aQi+tywyXrGqK5vgRxSL/x8CelH9lRbMpESfBj7qWqGrIC/QvAfWK26AnTBM7cuJpO
 soCOYzMsTraCrmLAQgMJQ==
UI-OutboundReport: notjunk:1;M01:P0:zJSizPMNlwo=;BpSa4GJyk1N9sfMmLpYwmwqj8uu
 OJOk399xqrtnU2jnVObe6WPnquHTdXzNv/i0U//raI0LaTS/9CMOOm7xJOOrprieEjAFIb1wG
 us3Qwu1UanolKn40Or296sqyVmzHwhIqyqFPrzfmq2Bv+O5mi6XpI4AHY+Cxckrs+mfhDRs1r
 mmAbH80y/nLeUSgS3ksV5wTj4dLGrFfwsO2f15jQ3Dfrl2MfjxaFGalJFmr07Ym4vRjYtQOWT
 l1iqk6N7GfcnkjC3w1B3eZ+WYzwsUlpOqupYV4m2QhuoHgoiBw0cktzFsyS4ihn/lNl9jHiHW
 NXumrWIbTUaNo9esTV+5uNIm1PnFQBh7NHuim7mrR1dsTC+8gYPo98hTODYvZC9/FqlDef1ar
 nVeEuMjsSEC4mvZy3L6M9LgpW0/hQ3yU6EBmq11X0K0DErP4F+AnplPKOA2VqFSh4NWX1hjub
 /ZuJjdvmDvg3gKpWuwOhVeCDUIc5oN1fEyB2DLXlmve5SseXQSzTHWWBHp/YFMgJm/5c2ynk+
 KFw7Nkv0g6snYnPe3Ml2fy0ou+0zP9u1F+4AAxZm/lkZvm35gMCIG8LhHMj4PpGJrfoXjy61U
 wLgWYc0GpWJkVBTLdDRj2vuUVDpsIG/zNev4o7UqLjXe78L/72yTT5ebeR+DzVaEPSSTVn5qp
 9UZPjhWoczMfMQneBPByNQ5LJEQ8A5riBnvhwrcYFKxvqWv1l1SzEGuGsECmdHcH54wRbeEe9
 BsMnZ7QmuE3LtbCcOZiEReRNjxebrtSxHetXmdVt/MpbyPQ1Mbamm3P4b95KByWj7ql4SPOL7
 pqPmi6nMcVS49ko8wR6ee+ptgqsOYa4/YQ+QHG8OepopaAiHmhA/KCtVjkRhu2/7/HI5f6/Ci
 4QmILb/y7H4/HkImyLREHV+zHKsbWoiwDCmc=
Received-SPF: pass client-ip=212.227.15.15; envelope-from=scdbackup@gmx.net;
 helo=mout.gmx.net
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H2=-0.001, SPF_HELO_NONE=0.001,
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
From: Thomas Schmitt via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Thomas Schmitt <scdbackup@gmx.net>, jeffbai@aosc.io
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

SGksCgpub3cgdGhhdCBpIGtub3cgaG93IHRvIHRlc3QgZ3J1Yi1ta3Jlc2N1ZSBvdXQgb2YgdGhl
IGdpdCBjbG9uZSwgaSBhbHNvCmdhdmUgeW91ciBwYXRjaCB2MiBhIHJ1bi4KCkl0cyBtYWlsIGZv
cm0gc2VlbXMgdG8gYmUgcHJvYmxlbWF0aWM6Ci0gQWxwaW5lIHNob3dzIHR3byBsZWFkaW5nIGJs
YW5rcyBpbiB0aGUgY29udGV4dCBsaW5lcyBpbnN0ZWFkIG9mIG9uZS4KICBFbXB0eSBjb250ZXh0
IGxpbmVzIHNob3cgbm8gbGVhZGluZyBibGFuay4gTG9uZyBsaW5lcyBzaG93IGludGVybWVkaWF0
ZQogIGxpbmUgYnJlYWtzICh3aGljaCBpcyBhIG5vcm1hbCBiZWhhdmlvciBmb3IgYWxwaW5lKS4K
LSBCdXQgcnVubmluZyB0aGUgYmxvYiBpbiB5b3VyIHJhdyBtYWlsIGJvZHkgdGhyb3VnaCAiYmFz
ZTY0IC1kIiB5aWVsZHMKICB0aGUgc2FtZSwgaW5jbHVkaW5nIHRoZSBzdXJwbHVzIGxpbmUgYnJl
YWtzLgotIEluIGh0dHBzOi8vbGlzdHMuZ251Lm9yZy9hcmNoaXZlL2h0bWwvZ3J1Yi1kZXZlbC8y
MDI0LTA2L21zZzAwMTAxLmh0bWwKICB0aGUgY2hhbmdlZCAtLysgbGluZSBwYWlycyBhcmUgc2hv
d24gbWVyZ2VkIHRvIHNpbmdsZSBsaW5lcy4gQmxhbmtzIGFyZQogIG1pc3NpbmcgdGhlcmUuCi0g
QWZ0ZXIgcmVtb3ZpbmcgdGhlIHN1cnBsdXMgYmxhbmtzLCBpbnNlcnRpbmcgdGhlIG1pc3Npbmcg
b25lcywgYW5kCiAgbWVyZ2luZyBsaW5lcywgaSBzdGlsbCBkb24ndCBnZXQgdGhlIHNlY29uZCBo
dW5rIHRocm91Z2ggInBhdGNoIC1wMSAtYiIKICB1bnRpbCBpIGluc2VydAogICAgQEAgLTgxOCwx
MSArODE4LDExIEBAIG1haW4gKGludCBhcmdjLCBjaGFyICphcmd2W10pCiAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICBpbWduYW1lKTsKICBhZnRlcgogICAgICAgICAgIG1ha2VfaW1h
Z2VfZndkaXNrX2FicyAoR1JVQl9JTlNUQUxMX1BMQVRGT1JNX0xPT05HQVJDSDY0X0VGSSwKICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICJsb29uZ2FyY2g2NC1lZmkiLAogICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgaW1nbmFtZSk7CiAgKE9uZSBtYXkgYmxhbWUgdGhp
cyBvbiBteSBsaW1pdGVkIHBhdGNoIGtub3dsZWRnZSB3aGljaCBpcyBpbnZpdGluZwogICB3aXRj
aGNyYWZ0LikKCk5vdyBwYXRjaCB3b3JrcyBpbiB0aGUgY3VycmVudCBnaXQgY2xvbmUgd2l0aCB0
aGVzZSBtZXNzYWdlczoKICBwYXRjaGluZyBmaWxlIHV0aWwvZ3J1Yi1ta3Jlc2N1ZS5jCiAgSHVu
ayAjMSBzdWNjZWVkZWQgYXQgNzY3IChvZmZzZXQgLTIgbGluZXMpLgogIEh1bmsgIzIgc3VjY2Vl
ZGVkIGF0IDc5MCB3aXRoIGZ1enogMiAob2Zmc2V0IC0yIGxpbmVzKS4KICBIdW5rICMzIHN1Y2Nl
ZWRlZCBhdCA4MTggd2l0aCBmdXp6IDEuCgpDb21waWxpbmcgd29ya3Mgd2l0aG91dCBjb21wbGFp
bnRzLgoKSSBzdWNjZXNzZnVsbHkgYnVpbHQgZ3J1Yi1ta3Jlc2N1ZSBhbmQgdGVzdGVkIElTTyBw
cm9kdWN0aW9uIHdpdGgKICAgcGxhdGZvcm09e2VmaSxwY30geCB0YXJnZXQ9e2kzODYseDg2XzY0
fQoKVGhlICJlZmkiIHRlc3QgcnVucyB1c2VkIHRoZSB4b3JyaXNvIG9wdGlvbnMgd2hpY2ggd291
bGQgaGF2ZSBjYXVzZWQgYQpmYWlsdXJlIHdpdGggdGhlIHBhdGNoIHYxLiAoSSB0ZXN0ZWQgeWVz
dGVyZGF5IHRoYXQgaXQgaW5kZWVkIHdvdWxkCmhhcHBlbiB3aXRoIHRoZSBJU08vSEZTKyBmaWxl
IG5hbWUgY2hhbmdlIGlmIG5vdCB0aGUgb3B0aW9uIHdhcyBjaGFuZ2VkCmFjY29yZGluZ2x5LikK
VGhlIElTT3Mgb2YgYWxsIDQgcnVucyBzaG93ZWQgdGhlIGV4cGVjdGVkIGJvb3QgbHVyZXMuIEkg
ZGlkIG5vdCB0ZXN0CndoZXRoZXIgdGhleSBhY3R1YWxseSBib290LCB0aG91Z2guIEl0IHdvdWxk
IG5vdCBoZWxwIHRvbyBtdWNoLCBiZWNhdXNlCmluIHRoZSBlbmQgdGhlIG1vc3QgaHVuY2hiYWNr
ZWQgb2YgdGhlIHJlYWxseSBleGlzdGluZyBmaXJtd2FyZXMgZGVjaWRlcwphYm91dCB0aGUgdXNh
YmlsaXR5IG9mIHRoZSBuYW1lcy4KCgpTbyBoYWxmIGEgIlRlc3RlZC1ieToiIGZvciB0aGUgcGF0
Y2ggLi4uCmFuZCBhICJCb29vaCAhIiB0b3dhcmRzIHlvdXIgbWFpbCBwcm9ncmFtLgoKCkhhdmUg
YSBuaWNlIGRheSA6KQoKVGhvbWFzCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3Jn
Cmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
