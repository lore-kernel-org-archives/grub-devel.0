Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 85DEED0EE00
	for <grub-devel@archiver.kernel.org>; Tue, 25 Nov 2025 17:35:42 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vNwwi-0007jM-Kp; Tue, 25 Nov 2025 12:35:22 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dev@ingobressler.net>)
 id 1vNwwL-0007cN-HK
 for grub-devel@gnu.org; Tue, 25 Nov 2025 12:35:03 -0500
Received: from mout-p-201.mailbox.org ([2001:67c:2050:0:465::201])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_CHACHA20_POLY1305:256)
 (Exim 4.90_1) (envelope-from <dev@ingobressler.net>)
 id 1vNwwE-0001ao-QI
 for grub-devel@gnu.org; Tue, 25 Nov 2025 12:34:53 -0500
Received: from smtp102.mailbox.org (smtp102.mailbox.org [10.196.197.102])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested)
 by mout-p-201.mailbox.org (Postfix) with ESMTPS id 4dG8vY317Qz9tGP;
 Tue, 25 Nov 2025 18:34:33 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ingobressler.net;
 s=MBO0001; t=1764092073;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=+kxiiaFnxZ34to2Sj4pcBnTrjg3F8EIUYWhPwYfTl24=;
 b=gOQejGMhRYF+pvjKilbqcQZEjZONcQXOiPRJyxPtm6JwWpJKIjryRVucGf8kGwQF84E/IE
 /gf5DLH0rh2XbVfK7zNPhuS0nglAq4sm37oIQybCoGwPJS+0PHrnVLk24ms8Ydy0w3N9im
 C0pbgQUnZWWrlajrGkomRkBCklYMXWwadtdyu+ss1Vh/B/QGCdSaIIDmPmPUaENmapDMDC
 F5P1h4WLfEYn8SfWcYhShTeWrhyuNP07zgEPVU38NEwxklGX9feRq+9LK2qM6YnNBy1RYg
 RYXdSwnWM45ACDYY0pehyuPAuP8FSH7V/oZgKJ/XZv/hfHjs9enH6QGuYFzcgQ==
Content-Type: multipart/mixed; boundary="------------eIp3j0FWVAN0Uw2Pmq00oEXQ"
Message-ID: <12415d99-03ab-4d41-aa3d-b40b7f646120@ingobressler.net>
Date: Tue, 25 Nov 2025 18:34:29 +0100
MIME-Version: 1.0
Subject: Re: bug #65889: cryptomount with keyfile fails because of shim lock
 verifier
To: grub-devel@gnu.org
Cc: John Lane <john@lane.uk.net>,
 Denis 'GNUtoo' Carikli <GNUtoo@cyberdimension.org>,
 Glenn Washburn <development@efficientek.com>, Patrick Steinhardt <ps@pks.im>
References: <d72bf438-2da6-4891-9204-f2dc0c649b73@ingobressler.net>
 <20251124103052.cffv43b4eavqscsu@tomti.i.net-space.pl>
From: =?UTF-8?Q?Ingo_Bre=C3=9Fler?= <dev@ingobressler.net>
Content-Language: de-DE
In-Reply-To: <20251124103052.cffv43b4eavqscsu@tomti.i.net-space.pl>
Received-SPF: pass client-ip=2001:67c:2050:0:465::201;
 envelope-from=dev@ingobressler.net; helo=mout-p-201.mailbox.org
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, SPF_HELO_PASS=-0.001,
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
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

This is a multi-part message in MIME format.
--------------eIp3j0FWVAN0Uw2Pmq00oEXQ
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

Hi,

thanks for your feedback so far!
Attached is the patch file - It's just the unified diff output in a file, right?
Please let me know if I can prepare something else.

I'd be happy to learn about any (security) implications with merging that into grub source.

Thanks & best regards
Ingo

