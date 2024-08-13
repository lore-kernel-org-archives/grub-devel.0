Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 07222C52D7B
	for <grub-devel@archiver.kernel.org>; Tue, 13 Aug 2024 15:12:20 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sdtBr-0002oo-5R; Tue, 13 Aug 2024 11:12:03 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <scdbackup@gmx.net>) id 1sdtBp-0002hj-DK
 for grub-devel@gnu.org; Tue, 13 Aug 2024 11:12:01 -0400
Received: from mout.gmx.net ([212.227.17.21])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <scdbackup@gmx.net>) id 1sdtBn-0003aM-H9
 for grub-devel@gnu.org; Tue, 13 Aug 2024 11:12:01 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.net;
 s=s31663417; t=1723561912; x=1724166712; i=scdbackup@gmx.net;
 bh=p+XATBPgS6rTePs8k7+0ABzKAKU7YRYCr/5JsvtPkXo=;
 h=X-UI-Sender-Class:Date:From:To:Subject:Content-Type:Cc:
 References:In-Reply-To:Message-Id:cc:content-transfer-encoding:
 content-type:date:from:message-id:mime-version:reply-to:subject:
 to;
 b=pCsM5bVx61EH8Kn37/aKzPQEdMDzTsmf+EEdrvUAsvMqI9E5nC6NF5y+FaDhK4xo
 jABxL1Mg0FfuBofwtUT8KcO6nyyhYLXP7pBO/KZdfS1OSU7+rDXaFnOWZL6kUAxcp
 BkZD0KZVQsQTiw6CHWDhVyfQQNctBaZtq6KRpHokT7DwRUQ3fYqBS0AqEz+rXFM8a
 shjjSDq5W5jBb3zkc5eN7KO8oAOPvGgn0jqaruZjLHInxnr5EZSkD1cCAjS1iF7Qp
 J6QLd0FfHNGqnox5QTek4FufONgXi/3eLcRwg0GZDxn32q1y/s+x84Pg6fRlI7zIb
 wxao0gURFxFAjA+H2Q==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from scdbackup.webframe.org ([91.8.161.246]) by mail.gmx.net
 (mrgmx104 [212.227.17.168]) with ESMTPSA (Nemesis) id
 1MYeR1-1shLAS3fj1-00RNn7; Tue, 13 Aug 2024 17:11:51 +0200
Date: Tue, 13 Aug 2024 17:11:34 +0200
To: grub-devel@gnu.org
Subject: Re: [PATCH] tests: Let grub_cmd_cryptomount by default operate in
 /tmp rather than in /
References: <20240813135925.ag7ta3ftsea4icgo@tomti.i.net-space.pl>
In-Reply-To: <20240813135925.ag7ta3ftsea4icgo@tomti.i.net-space.pl>
Message-Id: <185630397967478553@scdbackup.webframe.org>
X-Provags-ID: V03:K1:AQxHij6fxPN21FcoRYDXRXBkanVgu0llB9k46PyfQqq72F19L15
 iqXObChPMGd8DKjramWZ2AKJxvfFs+QooKas8To8iBQHj5uvU/wDa/Hcgc42ZuLbjBz7JB7
 YFUctD4A8SKrnO2jMGqZ+RxzSsGGpOaM4UtWEkGb1kYyKqW9/oGIRjXAxRtqVTGhMLE8CoH
 k7fi5BglyTBK+w8N1j+Xg==
