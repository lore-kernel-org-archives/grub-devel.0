Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 63975C54E58
	for <grub-devel@archiver.kernel.org>; Wed, 20 Mar 2024 13:10:27 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rmvhS-0005Lv-24; Wed, 20 Mar 2024 09:09:46 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <reet@codelabs.ch>) id 1rmsX0-0000HA-D9
 for grub-devel@gnu.org; Wed, 20 Mar 2024 05:46:46 -0400
Received: from mail.codelabs.ch ([2a02:168:860f:1::35])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <reet@codelabs.ch>) id 1rmsWy-0008G1-9n
 for grub-devel@gnu.org; Wed, 20 Mar 2024 05:46:46 -0400
Received: from localhost (localhost [127.0.0.1])
 by mail.codelabs.ch (Postfix) with ESMTP id A9E695A0002;
 Wed, 20 Mar 2024 10:46:40 +0100 (CET)
Received: from mail.codelabs.ch ([127.0.0.1])
 by localhost (fenrir.codelabs.ch [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 4ewuFAvFxtt9; Wed, 20 Mar 2024 10:46:39 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=codelabs.ch;
 s=default; t=1710927999;
 bh=nVReEsuCYisQKNENRr/AajsBpXgukNlmEJ4m07EgbVc=;
 h=Date:From:Subject:To:Cc:From;
 b=zxRaG2XF4xDtpDSZDPUuN/vL9pO1S15uTXXb8JPEjOYPwQ/x8Csptm8IPSmTD3xT0
 d+vY+9KClir6FGx8HF+7V0CwuhEH6f9Dnsm9jij6EkZcXHRlA+t4VDMjwqfn3IrPh1
 fKRjJw3Cf7TWllz9yV6Jp0so60ZDkomqzRK2WB0fWAOQo3ALEMwH4ujl2VJXA1Hw7m
 Keoc9595Q0/QRmoffeuQjKLZdjqdmINf+tFTotu33LfopaatxObJnE3i6Hmd+p10nw
 o6yLTOI1c045/zjnd9MDPQyE1+9W0+2Cxd18liQIXRNCMrJHnmEiI2VzwM6Slkkem/
 x8WkUm61tqurQ==
Received: from [IPV6:2a02:168:860f::41ba] (unknown [IPv6:2a02:168:860f::41ba])
 by mail.codelabs.ch (Postfix) with ESMTPSA id 53E165A0001;
 Wed, 20 Mar 2024 10:46:39 +0100 (CET)
Content-Type: multipart/mixed; boundary="------------ZNXjH3oKfxozbSubuW527E7o"
Message-ID: <1becc31e-5d74-42ff-85ba-b3ad8f319836@codelabs.ch>
Date: Wed, 20 Mar 2024 10:46:39 +0100
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Reto Buerki <reet@codelabs.ch>
Subject: grub-mkrescue with pgp --pubkey might be broken in grub 2.12 on EFI
To: grub-devel@gnu.org
Content-Language: en-US, de-CH
Cc: pete@akeo.ie
Autocrypt: addr=reet@codelabs.ch; keydata=
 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
Received-SPF: pass client-ip=2a02:168:860f:1::35;
 envelope-from=reet@codelabs.ch; helo=mail.codelabs.ch
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, SPF_HELO_PASS=-0.001,
 SPF_PASS=-0.001, T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Wed, 20 Mar 2024 09:09:43 -0400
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
--------------ZNXjH3oKfxozbSubuW527E7o
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi,

The issue has been discussed in a help-grub thread [1], re-posting it 
here as it's a bug/regression in GRUB 2.12. Further analysis from Andrei 
Borzenkov can be found @ [2].

I'm using grub-mkrescue in combination with the pgp --pubkey feature to 
put grub into check_signatures=enforce mode, and to only have signed 
data loaded and processed. Something like:

grub-mkrescue --modules='normal pgp' -o test.iso 
boot/grub/grub.cfg=grub.cfg boot/grub/grub.cfg.sig=grub.cfg.sig --pubkey 
testkey.pub

This used to work with GRUB 2.06 for both efi-x86_64 and pc-i386. With 
GRUB 2.12 however, efi-x86_64 does no longer work.

I traced the problem by omitting the --pubkey argument to grub-mkrescue.

It seems that with GRUB 2.12 a special file is used to determine root, 
e.g. '(hd0)/.disk/2024-03-07-18-32-41-00.uuid'. This can be seen in the 
attached backtrace starting from grub_env_write_root where the correct 
root is set in the check_signatures=no configuration.

The relevant information in the backtrace is the command used to find 
and set root:

search --set=root --file /.disk/2024-03-07-17-16-00-00.uuid

This correctly sets root to (hd0), whereas with the --pubkey argument, 
root remains at (hd0,gpt2) (i.e. fwdevice). The problem seems to be that 
this file is not signed, so grub cannot open it. This results in the 
following error:

error: no such device: /.disk/2024-03-07-19-09-45-00.uuid.

The file is visible via the grub console however, but 'ls' on it returns:

error: not a directory.

Kind regards

Reto Buerki

[1] - https://lists.gnu.org/archive/html/help-grub/2024-03/msg00004.html
[2] - https://lists.gnu.org/archive/html/help-grub/2024-03/msg00007.html
--------------ZNXjH3oKfxozbSubuW527E7o
Content-Type: text/plain; charset=UTF-8; name="backtrace"
Content-Disposition: attachment; filename="backtrace"
Content-Transfer-Encoding: base64

IzAgIGdydWJfZW52X3dyaXRlX3Jvb3QgKHZhcj0weDdiZTMyZTIwLCB2YWw9MHg3ZmVjYTU5
MCAiaGQwIikgYXQga2Vybi9tYWluLmM6MTA0CiMxICAweDAwMDAwMDAwN2UzMWFmMTUgaW4g
Z3J1Yl9lbnZfc2V0IChuYW1lPTxvcHRpbWl6ZWQgb3V0PiwgdmFsPXZhbEBlbnRyeT0weDdm
ZWNhNTkwICJoZDAiKSBhdCBrZXJuL2Vudi5jOjkzCiMyICAweDAwMDAwMDAwN2JlMzdhZGMg
aW4gaXRlcmF0ZV9kZXZpY2UgKG5hbWU9MHg3ZmVjYTU5MCAiaGQwIiwgZGF0YT0weDdmZWNh
NjMwKSBhdCBjb21tYW5kcy9zZWFyY2guYzoxNzgKIzMgIDB4MDAwMDAwMDA3ZTMxNmU1MyBp
biBpdGVyYXRlX2Rpc2sgKGRpc2tfbmFtZT0weDdmZWNhNTkwICJoZDAiLCBkYXRhPTB4N2Zl
Y2E1ZTgpIGF0IGtlcm4vZGV2aWNlLmM6MTQ3CiM0ICAweDAwMDAwMDAwN2UzMTU1ZmYgaW4g
Z3J1Yl9lZmlkaXNrX2l0ZXJhdGUgKGhvb2s9MHg3ZTMxNmUyZSA8aXRlcmF0ZV9kaXNrPiwg
aG9va19kYXRhPTB4N2ZlY2E1ZTgsIHB1bGw9PG9wdGltaXplZCBvdXQ+KSBhdCBkaXNrL2Vm
aS9lZmlkaXNrLmM6NDE0CiM1ICAweDAwMDAwMDAwN2UzMTZmN2EgaW4gZ3J1Yl9kaXNrX2Rl
dl9pdGVyYXRlIChob29rPTB4N2UzMTZlMmUgPGl0ZXJhdGVfZGlzaz4sIGhvb2tfZGF0YT0w
eDdmZWNhNWU4KSBhdCAuLi9pbmNsdWRlL2dydWIvZGlzay5oOjI0NQojNiAgZ3J1Yl9kZXZp
Y2VfaXRlcmF0ZSAoaG9vaz1ob29rQGVudHJ5PTB4N2JlMzc5NDAgPGl0ZXJhdGVfZGV2aWNl
PiwgaG9va19kYXRhPWhvb2tfZGF0YUBlbnRyeT0weDdmZWNhNjMwKSBhdCBrZXJuL2Rldmlj
ZS5jOjE5MwojNyAgMHgwMDAwMDAwMDdiZTM3Y2M5IGluIHRyeSAoY3R4PWN0eEBlbnRyeT0w
eDdmZWNhNjMwKSBhdCBjb21tYW5kcy9zZWFyY2guYzoyODAKIzggIDB4MDAwMDAwMDA3YmUz
N2RmMSBpbiBncnViX3NlYXJjaF9mc19maWxlIChrZXk9MHg3YmUzMjRiOSAiLy5kaXNrLzIw
MjQtMDMtMDctMTctMTYtMDAtMDAudXVpZCIsIHZhcj08b3B0aW1pemVkIG91dD4sIGZsYWdz
PTxvcHRpbWl6ZWQgb3V0PiwgaGludHM9PG9wdGltaXplZCBvdXQ+LCBuaGludHM9PG9wdGlt
aXplZCBvdXQ+KSBhdCBjb21tYW5kcy9zZWFyY2guYzozMDMKIzkgIDB4MDAwMDAwMDA3YmUz
NjU1NSBpbiBncnViX2NtZF9zZWFyY2ggKGN0eHQ9PG9wdGltaXplZCBvdXQ+LCBhcmdjPTEs
IGFyZ3M9MHg3YmUzMjE0MCkgYXQgY29tbWFuZHMvc2VhcmNoX3dyYXAuYzoxOTcKIzEwIDB4
MDAwMDAwMDA3YmVmMTAzOCBpbiBncnViX2V4dGNtZF9kaXNwYXRjaGVyIChjbWQ9PG9wdGlt
aXplZCBvdXQ+LCBhcmdjPTMsIGFyZ3M9MHg3YmUzMjMwOCwgc2NyaXB0PTxvcHRpbWl6ZWQg
b3V0PikgYXQgY29tbWFuZHMvZXh0Y21kLmM6NTUKIzExIDB4MDAwMDAwMDA3ZTMxZmE1YSBp
biBncnViX3Jlc2N1ZV9wYXJzZV9saW5lIChsaW5lPWxpbmVAZW50cnk9MHg3YmUzMmFjMCAi
c2VhcmNoIC0tc2V0PXJvb3QgLS1maWxlIC8uZGlzay8yMDI0LTAzLTA3LTE3LTE2LTAwLTAw
LnV1aWQiLCBnZXRsaW5lPWdldGxpbmVAZW50cnk9MHg3ZTMxZWRkMyA8Z3J1Yl9wYXJzZXJf
ZXhlY3V0ZV9nZXRsaW5lPiwgZ2V0bGluZV9kYXRhPWdldGxpbmVfZGF0YUBlbnRyeT0weDdm
ZWNhN2I4KSBhdCBrZXJuL3Jlc2N1ZV9wYXJzZXIuYzo3NQojMTIgMHgwMDAwMDAwMDdlMzFm
NDJjIGluIGdydWJfcGFyc2VyX2V4ZWN1dGUgKHNvdXJjZT08b3B0aW1pemVkIG91dD4pIGF0
IGtlcm4vcGFyc2VyLmM6MzM4CiMxMyAweDAwMDAwMDAwN2UzMWNhMWEgaW4gZ3J1Yl9tYWlu
ICgpIGF0IGtlcm4vbWFpbi5jOjMyNgojMTQgMHgwMDAwMDAwMDdlMzE1MDE3IGluIHN0YXJ0
ICgpIGF0IHN0YXJ0dXAuUzozNAo=

--------------ZNXjH3oKfxozbSubuW527E7o
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--------------ZNXjH3oKfxozbSubuW527E7o--

