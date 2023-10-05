Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 08441E92FC6
	for <grub-devel@archiver.kernel.org>; Thu,  5 Oct 2023 21:25:55 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qoVqU-0000OW-Kx; Thu, 05 Oct 2023 17:25:22 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <wqu@suse.de>) id 1qoVea-0005N1-PU
 for grub-devel@gnu.org; Thu, 05 Oct 2023 17:13:04 -0400
Received: from smtp-out2.suse.de ([195.135.220.29])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <wqu@suse.de>) id 1qoVeZ-0005tU-7O
 for grub-devel@gnu.org; Thu, 05 Oct 2023 17:13:04 -0400
Received: from imap2.suse-dmz.suse.de (imap2.suse-dmz.suse.de [192.168.254.74])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (P-521) server-digest SHA512)
 (No client certificate requested)
 by smtp-out2.suse.de (Postfix) with ESMTPS id 09B531F38D;
 Thu,  5 Oct 2023 21:13:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
 t=1696540381; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references:autocrypt:autocrypt;
 bh=BkUBR4oB/rl/+YGsZeOCjrJ98HkqmPSsHOYumjcL6QQ=;
 b=DN1OMdRK/EAf24bUl3gWvdOX6b8ewKtQ4HwHwfDh766Qp26TgzDLlU3OPL7iKZTi7y5XEf
 5FAliVCucjlX5I1X+CHR1yFE7Z46d9ghGZR45fo2ezeIfhhbSTPi/0geJ6yPoKTF2x/cGN
 0uCn0owlEbkdvC/iBBkfIlQ9vg3CmXs=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
 s=susede2_ed25519; t=1696540381;
 h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references:autocrypt:autocrypt;
 bh=BkUBR4oB/rl/+YGsZeOCjrJ98HkqmPSsHOYumjcL6QQ=;
 b=vrf+rkX+J1AuyTEdRyVEuD1ASrWoXXkzFtlUI0tEgQD8bucF+pfsi7cmE7Hd2QxnQtv0oe
 1AmQYaxb7DyDjUCw==
Received: from imap2.suse-dmz.suse.de (imap2.suse-dmz.suse.de [192.168.254.74])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (P-521) server-digest SHA512)
 (No client certificate requested)
 by imap2.suse-dmz.suse.de (Postfix) with ESMTPS id 2D1E5139C2;
 Thu,  5 Oct 2023 21:12:58 +0000 (UTC)
Received: from dovecot-director2.suse.de ([192.168.254.65])
 by imap2.suse-dmz.suse.de with ESMTPSA id Q0+PNtomH2XFdQAAMHmgww
 (envelope-from <wqu@suse.de>); Thu, 05 Oct 2023 21:12:58 +0000
Message-ID: <8139d0cf-de4f-47bb-b97f-8e596234d5f2@suse.de>
Date: Fri, 6 Oct 2023 07:42:54 +1030
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] fs/btrfs: Zero file data not backed by extents
To: Fabian Vogt <fvogt@suse.de>, grub-devel@gnu.org
Cc: Michael Chang <mchang@suse.de>
References: <3258858.44csPzL39Z@linux-e202.suse.de>
Content-Language: en-US
From: Qu Wenruo <wqu@suse.de>
Autocrypt: addr=wqu@suse.de; keydata=
 xsBNBFnVga8BCACyhFP3ExcTIuB73jDIBA/vSoYcTyysFQzPvez64TUSCv1SgXEByR7fju3o
 8RfaWuHCnkkea5luuTZMqfgTXrun2dqNVYDNOV6RIVrc4YuG20yhC1epnV55fJCThqij0MRL
 1NxPKXIlEdHvN0Kov3CtWA+R1iNN0RCeVun7rmOrrjBK573aWC5sgP7YsBOLK79H3tmUtz6b
 9Imuj0ZyEsa76Xg9PX9Hn2myKj1hfWGS+5og9Va4hrwQC8ipjXik6NKR5GDV+hOZkktU81G5
 gkQtGB9jOAYRs86QG/b7PtIlbd3+pppT0gaS+wvwMs8cuNG+Pu6KO1oC4jgdseFLu7NpABEB
 AAHNF1F1IFdlbnJ1byA8d3F1QHN1c2UuZGU+wsCUBBMBCAA+AhsDBQsJCAcCBhUICQoLAgQW
 AgMBAh4BAheAFiEELd9y5aWlW6idqkLhwj2R86El/qgFAmNNIlUFCQ06B6YACgkQwj2R86El
 /qiCxQf/QeNgOApdVMY22eC5X5ukUqQuVUamvzT1BYQ5iisfLan7NaPJdUInNm/jTsClwbAH
 G15/5hcu9pkUS16hS8SNgyUGzN0MCHgB+A+0AqPSIrV77T0LPeYBrbOqn7ZE0nZryCC0w/7Q
 YBrROLZFAOlp76/6kW8y9/kC1QOiD0nqKPw9BJcGgFUutI6af/2Lb3ZC7Q4dLAcERjv6QCf9
 6qXVZShXddnqLtEKtKwHok09JB3Z/OhoMqySBPJPjdarKAtqKSS0y/Qy5W9/W7h973paa4Cf
 vnrriZGyYb++UGhMXNWctJ+Mumf/zlSSQlUBCkCYPo1CnsJLpBbNNpLCvqtwY87ATQRZ1YGv
 AQgAqlPrYeBLMv3PAZ75YhQIwH6c4SNcB++hQ9TCT5gIQNw51+SQzkXIGgmzxMIS49cZcE4K
 Xk/kHw5hieQeQZa60BWVRNXwoRI4ib8okgDuMkD5Kz1WEyO149+BZ7HD4/yK0VFJGuvDJR8T
 7RZwB69uVSLjkuNZZmCmDcDzS0c/SJOg5nkxt1iTtgUETb1wNKV6yR9XzRkrEW/qShChyrS9
 fNN8e9c0MQsC4fsyz9Ylx1TOY/IF/c6rqYoEEfwnpdlz0uOM1nA1vK+wdKtXluCa79MdfaeD
 /dt76Kp/o6CAKLLcjU1Iwnkq1HSrYfY3HZWpvV9g84gPwxwxX0uXquHxLwARAQABwsB8BBgB
 CAAmAhsMFiEELd9y5aWlW6idqkLhwj2R86El/qgFAmNNIm4FCQ06B78ACgkQwj2R86El/qiu
 rwf/csmZbEvoo7bL8GA4xgNloVYTdO12uUgQbxggMnMhhs0jJDiXDrVFH7Q/gA8qy2y7lUn0
 TdZHu9/FKI6YcJEhY+LfbHBuQPlPBoDmba5WDrGNvnBt0eb46F1IFzD9+yDX1odCmyaHX9Bu
 PMaLnrJ9PHG31HZaYUjF7owgPMuU3Dckbjb9quTYs5fLCoVGc4eAWrHKCgwoQbs5wbLnAkwB
 q8D4BuP7peh51hPA4qTCr5FfaG9cSUtluFiUT6ekHVawVifXAnbaUehmy4kIttrmV6Ej7/9K
 FKxlPlOV+CL3Z70/vL4j87My+cF7MCWX6n8vLZhzPOcozm1XSBugJZ66ww==
