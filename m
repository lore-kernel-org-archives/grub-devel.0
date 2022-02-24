Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nN934-000432-QE
	for mharc-grub-devel@gnu.org; Thu, 24 Feb 2022 03:00:26 -0500
Received: from eggs.gnu.org ([209.51.188.92]:36558)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <wuxiaotian@loongson.cn>)
 id 1nN933-00042l-C5
 for grub-devel@gnu.org; Thu, 24 Feb 2022 03:00:25 -0500
Received: from mail.loongson.cn ([114.242.206.163]:58836 helo=loongson.cn)
 by eggs.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <wuxiaotian@loongson.cn>) id 1nN930-0001Qu-Jr
 for grub-devel@gnu.org; Thu, 24 Feb 2022 03:00:24 -0500
Received: by ajax-webmail-mail.loongson.cn (Coremail) ; Thu, 24 Feb 2022
 16:00:16 +0800 (GMT+08:00)
X-Originating-IP: [192.168.200.1]
Date: Thu, 24 Feb 2022 16:00:16 +0800 (GMT+08:00)
X-CM-HeaderCharset: UTF-8
From: =?UTF-8?B?5q2m5qCh55Sw?= <wuxiaotian@loongson.cn>
To: "WANG Xuerui" <git@xen0n.name>
Cc: grub-devel@gnu.org, "Zhou Yang" <zhouyang@loongson.cn>
Subject: Re: Re: [PATCH v2 6/8] LoongArch: Add awareness for LoongArch
 relocations
X-Priority: 3
X-Mailer: Coremail Webmail Server Version XT5.0.10a build 20191018(4c4f6d15)
 Copyright (c) 2002-2022 www.mailtech.cn .loongson.cn
In-Reply-To: <22d35c86-d8a4-9835-b3c4-16e70742d523@xen0n.name>
References: <20220223134641.1815-1-wuxiaotian@loongson.cn>
 <20220223134641.1815-7-wuxiaotian@loongson.cn>
 <22d35c86-d8a4-9835-b3c4-16e70742d523@xen0n.name>
Content-Transfer-Encoding: base64
X-CM-CTRLDATA: bWurwGZvb3Rlcl90eHQ9NDAyOjYxMg==
Content-Type: text/plain; charset=UTF-8
MIME-Version: 1.0
Message-ID: <d39134a.98a.17f2abeb94d.Coremail.wuxiaotian@loongson.cn>
X-Coremail-Locale: zh_CN
X-CM-TRANSID: AQAAf9Dx_8sQOxdi4VIGAA--.3892W
X-CM-SenderInfo: 5zx0xtprwlt0o6or00hjvr0hdfq/1tbiAQAHCF3QvO5kiwAAs+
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
X-List-Received-Date: Thu, 24 Feb 2022 08:00:25 -0000

CgomZ3Q7ICZndDsgZGlmZiAtLWdpdCBhL2dydWItY29yZS9rZXJuL2xvb25nYXJjaDY0L2RsLmMg
Yi9ncnViLWNvcmUva2Vybi9sb29uZ2FyY2g2NC9kbC5jCiZndDsgV2UgYXJlIGF0IHBhdGNoIDYg
cmlnaHQgbm93LCB5ZXQgdGhpcyBtYWNybyBpcyBvbmx5IGJlaW5nIGludHJvZHVjZWQgaW4gCiZn
dDsgcGF0Y2ggNy4gU28gbWF5YmUgcmVvcmRlciBvciByZW9yZ2FuaXplIGEgYml0LCB0byBtYWtl
IGVhY2ggc3RlcCBidWlsZGFibGU/CgpUaGFuayB5b3UgZm9yIHlvdXIgcmV2aWV3LgpFbmFibGUg
TG9vbmdBcmNoIGJ1aWxkIGluIHRoZSA4dGggcGF0Y2gsIHRoaXMgZmlsZSB3aWxsIG5vdCBiZSBi
dWlsdCBpbiBvdGhlciBhcmNoaXRlY3R1cmVzLCBzbyBpdCBkb2VzIG5vdCBicmVhayB0aGUgYnVp
bGQuDQoNCuacrOmCruS7tuWPiuWFtumZhOS7tuWQq+aciem+meiKr+S4reenkeeahOWVhuS4muen
mOWvhuS/oeaBr++8jOS7hemZkOS6juWPkemAgee7meS4iumdouWcsOWdgOS4reWIl+WHuueahOS4
quS6uuaIlue+pOe7hOOAguemgeatouS7u+S9leWFtuS7luS6uuS7peS7u+S9leW9ouW8j+S9v+eU
qO+8iOWMheaLrOS9huS4jemZkOS6juWFqOmDqOaIlumDqOWIhuWcsOazhOmcsuOAgeWkjeWItuaI
luaVo+WPke+8ieacrOmCruS7tuWPiuWFtumZhOS7tuS4reeahOS/oeaBr+OAguWmguaenOaCqOmU
meaUtuacrOmCruS7tu+8jOivt+aCqOeri+WNs+eUteivneaIlumCruS7tumAmuefpeWPkeS7tuS6
uuW5tuWIoOmZpOacrOmCruS7tuOAgiANClRoaXMgZW1haWwgYW5kIGl0cyBhdHRhY2htZW50cyBj
b250YWluIGNvbmZpZGVudGlhbCBpbmZvcm1hdGlvbiBmcm9tIExvb25nc29uIFRlY2hub2xvZ3kg
LCB3aGljaCBpcyBpbnRlbmRlZCBvbmx5IGZvciB0aGUgcGVyc29uIG9yIGVudGl0eSB3aG9zZSBh
ZGRyZXNzIGlzIGxpc3RlZCBhYm92ZS4gQW55IHVzZSBvZiB0aGUgaW5mb3JtYXRpb24gY29udGFp
bmVkIGhlcmVpbiBpbiBhbnkgd2F5IChpbmNsdWRpbmcsIGJ1dCBub3QgbGltaXRlZCB0bywgdG90
YWwgb3IgcGFydGlhbCBkaXNjbG9zdXJlLCByZXByb2R1Y3Rpb24gb3IgZGlzc2VtaW5hdGlvbikg
YnkgcGVyc29ucyBvdGhlciB0aGFuIHRoZSBpbnRlbmRlZCByZWNpcGllbnQocykgaXMgcHJvaGli
aXRlZC4gSWYgeW91IHJlY2VpdmUgdGhpcyBlbWFpbCBpbiBlcnJvciwgcGxlYXNlIG5vdGlmeSB0
aGUgc2VuZGVyIGJ5IHBob25lIG9yIGVtYWlsIGltbWVkaWF0ZWx5IGFuZCBkZWxldGUgaXQuIA==