On 24.11.25 11:30, Daniel Kiper wrote:
> Hi,
> 
> Adding John, Denis, Glenn and Patrick...
> 
> On Sun, Nov 23, 2025 at 10:27:20PM +0100, Ingo Breßler wrote:
>> Hi grub developers,
>>
>> I found this bug description (https://savannah.gnu.org/bugs/?func=detailitem&item_id=65889) which I can confirm (with 2.14rc1). I am also interested in the suggested modification and I am wondering if there are any security implications which stand against making this change?
>>
>> Since, there is also GRUB_FILE_TYPE_ZFS_ENCRYPTION_KEY allowed in the same file, I guess the other encryption key file types should be ok to add as well? The suggested patch would be:
>>
>> diff --git a/grub-core/kern/efi/sb.c b/grub-core/kern/efi/sb.c
>> index 4409e03c5..b2bf38a54 100644
>> --- a/grub-core/kern/efi/sb.c
>> +++ b/grub-core/kern/efi/sb.c
>> @@ -152,6 +152,8 @@ shim_lock_verifier_init (grub_file_t io __attribute__ ((unused)),
>>       case GRUB_FILE_TYPE_TESTLOAD:
>>       case GRUB_FILE_TYPE_GET_SIZE:
>>       case GRUB_FILE_TYPE_ZFS_ENCRYPTION_KEY:
>> +    case GRUB_FILE_TYPE_CRYPTODISK_ENCRYPTION_KEY:
>> +    case GRUB_FILE_TYPE_CRYPTODISK_DETACHED_HEADER:
>>       case GRUB_FILE_TYPE_CAT:
>>       case GRUB_FILE_TYPE_HEXCAT:
>>       case GRUB_FILE_TYPE_CMP:
>>
>> Please let us know, what considerations would discourage the accepting the patch.
> 
> I cannot see any problems with these file types but I want to hear from
> folks mentioned above what they think about them too. So, please prepare
> a patch then send it to grub-devel and CC John, Denis, Glenn and Patrick.
> 
>> Thank you very much and best regards!
>> Ingo
>>
>>> Hi. I have posted a bug here and described it .
>>>
>>> I reviewed source code and find out the cause:
>>>
>>> type "GRUB_FILE_TYPE_CRYPTODISK_ENCRYPTION_KEY" which is defined in file "grub-core/disk/cryptodisk.c" is not included in "grub-core/kern/efi/sb.c" in "shim_lock_verifier_init" . because of that grub will deny loading keyfile and says "error: prohibited by secure boot policy" . So in order to fix that, we should simply add two lines of below in switch case statement of the image attachment:
>>>
>>> 1  case GRUB_FILE_TYPE_CRYPTODISK_ENCRYPTION_KEY:
>>> 2  case GRUB_FILE_TYPE_CRYPTODISK_DETACHED_HEADER:
>>>
>>> I've done and built it with this modification and it was OK.
>>>
>>> Thanks.
> 
> Daniel

--------------eIp3j0FWVAN0Uw2Pmq00oEXQ
Content-Type: text/x-patch; charset=UTF-8;
 name="sb_allow_cryptdisk_file_type.patch"
Content-Disposition: attachment; filename="sb_allow_cryptdisk_file_type.patch"
Content-Transfer-Encoding: base64

ZGlmZiAtLWdpdCBhL2dydWItY29yZS9rZXJuL2VmaS9zYi5jIGIvZ3J1Yi1jb3JlL2tlcm4v
ZWZpL3NiLmMKaW5kZXggNDQwOWUwM2M1Li5iMmJmMzhhNTQgMTAwNjQ0Ci0tLSBhL2dydWIt
Y29yZS9rZXJuL2VmaS9zYi5jCisrKyBiL2dydWItY29yZS9rZXJuL2VmaS9zYi5jCkBAIC0x
NTIsNiArMTUyLDggQEAgc2hpbV9sb2NrX3ZlcmlmaWVyX2luaXQgKGdydWJfZmlsZV90IGlv
IF9fYXR0cmlidXRlX18gKCh1bnVzZWQpKSwKICAgICBjYXNlIEdSVUJfRklMRV9UWVBFX1RF
U1RMT0FEOgogICAgIGNhc2UgR1JVQl9GSUxFX1RZUEVfR0VUX1NJWkU6CiAgICAgY2FzZSBH
UlVCX0ZJTEVfVFlQRV9aRlNfRU5DUllQVElPTl9LRVk6CisgICAgY2FzZSBHUlVCX0ZJTEVf
VFlQRV9DUllQVE9ESVNLX0VOQ1JZUFRJT05fS0VZOgorICAgIGNhc2UgR1JVQl9GSUxFX1RZ
UEVfQ1JZUFRPRElTS19ERVRBQ0hFRF9IRUFERVI6CiAgICAgY2FzZSBHUlVCX0ZJTEVfVFlQ
RV9DQVQ6CiAgICAgY2FzZSBHUlVCX0ZJTEVfVFlQRV9IRVhDQVQ6CiAgICAgY2FzZSBHUlVC
X0ZJTEVfVFlQRV9DTVA6Cg==

--------------eIp3j0FWVAN0Uw2Pmq00oEXQ
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--------------eIp3j0FWVAN0Uw2Pmq00oEXQ--

