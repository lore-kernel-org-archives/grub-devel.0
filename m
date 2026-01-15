Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 3928BD3CC9D
	for <grub-devel@archiver.kernel.org>; Thu, 15 Jan 2026 01:18:51 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vgC0C-0005H8-FH; Wed, 14 Jan 2026 20:18:20 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <wanda@phinode.net>) id 1vgB8F-0003qR-AN
 for grub-devel@gnu.org; Wed, 14 Jan 2026 19:22:35 -0500
Received: from fhigh-b7-smtp.messagingengine.com ([202.12.124.158])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <wanda@phinode.net>) id 1vgB8D-0004SO-7J
 for grub-devel@gnu.org; Wed, 14 Jan 2026 19:22:35 -0500
Received: from phl-compute-06.internal (phl-compute-06.internal [10.202.2.46])
 by mailfhigh.stl.internal (Postfix) with ESMTP id DEE9E7A002D
 for <grub-devel@gnu.org>; Wed, 14 Jan 2026 19:22:29 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
 by phl-compute-06.internal (MEProxy); Wed, 14 Jan 2026 19:22:29 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=phinode.net; h=
 cc:content-transfer-encoding:content-type:content-type:date:date
 :from:from:in-reply-to:message-id:mime-version:reply-to:subject
 :subject:to:to; s=fm1; t=1768436549; x=1768522949; bh=Ie98Px6DkA
 teOucAw46Gy/+Fi4/HjjEvThBXynn2GPc=; b=jcSos8eb4sH1SzcvEr2o2Z1AY6
 Wz72EbGoNRU6DhRBZcWaV85K4ol3BOt6F6p8lSRvL0fS6/M7h7i9xi9CixkYzHiS
 hxCSS2N/7V/7uZL75sfU+zQ6ErqNQBrpnWcmbv2uExVoLFXeV7qJ8GXaK6hEyAYg
 DOLdnvzcjPvf6SE+jLr9kctjAho/O1ynNdC4QUrptQWlPkugAZbqA14MKXaLs4mY
 Ubmdi16FSaxM8HF3KmLyvE+tRM+hG7MB5m2r89n6h+gAWUYHpCd0MlmR7tSTxAjl
 vaYjonSFur/oOdXCRzQ9yY+869MGyDowQnX5824AbXXVhlVHi53lJTz10dQw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
 messagingengine.com; h=cc:content-transfer-encoding:content-type
 :content-type:date:date:feedback-id:feedback-id:from:from
 :in-reply-to:message-id:mime-version:reply-to:subject:subject:to
 :to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm2; t=
 1768436549; x=1768522949; bh=Ie98Px6DkAteOucAw46Gy/+Fi4/HjjEvThB
 Xynn2GPc=; b=tU/D4mtfEeYAjcnUMNIgDPZaBE1oaYNtb9VXxbdXXX69DKLI5M9
 u1rw1MzjdCuKbgGH4DFs5skiLXJY4NB2YlMi0KnW3Ct/c0iow24VeCfP8wTSU3VU
 FfMf8oGYNj/jltnDtZbfHP+rIVk5VFLSwZVM/1KolkOJGBXWZgch9ZnK0AaRbpjx
 lcIXHW8ox64nACYmxOaLlJi8gL7YTCNn2pXDDzXtU78wmmHQbciKBjbYa0/rSLPa
 rf04+m9F4k2138Ed47eKx8sJ/fUKMs7wYrBynQn5NCnDmogtVjKxJiCNAEvX5V6F
 ULwq2O6q78AflUcPAZhUH1iIYKpRpazubjA==
X-ME-Sender: <xms:RTNoaWtpDtMWdOrpt0lE2JYr-u7BxvWqQDK_O3y5RhghJ9Lutuyk4g>
 <xme:RTNoaRWWGjvvzdNx8uitUzly2xy32n4Brpz53jK-ogd09Qf-ZD7THcgw9ar4Gu0aR
 f9XweV1p56MUPs-UFOZ2RhQG7SC6DqQ_GPb4Sz3-04XeuyEFedie5eQ>
X-ME-Received: <xmr:RTNoac2RNafW8FpHb2YSRBHMsy06_OdTzH73hrBFO8e56Y93re6xDIXKb3SAbaQxjSpq5BIT6YPjQ3_iVYz8w6sXxKhh>
X-ME-Proxy-Cause: gggruggvucftvghtrhhoucdtuddrgeefgedrtddtgdduvdegieduucetufdoteggodetrf
 dotffvucfrrhhofhhilhgvmecuhfgrshhtofgrihhlpdfurfetoffkrfgpnffqhgenuceu
 rghilhhouhhtmecufedttdenucenucfjughrpefkffggfgfvhffutgfgsehtkeertddtvd
 ejnecuhfhrohhmpeghrghnuggrucfrhhhinhhouggvuceofigrnhgurgesphhhihhnohgu
 vgdrnhgvtheqnecuggftrfgrthhtvghrnhepfeekgefggfeuveefudejheeuueektddvje
 dvkeeileeutdfhffetledtvdegvdeunecuffhomhgrihhnpehsthgrtghkvgigtghhrghn
 ghgvrdgtohhmnecuvehluhhsthgvrhfuihiivgeptdenucfrrghrrghmpehmrghilhhfrh
 homhepfigrnhgurgesphhhihhnohguvgdrnhgvthdpnhgspghrtghpthhtohepuddpmhho
 uggvpehsmhhtphhouhhtpdhrtghpthhtohepghhruhgsqdguvghvvghlsehgnhhurdhorh
 hg