In-Reply-To: <3258858.44csPzL39Z@linux-e202.suse.de>
Received-SPF: pass client-ip=195.135.220.29; envelope-from=wqu@suse.de;
 helo=smtp-out2.suse.de
X-Spam_score_int: -43
X-Spam_score: -4.4
X-Spam_bar: ----
X-Spam_report: (-4.4 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_MED=-2.3, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Thu, 05 Oct 2023 17:25:21 -0400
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

CgpPbiAyMDIzLzEwLzYgMDA6MjcsIEZhYmlhbiBWb2d0IHdyb3RlOgo+IEltcGxpY2l0IGhvbGVz
IGluIGZpbGUgZGF0YSBuZWVkIHRvIGJlIHplcm9lZCBleHBsaWNpdGx5LCBpbnN0ZWFkIG9mCj4g
anVzdCBsZWF2aW5nIHRoZSBkYXRhIGluIHRoZSBidWZmZXIgdW5pbml0aWFsaXplZC4KPiAKPiBU
aGlzIGxlZCB0byBrZXJuZWxzIHJhbmRvbWx5IGZhaWxpbmcgdG8gYm9vdCBpbiAiZnVuIiB3YXlz
IHdoZW4gbG9hZGVkCj4gZnJvbSBidHJmcyB3aXRoIHRoZSBub19ob2xlcyBmZWF0dXJlIGVuYWJs
ZWQsIGJlY2F1c2UgbGFyZ2UgYmxvY2tzIG9mCj4gemVyb3MgaW4gdGhlIGtlcm5lbCBmaWxlIGNv
bnRhaW5lZCByYW5kb20gZGF0YSBpbnN0ZWFkLgo+IAo+IFNpZ25lZC1vZmYtYnk6IEZhYmlhbiBW
b2d0IDxmdm9ndEBzdXNlLmRlPgoKUmV2aWV3ZWQtYnk6IFF1IFdlbnJ1byA8d3F1QHN1c2UuY29t
PgoKVGhhbmtzLApRdQo+IC0tLQo+ICAgZ3J1Yi1jb3JlL2ZzL2J0cmZzLmMgfCAyICsrCj4gICAx
IGZpbGUgY2hhbmdlZCwgMiBpbnNlcnRpb25zKCspCj4gCj4gZGlmZiAtLWdpdCBhL2dydWItY29y
ZS9mcy9idHJmcy5jIGIvZ3J1Yi1jb3JlL2ZzL2J0cmZzLmMKPiBpbmRleCAxOWJmZjQ2MTAuLmJh
MGM1ODM1MiAxMDA2NDQKPiAtLS0gYS9ncnViLWNvcmUvZnMvYnRyZnMuYwo+ICsrKyBiL2dydWIt
Y29yZS9mcy9idHJmcy5jCj4gQEAgLTE2MDMsNiArMTYwMyw4IEBAIGdydWJfYnRyZnNfZXh0ZW50
X3JlYWQgKHN0cnVjdCBncnViX2J0cmZzX2RhdGEgKmRhdGEsCj4gICAJICAgICAgY3NpemUgPSBn
cnViX2xlX3RvX2NwdTY0IChrZXlfb3V0Lm9mZnNldCkgLSBwb3M7Cj4gICAJICAgICAgaWYgKGNz
aXplID4gbGVuKQo+ICAgCQkgICAgICBjc2l6ZSA9IGxlbjsKPiArCj4gKwkgICAgICBncnViX21l
bXNldCAoYnVmLCAwLCBjc2l6ZSk7Cj4gICAJICAgICAgYnVmICs9IGNzaXplOwo+ICAgCSAgICAg
IHBvcyArPSBjc2l6ZTsKPiAgIAkgICAgICBsZW4gLT0gY3NpemU7CgpfX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApH
cnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8v
Z3J1Yi1kZXZlbAo=