UI-OutboundReport: notjunk:1;M01:P0:HDiJ2a6vVQ0=;1+m7g1CpkixyuQuHZswOrN0qNxl
 /QpMCG0jdautCeLbI83ioboXqVHj5JrTgTtybkkEFiwDbMcyaO/sNAYKQwF6XTF05LVJP+c/l
 xSUAQ/N4dxlLrBzzSYO7rfIg0wm/88RQfc+DKf04XeUoEjWMxzvoUcSZ8RvNQzemPC012JCV2
 j4W2n7Arq8jQPCq67/M55x2wALu5WIdgUFCwT2nhYuVucd2BZRvwVNj4y7Gt1RI/+Y3jrmUol
 wRQhdbfODZ2a9o6XObd/hCrN3Y4k2BTy+005IRcgm/3mFNeiS3LR2OPk2SWnb36IuD7sdYQzB
 YTVzzTgCLbys+t7mL6YmcK992m6SuvIA65hJgKnjA+FUbHsbgUR+s0XJ6mChvqW8Gnz1zMx39
 73rjzYMkuGQb41wYNgk1X/uk0BaBKiQ1iMF6oDzmsqmvmYtn++YDFS+YiiOFl7oDN7VMQad26
 JAXuVuddIP9/H+KEO4GuWT+21tsGoZe8dB199/IANgN50noCO5wEv2nD14YwjHJKUGJL+D8/O
 Ds0aO7sVNblBybEUtrxYO8QT1Yb/LMAmgLpNZ1Ue/kwSB1qaN+Z/pl4EuZNmGN3Cv5rPuYJCq
 JTLrxbg2cOfxtviIbIgxg6MwudO9d9EESMHqoDR/EtmQlIe8dC6Q+CKArwV2A1HGOoJBgcPq0
 oNtrgeGTqP5dtogHeeNkoqw5F36Cn6EHhrnZohbOS9ia/h0e5l8ANDs9FXBk7Aobbrc+dUGtg
 INy4lnresl52bJhXi5cmd0wjv+bUWkOIaJjZZ94Vyg94n18xw8KP/vEOv0wsZHDQ6Wx1e4K5p
 AeJeH0OTzWJJvSuBJp7hDJvJozn9Rw0nZeqmxi7MPARNd/dwiqP3yKVWS0fMyDttN9SJeBhed
 5R9aRT0ux7DiP8A==
Received-SPF: pass client-ip=212.227.17.21; envelope-from=scdbackup@gmx.net;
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
Cc: Thomas Schmitt <scdbackup@gmx.net>, development@efficientek.co,
 dkiper@net-space.pl
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