X-ME-Proxy: <xmx:RTNoaeBWaSg5NBOSt7PEmTmTZwyjeNPCw5APpzsZsP4lEAqaIGgDOA>
 <xmx:RTNoaaioiatzo4fg9SoCqTxInoRCiS7n8h_Lg7NlcKIgnRFkM0mkRA>
 <xmx:RTNoaa9AeUqyR20N6MjgeWDv3eIJHo3GAC6I88It3nowdIyMY0aVDQ>
 <xmx:RTNoae-5Nqrhi0sAGx_LNbrY-Ynb-yc2UymHYJsQnGoJteaaQvOMCA>
 <xmx:RTNoabNFHL-_ImEvRZbC_TUVIWocKFyyzBjoYY0-Y8jDp1URU1qrGLiM>
Feedback-ID: ifdf949f8:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA for
 <grub-devel@gnu.org>; Wed, 14 Jan 2026 19:22:29 -0500 (EST)
Message-ID: <4cc24526-8cbd-4b32-a68b-63982fc0058c@phinode.net>
Date: Thu, 15 Jan 2026 01:22:27 +0100
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Content-Language: en-US
To: grub-devel@gnu.org
From: Wanda Phinode <wanda@phinode.net>
Subject: [PATCH] mmap/mmap: Fix integer overflow in binary search
Received-SPF: pass client-ip=202.12.124.158; envelope-from=wanda@phinode.net;
 helo=fhigh-b7-smtp.messagingengine.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001,
 RCVD_IN_VALIDITY_SAFE_BLOCKED=0.001, SPF_HELO_PASS=-0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Wed, 14 Jan 2026 20:18:17 -0500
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

VGhlIGludGVnZXIgb3ZlcmZsb3cgdHJpZ2dlcmVkIGZvciBzaW1wbGUgbWFza3MgaW4gdGhlICJi
YWRyYW0iCmNvbW1hbmQsIHN1Y2ggYXMgImJhZHJhbSAweDAwMDAwMDAwMTIzNDAwMDAsMHhmZmZm
ZmZmZmZmZmZmZmY4Ii4KVGhpcyByZXN1bHRlZCBpbiBhbiBpbmZpbml0ZSBsb29wLCBsb2NraW5n
IHVwIHRoZSBtYWNoaW5lLgoKU2lnbmVkLW9mZi1ieTogV2FuZGEgUGhpbm9kZSA8d2FuZGFAcGhp
bm9kZS5uZXQ+Ci0tLQpJdCBzZWVtcyB0aGlzIG9uZSBoYXMgYmVlbiBrbm93biBmb3IgYSB3aGls
ZTogc2VlIGVnLgpodHRwczovL3VuaXguc3RhY2tleGNoYW5nZS5jb20vcXVlc3Rpb25zLzc0NjE2
NC9ncnViLWhhbmdzLWl0c2VsZi13aXRoLTY0Yml0LW1lbXRlc3Q4Ni1iYWRyYW0tcGF0dGVybgoK
IMKgZ3J1Yi1jb3JlL21tYXAvbW1hcC5jIHwgMiArLQogwqAxIGZpbGUgY2hhbmdlZCwgMSBpbnNl
cnRpb24oKyksIDEgZGVsZXRpb24oLSkKCmRpZmYgLS1naXQgYS9ncnViLWNvcmUvbW1hcC9tbWFw
LmMgYi9ncnViLWNvcmUvbW1hcC9tbWFwLmMKaW5kZXggN2M3ZDM5MTFjLi5kMzQ4ZjNlMGQgMTAw
NjQ0Ci0tLSBhL2dydWItY29yZS9tbWFwL21tYXAuYworKysgYi9ncnViLWNvcmUvbW1hcC9tbWFw
LmMKQEAgLTQwOSw3ICs0MDksNyBAQCBiYWRyYW1faXRlciAoZ3J1Yl91aW50NjRfdCBhZGRyLCBn
cnViX3VpbnQ2NF90IHNpemUsCiDCoCDCoCDCoCDCoCovCiDCoCDCoCDCoCDCoHdoaWxlIChoaWdo
IC0gbG93ID4gMSkKIMKgIMKgIMKgIMKgIHsKLcKgIMKgIMKgIMKgIMKgY3VyID0gKGxvdyArIGhp
Z2gpIC8gMjsKK8KgIMKgIMKgIMKgIMKgY3VyID0gbG93ICsgKGhpZ2ggLSBsb3cpIC8gMjsKIMKg
IMKgIMKgIMKgIMKgIGlmIChmaWxsX21hc2sgKGVudHJ5LCBjdXIpID49IGFkZHIpCiDCoCDCoCDC
oCDCoCDCoCDCoCBoaWdoID0gY3VyOwogwqAgwqAgwqAgwqAgwqAgZWxzZQotLSAKMi41Mi4wCgpf
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVs
IG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21h
aWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
