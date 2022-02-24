Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nN3ct-0004jO-KC
	for mharc-grub-devel@gnu.org; Wed, 23 Feb 2022 21:13:03 -0500
Received: from eggs.gnu.org ([209.51.188.92]:39110)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <wuxiaotian@loongson.cn>)
 id 1nN3cr-0004jF-TG
 for grub-devel@gnu.org; Wed, 23 Feb 2022 21:13:01 -0500
Received: from mail.loongson.cn ([114.242.206.163]:38816 helo=loongson.cn)
 by eggs.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <wuxiaotian@loongson.cn>) id 1nN3cp-0000KG-1m
 for grub-devel@gnu.org; Wed, 23 Feb 2022 21:13:01 -0500
Received: by ajax-webmail-mail.loongson.cn (Coremail) ; Thu, 24 Feb 2022
 10:12:53 +0800 (GMT+08:00)
X-Originating-IP: [192.168.200.1]
Date: Thu, 24 Feb 2022 10:12:53 +0800 (GMT+08:00)
X-CM-HeaderCharset: UTF-8
From: =?UTF-8?B?5q2m5qCh55Sw?= <wuxiaotian@loongson.cn>
To: "John Paul Adrian Glaubitz" <glaubitz@physik.fu-berlin.de>
Cc: "The development of GNU GRUB" <grub-devel@gnu.org>, git@xen0n.name
Subject: Re: Re: [PATCH v2 0/8] Add support for LoongArch
X-Priority: 3
X-Mailer: Coremail Webmail Server Version XT5.0.10a build 20191018(4c4f6d15)
 Copyright (c) 2002-2022 www.mailtech.cn .loongson.cn
In-Reply-To: <75160ab3-463d-0762-a436-4bba710a99bc@physik.fu-berlin.de>
References: <20220223134641.1815-1-wuxiaotian@loongson.cn>
 <75160ab3-463d-0762-a436-4bba710a99bc@physik.fu-berlin.de>
Content-Transfer-Encoding: base64
X-CM-CTRLDATA: 1FFRPGZvb3Rlcl90eHQ9MjYyOjYxMg==
Content-Type: text/plain; charset=UTF-8
MIME-Version: 1.0
Message-ID: <7bea181.6db.17f2980af65.Coremail.wuxiaotian@loongson.cn>
X-Coremail-Locale: zh_CN
X-CM-TRANSID: AQAAf9Dx_8ul6RZiyScGAA--.3753W
X-CM-SenderInfo: 5zx0xtprwlt0o6or00hjvr0hdfq/1tbiAQAHCF3QvO5eMQABs-
X-Coremail-Antispam: 1Ur529EdanIXcx71UUUUU7IcSsGvfJ3iIAIbVAYjsxI4VWxJw
 CS07vEb4IE77IF4wCS07vE1I0E4x80FVAKz4kxMIAIbVAFxVCaYxvI4VCIwcAKzIAtYxBI
 daVFxhVjvjDU=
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
X-List-Received-Date: Thu, 24 Feb 2022 02:13:02 -0000

Jmd0OyBJcyB0aGVyZSBhbnkgY2hhbmNlIHRoZSBzdXBwb3J0IGZvciBtaXBzNjRlbCBFRkkgWzFd
IGNvdWxkIGJlIHVwc3RyZWFtZWQgYXMgd2VsbD8KClRoaXMgc2VyaWVzIG9mIHBhdGNoZXMgaXMg
b25seSB0byBzdXBwb3J0IExvb25nQXJjaC4KCk1heWJlIHlvdSBjYW4gY29udGFjdCB0aGUgb3Jp
Z2luYWwgYXV0aG9yIHRvIGFzazogaHR0cHM6Ly9saXN0cy5ub25nbnUub3JnL2FyY2hpdmUvaHRt
bC9ncnViLWRldmVsLzIwMTUtMDYvbXNnMDAwMzguaHRtbA0KDQrmnKzpgq7ku7blj4rlhbbpmYTk
u7blkKvmnInpvpnoiq/kuK3np5HnmoTllYbkuJrnp5jlr4bkv6Hmga/vvIzku4XpmZDkuo7lj5Hp
gIHnu5nkuIrpnaLlnLDlnYDkuK3liJflh7rnmoTkuKrkurrmiJbnvqTnu4TjgILnpoHmraLku7vk
vZXlhbbku5bkurrku6Xku7vkvZXlvaLlvI/kvb/nlKjvvIjljIXmi6zkvYbkuI3pmZDkuo7lhajp
g6jmiJbpg6jliIblnLDms4TpnLLjgIHlpI3liLbmiJbmlaPlj5HvvInmnKzpgq7ku7blj4rlhbbp
mYTku7bkuK3nmoTkv6Hmga/jgILlpoLmnpzmgqjplJnmlLbmnKzpgq7ku7bvvIzor7fmgqjnq4vl
jbPnlLXor53miJbpgq7ku7bpgJrnn6Xlj5Hku7bkurrlubbliKDpmaTmnKzpgq7ku7bjgIIgDQpU
aGlzIGVtYWlsIGFuZCBpdHMgYXR0YWNobWVudHMgY29udGFpbiBjb25maWRlbnRpYWwgaW5mb3Jt
YXRpb24gZnJvbSBMb29uZ3NvbiBUZWNobm9sb2d5ICwgd2hpY2ggaXMgaW50ZW5kZWQgb25seSBm
b3IgdGhlIHBlcnNvbiBvciBlbnRpdHkgd2hvc2UgYWRkcmVzcyBpcyBsaXN0ZWQgYWJvdmUuIEFu
eSB1c2Ugb2YgdGhlIGluZm9ybWF0aW9uIGNvbnRhaW5lZCBoZXJlaW4gaW4gYW55IHdheSAoaW5j
bHVkaW5nLCBidXQgbm90IGxpbWl0ZWQgdG8sIHRvdGFsIG9yIHBhcnRpYWwgZGlzY2xvc3VyZSwg
cmVwcm9kdWN0aW9uIG9yIGRpc3NlbWluYXRpb24pIGJ5IHBlcnNvbnMgb3RoZXIgdGhhbiB0aGUg
aW50ZW5kZWQgcmVjaXBpZW50KHMpIGlzIHByb2hpYml0ZWQuIElmIHlvdSByZWNlaXZlIHRoaXMg
ZW1haWwgaW4gZXJyb3IsIHBsZWFzZSBub3RpZnkgdGhlIHNlbmRlciBieSBwaG9uZSBvciBlbWFp
bCBpbW1lZGlhdGVseSBhbmQgZGVsZXRlIGl0LiA=