SGksCgppIHdyb3RlOgo+ID4gRnVydGhlciBkZWxldGUgZWFjaCBjcmVhdGVkIGRpcmVjdG9yeSBh
cyBzb29uIGFzIHRoZSBjb21tYW5kIG9mIGl0cwo+ID4gdGVzdCBjYXNlIGlzIGZpbmlzaGVkLgo+
ID4gWy4uLl0KPiA+ICAgICAgbWtkaXIgLXAgIiRUTVBESVIiCj4gPgo+ID4gICAgICBvdXRwdXQ9
YCIkQCIgMj4mMWAgfHwgcmVzPSQ/Cj4gPiArCj4gPiArICAgIHJtZGlyICIkVE1QRElSIgoKRGFu
aWVsIEtpcGVyIHdyb3RlOgo+IHMvcm1kaXIvcm0gLXJmLz8KClRoaXMgaXMgZXF1aXZhbGVudCB0
byB0aGUgcXVlc3Rpb24gd2hldGhlciByZW1haW5pbmcgY29udGVudCBzaGFsbCBiZQpyZW1vdmVk
IHNpbGVudGx5LiBJbiBteSBjYXNlIHRoZSBkaXJlY3RvcmllcyB3ZXJlIGFsbCBlbXB0eS4KClRo
ZSB3b3JrZXIgaW4gVE1QRElSIGlzICBAYnVpbGRkaXJAL2dydWItc2hlbGwtbHVrcy10ZXN0ZXIg
IHdoaWNoIHN0ZW1zCmZyb20gIHRlc3RzL3V0aWwvZ3J1Yi1zaGVsbC1sdWtzLXRlc3Rlci5pbiAu
IEl0IHNob3dzIG93biBlZmZvcnQgdG8gbGVhdmUKYSBjbGVhbiBUTVBESVI6CgogIGNsZWFudXAo
KSB7CiAgICAgIC4uLgogICAgICBpZiBbIC16ICIkZGVidWciIF0gJiYgWyAiJHtSRVQ6LTF9IiAt
ZXEgMCBdOyB0aGVuCiAgICAgICAgICBybSAtcmYgIiRsdWtzdGVzdGRpciIgfHwgOgogICAgICBm
aQogIH0KICB0cmFwIGNsZWFudXAgRVhJVCBJTlQgVEVSTSBLSUxMIFFVSVQKICAuLi4KICBsdWtz
dGVzdGRpcj0iYG1rdGVtcCAtZCAiJHtUTVBESVI6LS90bXB9LyQoYmFzZW5hbWUgIiQwIikuWFhY
WFhYWFhYWCJgIiB8fCBleGl0IDIwCgpTZWVpbmcgdGhlIGNvbmRpdGlvbiBiZWZvcmUgInJtIC1y
ZiIsIGkgZ3Vlc3MgdGVzdHMvZ3J1Yl9jbWRfY3J5cHRvbW91bnQKc2hvdWxkIHJhdGhlciBub3Qg
cmVtb3ZlIHRoZSBkaXJlY3RvcnkgaWYgaXQgaXMgbm90IGVtcHR5LiBBIHNtYXJ0ZXIgd2F5CnRo
YW4gbGV0dGluZyBybWRpciBsb3VkbHkgZmFpbCBzZWVtcyBhcHByb3ByaWF0ZSwgdGhvdWdoLgoK
SWYgeW91IGFncmVlIHRvIG15IGFzc2Vzc21lbnQgaSB3aWxsIHRyeSB0byBwcm9wb3NlIG9uZSBp
biB2Mi4KCi0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0t
LS0tLS0tLS0tLS0tLS0tLS0tLS0tClNlbGYgY3JpdGljaXNtOgoKSSBoYXZlIHJlY29nbml6ZWQg
bWVhbndoaWxlIHRoYXQgdGhlIHByb3Bvc2VkIGdlc3R1cmUKCj4gPiArICAgIDogJHtUTVBESVI6
PS90bXB9CgpzdGVtcyBmcm9tIHRoZSBnbnVsaWIgc3ViZGlyZWN0b3J5IGFuZCBpcyBub3QgdHJh
ZGl0aW9uIGluIHRoZSByZXN0Cm9mIHRoZSBHUlVCIGdpdCByZXBvLgpHUlVCIHRlc3QgdHJhZGl0
aW9uIHNlZW1zIHRvIGJlIHRlbXBvcmFyeSBkZWZhdWx0aW5nIG9mIFRNUERJUiBsaWtlIGluCmxp
bmUgMTc0IG9mIHRlc3RzL2dydWJfY21kX2NyeXB0b21vdW50LmluIDoKCiAgY3NzY3JpcHQ9YG1r
dGVtcCAiJHtUTVBESVI6LS90bXB9L3RtcC5YWFhYWFhYWFhYImAgfHwgZXhpdCA5OQoKSW5kZWVk
IHRoZSBwYXRjaCB3b3VsZCBiZSBsZXNzIG5lZWR5IG9mIGEgbGVuZ3RoeSBjb21tZW50IGlmIGkg
cHJvcG9zZQpzb21ldGhpbmcgbGlrZSB0aGlzIHlldCB1bnRlc3RlZCBjaGFuZ2UgaW5zdGVhZDoK
Ci0gICAgVE1QRElSPSRUTVBESVIvYGVjaG8gLW4gIiQoZGF0ZSArJXMpLiRMT0dQUkVGSVgiIHwg
c2VkIC1lICdzLFsgL10sXyxnJyAtZSAncyw6JCwsZydgCisgICAgVE1QRElSPSIke1RNUERJUjot
L3RtcH0iL2BlY2hvIC1uICIkKGRhdGUgKyVzKS4kTE9HUFJFRklYIiB8IHNlZCAtZSAncyxbIC9d
LF8sZycgLWUgJ3MsOiQsLGcnYAoKSWYgeW91IGFncmVlIHRvIG15IGFzc2Vzc21lbnQsIGkgd2ls
bCBwcm9wb3NlIHRoaXMgaW4gcGF0Y2ggdjIuCihUZXN0ZWQsIG9mIGNvdXJzZS4pCgoKSGF2ZSBh
IG5pY2UgZGF5IDopCgpUaG9tYXMKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcK
aHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
