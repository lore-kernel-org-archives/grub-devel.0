Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id B2E63C982FE
	for <grub-devel@archiver.kernel.org>; Tue, 22 Sep 2026 14:23:22 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1x91OK-0006uF-OL; Tue, 22 Sep 2026 10:22:40 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ThSchweikle@bfs.de>)
 id 1x90RG-0005S3-Tf
 for grub-devel@gnu.org; Tue, 22 Sep 2026 09:21:41 -0400
Received: from m2-bln.bund.de ([77.87.224.106])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ThSchweikle@bfs.de>)
 id 1x90RE-0006MZ-PP
 for grub-devel@gnu.org; Tue, 22 Sep 2026 09:21:38 -0400
Received: from m2-bln.bund.de (localhost [127.0.0.1])
 by m2-bln.bund.de (Postfix) with ESMTP id 901B5AB6BF
 for <grub-devel@gnu.org>; Tue, 22 Sep 2026 15:21:28 +0200 (CEST)
Received: (from localhost) by m2-bln.bund.de (MSCAN) id
 5/m2-bln.bund.de/smtp-gw/mscan; Tue Sep 22 15:21:28 2026
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=bfs.de;
 s=260302-9830-ed25519; t=1790083276;
 bh=Gb19Yp2gK1t4Ekw2/hTS0SwwEN1/Vyfic7dX/c4GPSI=;
 h=From:To:Subject:Date:References:In-Reply-To:Content-Type:
 Content-Transfer-Encoding:MIME-Version:Autocrypt:Cc:
 Content-Transfer-Encoding:Date:From:In-Reply-To:Openpgp:References:
 Reply-To:Resent-To:Sender:Subject:To;
 b=eDfpU/8ragG6esS1CvNT82Gcpwtca79UML59OyscuQDmEqu4Fsf0OMd3ivy8+yo8g
 dTCSgiADSXIMnG3HEGwBw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bfs.de;
 s=260302-9830-rsa; t=1790083276;
 bh=Gb19Yp2gK1t4Ekw2/hTS0SwwEN1/Vyfic7dX/c4GPSI=;
 h=From:To:Subject:Date:References:In-Reply-To:Content-Type:
 Content-Transfer-Encoding:MIME-Version:Autocrypt:Cc:
 Content-Transfer-Encoding:Date:From:In-Reply-To:Openpgp:References:
 Reply-To:Resent-To:Sender:Subject:To;
 b=TUVfD9FgZzJmixS5GlMY49iaxNXnQ5knGcnAvhi5BFwA/iY/Bi/eTUwCqLfF+L6Ia
 k5CXgR5uBNsDOlVQV4SSZPsYbl2iVp/EttjVssp2HIPnjId+/co79NYQFVUq9iDd3t
 6g+XiHvy+qa0OvXNpixg2uH5+rndscZTHlEXNv6gCulZwQsaEY0PF0yXngCXf9JHzE
 3gL5rRU5wn+uwrEs/5qsEot3Slfu3nGEW4l6Rteie9mCAmMkZVG/nhDJLBehgXkUJy
 guqxjW+abu72voyvkTwLluDBDgThJTcq31zLhXw+xe9rT8u/23z1mo0IDby9A+Dqhq
 QCnSGBLG9ss/w==
X-NdB-Source: NdB
X-P350-Id: 5594066102d4a1b2
To: "grub-devel@gnu.org" <grub-devel@gnu.org>
Subject: Re: Delete GRUB 6.18. And give back GRUB 0.97!
Thread-Topic: Delete GRUB 6.18. And give back GRUB 0.97!
Thread-Index: AQHdSpU+RIiHc2/QdkK22GcqYn0Ndw==
Date: Tue, 22 Sep 2026 13:21:15 +0000
Message-ID: <32f4c863-6d21-4069-b331-6a4560bb2a7a@bfs.de>
References: <CAByapDUMTtX9ccZeQtr5tyEXXuo_o+Fy1pZZUCzo=f79rgEXvA@mail.gmail.com>
In-Reply-To: <CAByapDUMTtX9ccZeQtr5tyEXXuo_o+Fy1pZZUCzo=f79rgEXvA@mail.gmail.com>
Accept-Language: de-DE, en-US
Content-Language: de-DE
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-originating-ip: [10.106.40.145]
Content-ID: <537DB7F70CD00D4AAE997C71A1AFB6F4@bfs.de>
MIME-Version: 1.0
X-Rusd: domwl, Pass through domain bfs.de
Received-SPF: pass client-ip=77.87.224.106; envelope-from=ThSchweikle@bfs.de;
 helo=m2-bln.bund.de
X-Spam_score_int: -43
X-Spam_score: -4.4
X-Spam_bar: ----
X-Spam_report: (-4.4 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_MED=-2.3, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001,
 UNPARSEABLE_RELAY=0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Tue, 22 Sep 2026 10:22:39 -0400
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
From: Thomas Schweikle via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Thomas Schweikle <ThSchweikle@bfs.de>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

DQoNCkFtIDIyLjA5LjIwMjYgdW0gMTE6NDMgc2NocmllYiBLYXZpc2ggSmFpbjoNCj4gdGltZW91
dCA1DQo+IGtlcm5lbCAvYm9vdC92bWxpbnV6DQo+IGluaXRyZCAvYm9vdC9pbml0cmQNCg0KRmly
c3Qgb2YgYWxsOiB0aGlzIGNvbmZpZyB3b3VsZCBub3QgYm9vdCB3aXRoIGdydWIgMC45NyAoanVz
dCB0ZXN0ZWQpIC0tIA0KaXQgd291bGQgbm90IGZpbmQgd2hlcmUgdG8gYm9vdCBmcm9tLiBZb3Ug
bWlzc2VkIGRyaXZlIGFuZCBwYXJ0aXRpb24gdG8gDQpsb2FkIGtlcm5lbCBhbmQgaW5pdHJkIGZy
b20gLS0geW91IG1pc3NlZCAicm9vdCAoaGQwLDEpIi4NCg0KVG8gY29tcGxleCB0byB0cmFuc2xh
dGU/IEFuZCBiZWZvcmVoYW5kIGxvYWQgcGFydGl0aW9udGFibGUgYW5kIGRyaXZlIA0KeW91IGFy
ZSBib290aW5nIGZyb20/DQoNClRoaXMgZGlyZWN0bHkgbGVhZHMgdG8gYSB3b3JraW5nIG1vc3Qg
c2ltcGxlIGdydWIyLWNvbmZpZzoNCg0KaW5zbW9kIHBhcnRfZ3B0DQppbnNtb2QgZXh0Mg0Kc2V0
IHRpbWVvdXQ9NQ0KDQptZW51ZW50cnkgIkRlZmF1bHQiIHsNCiAgIHNldCByb290PShoZDAsMSkN
CiAgIGxpbnV4IC9ib290L3ZtbGludXoNCiAgIGluaXRyZCAvYm9vdC9pbml0cmQNCn0NCg0KLS0g
DQpUaG9tYXMNCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
CkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3Rz
LmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
