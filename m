Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id A15B2C5AD49
	for <grub-devel@archiver.kernel.org>; Thu, 29 May 2025 14:35:46 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uKeLw-00033g-Ri; Thu, 29 May 2025 10:35:28 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <contact+bugs+gnu@yannsalmon.fr>)
 id 1uKdoR-00045j-1T
 for grub-devel@gnu.org; Thu, 29 May 2025 10:00:51 -0400
Received: from mut-mta1-se01b-zose1-rescue-fr.yulpa.io ([185.49.22.249])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <contact+bugs+gnu@yannsalmon.fr>)
 id 1uKdoN-0000pS-N9
 for grub-devel@gnu.org; Thu, 29 May 2025 10:00:50 -0400
Received: from [185.217.155.54] (helo=mut-zose1-mta-hub-outmua01b-fr.yulpa.io)
 by mut-mta1-se01b-fr.yulpa.io with esmtps
 (TLSv1.3:TLS_AES_256_GCM_SHA384:256) (Exim 4.92)
 (envelope-from <contact+bugs+gnu@yannsalmon.fr>) id 1uKdoA-006ImF-3P
 for grub-devel@gnu.org; Thu, 29 May 2025 16:00:41 +0200
Received: from localhost (localhost [127.0.0.1])
 by mut-zose1-mta-hub-outmua01b-fr.yulpa.io (Postfix) with ESMTP id C757B1017B4
 for <grub-devel@gnu.org>; Thu, 29 May 2025 16:00:33 +0200 (CEST)
Received: from mut-zose1-mta-hub-outmua01b-fr.yulpa.io ([127.0.0.1])
 by localhost (mut-zose1-mta-hub-outmua01b-fr.yulpa.io [127.0.0.1])
 (amavisd-new, port 10032)
 with ESMTP id 85l6HSu9BdLN for <grub-devel@gnu.org>;
 Thu, 29 May 2025 16:00:32 +0200 (CEST)
Received: from localhost (localhost [127.0.0.1])
 by mut-zose1-mta-hub-outmua01b-fr.yulpa.io (Postfix) with ESMTP id A100F10176C
 for <grub-devel@gnu.org>; Thu, 29 May 2025 16:00:32 +0200 (CEST)
DKIM-Filter: OpenDKIM Filter v2.10.3 mut-zose1-mta-hub-outmua01b-fr.yulpa.io
 A100F10176C
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yannsalmon.fr;
 s=18D00DCA-BA5E-11E8-9CC4-770762D037A4; t=1748527232;
 bh=6UTmzRdFflgkrLg/r1B7zGIZmjPIokZqI++b0b+G+Gw=;
 h=Message-ID:Date:MIME-Version:To:From;
 b=nBqhmaZXtSrnyaohmBm6GOGPKJWF4nWf9KyRe4To6iBv+YqY3L1Xp3ZYbsC617ddi
 MXlwX6W28L61FbPqPmBzCf8bmWBQN8lbiF99przIWu8dJOgvm/eTLUrVL6tbarlNKG
 Pko0wWyfI0uh1JbqLsDqZ4yhLhJxXT0eCKvjFNSJfi6eTTPKbITNB44h2JR0ojN6h/
 9mSwC9FUN1JzqjXawZm7sQUbYO4ED/n1IkOyKFtDeE0BrtVyfKPcQIfSpidKib4T68
 Ak/9S3A7KoTVoSFnknk+nAUQxpjPhAdHm675ovyMqMSMx2461brDIpdIPfLc1Vruji
 kE63mUkjYOdKA==
X-Virus-Scanned: amavisd-new at mut-zose1.yulpa.io
Received: from mut-zose1-mta-hub-outmua01b-fr.yulpa.io ([127.0.0.1])
 by localhost (mut-zose1-mta-hub-outmua01b-fr.yulpa.io [127.0.0.1])
 (amavisd-new, port 10026)
 with ESMTP id CUusS9cZIfyY for <grub-devel@gnu.org>;
 Thu, 29 May 2025 16:00:32 +0200 (CEST)
Received: from [192.168.1.68] (176-141-206-57.abo.bbox.fr [176.141.206.57])
 (Authenticated sender: contact@yannsalmon.fr)
 by mut-zose1-mta-hub-outmua01b-fr.yulpa.io (Postfix) with ESMTPSA id
 5F430100E12
 for <grub-devel@gnu.org>; Thu, 29 May 2025 16:00:32 +0200 (CEST)
Content-Type: multipart/mixed; boundary="------------g0gcyuMvpPbSHxxG5Vsp7nTG"
Message-ID: <0d0a49ce-e63d-4898-84b9-cf854cfa32ac@yannsalmon.fr>
Date: Thu, 29 May 2025 16:00:31 +0200
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: grub-devel@gnu.org
Content-Language: en-GB, fr
Subject: Proposal to simplify configuration of password protection
X-Originating-IP: 185.217.155.54
X-yulPa-Domain: mut-zose1.yulpa.io
X-yulPa-Username: 185.217.155.54
Authentication-Results: yulpa.io;
 auth=pass smtp.auth=185.217.155.54@mut-zose1.yulpa.io
X-yulPa-Outgoing-Class: ham
X-yulPa-Outgoing-Evidence: Combined (0.20)
X-Recommended-Action: accept
X-Filter-ID: Pt3MvcO5N4iKaDQ5O6lkdGlMVN6RH8bjRMzItlySaT/q2hNrChF+CHgb1Ts/YViTPUtbdvnXkggZ
 3YnVId/Y5jcf0yeVQAvfjHznO7+bT5zm/d4p6BEbWqwGfzxN0NdubA/nwrcN5XO9vX75jP2nU4ij
 i36XRgdh710R8KiFxFXilbHtbFYVmmyNP/jzd7CCzPgfBgZM0FjuQW6Y55dUiQZmnW/XN+tohdLu
 D74c7RJgMnFHSyVSIH/fxBK4iTwfg8CBO1Snvm6qXHQp7O9kdazc+GgbNwpSYYDparq6G8i9yo3h
 bgHywRrSnPD4zcIvnJrgScHt+gjdYMBYQipBHr77E21JwZuHj/4EgBs5dt9938rZB4ZdMLzj2B7y
 7EYDPbitB7379e1yUs5NUxGr1bvatWWiSP0Jxll7g1bGZi1tya+a8zY4apMTYrX7m7VFJakH3lAZ
 SYuWMmqZ92h7f8DT9ZG0CmXc0v4tKHsUSjuO8OL3MKmWpyx7GTPK+LOWY5R6BpcvGp3jcY/qUcse
 g7VRAzeOsvgAV5QompPxrkfi9hmPKuiBYMIBAmK2NFHJ2+mjZSBX08/Qa05JAIPdanoSKlHMxVnk
 urBPHtW+f1JZBGKGpZFwJprvIwY1weIqGl4NeaWaStT3KfZ2FG3qbJBKYzVftVNv9xehuqugu65P
 6FV1K2SYhH6flzObCmtSGOgDJIFV9JYCPPHRv76ppmST6RDEilFyLiEmMab2kil+y7TZ58UyHBpJ
 jv9hCxZgppUXCZdEeE09yYfG4WcQpy/R09lIg+XX1sBXzlopzLgBq7GWo+7sXj8hviV8er1OEFJ5
 WaUT9q073t7iXrWcjYW+axx2DzNv8BNlsyaVn+XfjFMqi8o0CUpsbvhJVX7P3UVkhX78ZcdZtWJt
 ri4lXbSzK9a8pN9hEuUONvgyqgMWfqac+s+Iu6rymrH9iWccsFj2S1jy4zhGF/47w3F38mYzL+jz
 eNVdNx9v2TSctZtqjnkKi3QvjYkYA1NPucU5ngnanoni4lyqkUgIckeB2oBBHPhKpeE4/l92JC3u
 W7lP2+acZAALFBTGnQ4AtzLh/xsUYThWBfYXkzvuOoDLIg==
X-Report-Abuse-To: spam@mut-mta1-se01a-fr.yulpa.io
X-Complaints-To: abuse@mut-mta1-se01a-fr.yulpa.io
Received-SPF: pass client-ip=185.49.22.249;
 envelope-from=contact+bugs+gnu@yannsalmon.fr;
 helo=mut-mta1-se01b-zose1-rescue-fr.yulpa.io
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_VALIDITY_CERTIFIED_BLOCKED=0.001, RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Thu, 29 May 2025 10:35:27 -0400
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
From: Yann Salmon via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Yann Salmon <contact+bugs+gnu@yannsalmon.fr>
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

This is a multi-part message in MIME format.
--------------g0gcyuMvpPbSHxxG5Vsp7nTG
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hello,

The attached patch aims at giving system administrators an easier way to 
configure which entries are accessible at boot when a password has been set.

Currently, when a password is set, it is required not only to do 
advanced stuff at boot time, but also to boot the menu entries.

A common use case is when an administrator wants to prevent users from 
using the grub shell or booting recovery entries, but not from using the 
standard boot options.

Currently, administrators must either write grub.cfg themselves or alter 
the scripts used by grub-mkconfig to add --unrestricted to the relevant 
entries.

This patch adds two optional variables, GRUB_SECURITY_LINUX_DEFAULT and 
GRUB_SECURITY_LINUX_RECOVERY, to grub simple configuration scheme. The 
variables are used by the 10_linux script to add a specific security 
option (eg. --unrestricted) to ordinary entries or to recovery entries 
respectively.

The modification is conservative: if no option is set in 
/etc/default/grub, grub-mkconfig will generate the same grub.cfg as before.

The idea may be expanded to other OS families.

-- 
Cordialement,

Yann Salmon

--------------g0gcyuMvpPbSHxxG5Vsp7nTG
Content-Type: text/x-patch; charset=UTF-8;
 name="0001-Adding-configuration-options-for-Linux-unrestricted-.patch"
Content-Disposition: attachment;
 filename*0="0001-Adding-configuration-options-for-Linux-unrestricted-.pa";
 filename*1="tch"
Content-Transfer-Encoding: base64

RnJvbSBlZmE3OGMzNmMwMTQ0NDI0ZDRhZDJiOTAxNGY1ZDNiYTg5YjA3ZmE3IE1vbiBTZXAg
MTcgMDA6MDA6MDAgMjAwMQpGcm9tOiBZYW5uIFNhbG1vbiA8bm9tYWlsQHlhbm5zYWxtb24u
ZnI+CkRhdGU6IFRodSwgMjkgTWF5IDIwMjUgMTU6NDY6NTggKzAyMDAKU3ViamVjdDogW1BB
VENIXSBBZGRpbmcgY29uZmlndXJhdGlvbiBvcHRpb25zIGZvciBMaW51eCAtLXVucmVzdHJp
Y3RlZCBlbnRyaWVzCgotLS0KIHV0aWwvZ3J1Yi1ta2NvbmZpZy5pbiAgIHwgIDQgKysrLQog
dXRpbC9ncnViLmQvMTBfbGludXguaW4gfCAyMyArKysrKysrKysrKysrKysrKy0tLS0tLQog
MiBmaWxlcyBjaGFuZ2VkLCAyMCBpbnNlcnRpb25zKCspLCA3IGRlbGV0aW9ucygtKQoKZGlm
ZiAtLWdpdCBhL3V0aWwvZ3J1Yi1ta2NvbmZpZy5pbiBiL3V0aWwvZ3J1Yi1ta2NvbmZpZy5p
bgppbmRleCAzMmM0ODBkYWUuLjRiMGNjZGEwNiAxMDA2NDQKLS0tIGEvdXRpbC9ncnViLW1r
Y29uZmlnLmluCisrKyBiL3V0aWwvZ3J1Yi1ta2NvbmZpZy5pbgpAQCAtMjU1LDcgKzI1NSw5
IEBAIGV4cG9ydCBHUlVCX0RFRkFVTFQgXAogICBHUlVCX0VOQUJMRV9DUllQVE9ESVNLIFwK
ICAgR1JVQl9CQURSQU0gXAogICBHUlVCX09TX1BST0JFUl9TS0lQX0xJU1QgXAotICBHUlVC
X0RJU0FCTEVfU1VCTUVOVQorICBHUlVCX0RJU0FCTEVfU1VCTUVOVSBcCisgIEdSVUJfU0VD
VVJJVFlfTElOVVhfREVGQVVMVCBcCisgIEdSVUJfU0VDVVJJVFlfTElOVVhfUkVDT1ZFUlkK
IAogaWYgdGVzdCAieCR7Z3J1Yl9jZmd9IiAhPSAieCI7IHRoZW4KICAgcm0gLWYgIiR7Z3J1
Yl9jZmd9Lm5ldyIKZGlmZiAtLWdpdCBhL3V0aWwvZ3J1Yi5kLzEwX2xpbnV4LmluIGIvdXRp
bC9ncnViLmQvMTBfbGludXguaW4KaW5kZXggY2MzOTNiZTdlLi4zNjFlNGFmNDAgMTAwNjQ0
Ci0tLSBhL3V0aWwvZ3J1Yi5kLzEwX2xpbnV4LmluCisrKyBiL3V0aWwvZ3J1Yi5kLzEwX2xp
bnV4LmluCkBAIC0zNSw2ICszNSwxMyBAQCBlbHNlCiAgIENMQVNTPSItLWNsYXNzICQoZWNo
byAke0dSVUJfRElTVFJJQlVUT1J9IHwgdHIgJ0EtWicgJ2EteicgfCBjdXQgLWQnICcgLWYx
fExDX0FMTD1DIHNlZCAncyxbXls6YWxudW06XV9dLF8sZycpICR7Q0xBU1N9IgogZmkKIAor
aWYgWyAieCR7R1JVQl9TRUNVUklUWV9MSU5VWF9ERUZBVUxUfSIgPSAieCIgXSA7IHRoZW4K
KyAgR1JVQl9TRUNVUklUWV9MSU5VWF9ERUZBVUxUPSIiCitmaQorCitpZiBbICJ4JHtHUlVC
X1NFQ1VSSVRZX0xJTlVYX1JFQ09WRVJZfSIgPSAieCIgXSA7IHRoZW4KKyAgR1JVQl9TRUNV
UklUWV9MSU5VWF9SRUNPVkVSWT0iIgorZmkKICMgbG9vcC1BRVMgYXJyYW5nZXMgdGhpbmdz
IHNvIHRoYXQgL2Rldi9sb29wL1ggY2FuIGJlIG91ciByb290IGRldmljZSwgYnV0CiAjIHRo
ZSBpbml0cmRzIHRoYXQgTGludXggdXNlcyBkb24ndCBsaWtlIHRoYXQuCiBjYXNlICR7R1JV
Ql9ERVZJQ0V9IGluCkBAIC04Nyw2ICs5NCw3IEBAIGxpbnV4X2VudHJ5ICgpCiAgIHZlcnNp
b249IiQyIgogICB0eXBlPSIkMyIKICAgYXJncz0iJDQiCisgIHNlY3VyaXR5PSIkNSIKIAog
ICBpZiBbIC16ICIkYm9vdF9kZXZpY2VfaWQiIF07IHRoZW4KICAgICAgIGJvb3RfZGV2aWNl
X2lkPSIkKGdydWJfZ2V0X2RldmljZV9pZCAiJHtHUlVCX0RFVklDRX0iKSIKQEAgLTEwNCw5
ICsxMTIsOSBAQCBsaW51eF9lbnRyeSAoKQogCSAgdGl0bGVfY29ycmVjdGlvbl9jb2RlPSIk
e3RpdGxlX2NvcnJlY3Rpb25fY29kZX1pZiBbIFwieFwkZGVmYXVsdFwiID0gJyRxdW90ZWQn
IF07IHRoZW4gZGVmYXVsdD0nJChlY2hvICIkcmVwbGFjZW1lbnRfdGl0bGUiIHwgZ3J1Yl9x
dW90ZSknOyBmaTsiCiAJICBncnViX3dhcm4gIiQoZ2V0dGV4dF9wcmludGYgIlBsZWFzZSBk
b24ndCB1c2Ugb2xkIHRpdGxlIFxgJXMnIGZvciBHUlVCX0RFRkFVTFQsIHVzZSBcYCVzJyAo
Zm9yIHZlcnNpb25zIGJlZm9yZSAyLjAwKSBvciBcYCVzJyAoZm9yIDIuMDAgb3IgbGF0ZXIp
IiAiJEdSVUJfQUNUVUFMX0RFRkFVTFQiICIkcmVwbGFjZW1lbnRfdGl0bGUiICJnbnVsaW51
eC1hZHZhbmNlZC0kYm9vdF9kZXZpY2VfaWQ+Z251bGludXgtJHZlcnNpb24tJHR5cGUtJGJv
b3RfZGV2aWNlX2lkIikiCiAgICAgICBmaQotICAgICAgZWNobyAibWVudWVudHJ5ICckKGVj
aG8gIiR0aXRsZSIgfCBncnViX3F1b3RlKScgJHtDTEFTU30gXCRtZW51ZW50cnlfaWRfb3B0
aW9uICdnbnVsaW51eC0kdmVyc2lvbi0kdHlwZS0kYm9vdF9kZXZpY2VfaWQnIHsiIHwgc2Vk
ICJzL14vJHN1Ym1lbnVfaW5kZW50YXRpb24vIgorICAgICAgZWNobyAibWVudWVudHJ5ICck
KGVjaG8gIiR0aXRsZSIgfCBncnViX3F1b3RlKScgJHtDTEFTU30gJHNlY3VyaXR5IFwkbWVu
dWVudHJ5X2lkX29wdGlvbiAnZ251bGludXgtJHZlcnNpb24tJHR5cGUtJGJvb3RfZGV2aWNl
X2lkJyB7IiB8IHNlZCAicy9eLyRzdWJtZW51X2luZGVudGF0aW9uLyIKICAgZWxzZQotICAg
ICAgZWNobyAibWVudWVudHJ5ICckKGVjaG8gIiRvcyIgfCBncnViX3F1b3RlKScgJHtDTEFT
U30gXCRtZW51ZW50cnlfaWRfb3B0aW9uICdnbnVsaW51eC1zaW1wbGUtJGJvb3RfZGV2aWNl
X2lkJyB7IiB8IHNlZCAicy9eLyRzdWJtZW51X2luZGVudGF0aW9uLyIKKyAgICAgIGVjaG8g
Im1lbnVlbnRyeSAnJChlY2hvICIkb3MiIHwgZ3J1Yl9xdW90ZSknICR7Q0xBU1N9ICRzZWN1
cml0eSBcJG1lbnVlbnRyeV9pZF9vcHRpb24gJ2dudWxpbnV4LXNpbXBsZS0kYm9vdF9kZXZp
Y2VfaWQnIHsiIHwgc2VkICJzL14vJHN1Ym1lbnVfaW5kZW50YXRpb24vIgogICBmaSAgICAg
IAogICBpZiBbIHgkdHlwZSAhPSB4cmVjb3ZlcnkgXSA7IHRoZW4KICAgICAgIHNhdmVfZGVm
YXVsdF9lbnRyeSB8IGdydWJfYWRkX3RhYgpAQCAtMjg1LDcgKzI5Myw4IEBAIGZvciBsaW51
eCBpbiAke3JldmVyc2Vfc29ydGVkX2xpc3R9OyBkbwogCiAgIGlmIFsgIngkaXNfdG9wX2xl
dmVsIiA9IHh0cnVlIF0gJiYgWyAieCR7R1JVQl9ESVNBQkxFX1NVQk1FTlV9IiAhPSB4dHJ1
ZSBdOyB0aGVuCiAgICAgbGludXhfZW50cnkgIiR7T1N9IiAiJHt2ZXJzaW9ufSIgc2ltcGxl
IFwKLSAgICAiJHtHUlVCX0NNRExJTkVfTElOVVh9ICR7R1JVQl9DTURMSU5FX0xJTlVYX0RF
RkFVTFR9IgorICAgICIke0dSVUJfQ01ETElORV9MSU5VWH0gJHtHUlVCX0NNRExJTkVfTElO
VVhfREVGQVVMVH0iIFwKKyAgICAiJHtHUlVCX1NFQ1VSSVRZX0xJTlVYX0RFRkFVTFR9Igog
CiAgICAgc3VibWVudV9pbmRlbnRhdGlvbj0iJGdydWJfdGFiIgogICAgIApAQCAtMjkzLDE1
ICszMDIsMTcgQEAgZm9yIGxpbnV4IGluICR7cmV2ZXJzZV9zb3J0ZWRfbGlzdH07IGRvCiAJ
Ym9vdF9kZXZpY2VfaWQ9IiQoZ3J1Yl9nZXRfZGV2aWNlX2lkICIke0dSVUJfREVWSUNFfSIp
IgogICAgIGZpCiAgICAgIyBUUkFOU0xBVE9SUzogJXMgaXMgcmVwbGFjZWQgd2l0aCBhbiBP
UyBuYW1lCi0gICAgZWNobyAic3VibWVudSAnJChnZXR0ZXh0X3ByaW50ZiAiQWR2YW5jZWQg
b3B0aW9ucyBmb3IgJXMiICIke09TfSIgfCBncnViX3F1b3RlKScgXCRtZW51ZW50cnlfaWRf
b3B0aW9uICdnbnVsaW51eC1hZHZhbmNlZC0kYm9vdF9kZXZpY2VfaWQnIHsiCisgICAgZWNo
byAic3VibWVudSAnJChnZXR0ZXh0X3ByaW50ZiAiQWR2YW5jZWQgb3B0aW9ucyBmb3IgJXMi
ICIke09TfSIgfCBncnViX3F1b3RlKScgLS11bnJlc3RyaWN0ZWQgXCRtZW51ZW50cnlfaWRf
b3B0aW9uICdnbnVsaW51eC1hZHZhbmNlZC0kYm9vdF9kZXZpY2VfaWQnIHsiCiAgICAgaXNf
dG9wX2xldmVsPWZhbHNlCiAgIGZpCiAKICAgbGludXhfZW50cnkgIiR7T1N9IiAiJHt2ZXJz
aW9ufSIgYWR2YW5jZWQgXAotICAgICAgICAgICAgICAiJHtHUlVCX0NNRExJTkVfTElOVVh9
ICR7R1JVQl9DTURMSU5FX0xJTlVYX0RFRkFVTFR9IgorICAgICAgICAgICAgICAiJHtHUlVC
X0NNRExJTkVfTElOVVh9ICR7R1JVQl9DTURMSU5FX0xJTlVYX0RFRkFVTFR9IiBcCisgICAg
ICAgICAgICAgICIke0dSVUJfU0VDVVJJVFlfTElOVVhfREVGQVVMVH0iCiAgIGlmIFsgIngk
e0dSVUJfRElTQUJMRV9SRUNPVkVSWX0iICE9ICJ4dHJ1ZSIgXTsgdGhlbgogICAgIGxpbnV4
X2VudHJ5ICIke09TfSIgIiR7dmVyc2lvbn0iIHJlY292ZXJ5IFwKLSAgICAgICAgICAgICAg
ICAiJHtHUlVCX0NNRExJTkVfTElOVVhfUkVDT1ZFUll9ICR7R1JVQl9DTURMSU5FX0xJTlVY
fSIKKyAgICAgICAgICAgICAgICAiJHtHUlVCX0NNRExJTkVfTElOVVhfUkVDT1ZFUll9ICR7
R1JVQl9DTURMSU5FX0xJTlVYfSIgXAorICAgICAgICAgICAgICAgICIke0dSVUJfU0VDVVJJ
VFlfTElOVVhfUkVDT1ZFUll9IgogICBmaQogZG9uZQogCi0tIAoyLjQzLjAKCg==

--------------g0gcyuMvpPbSHxxG5Vsp7nTG
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--------------g0gcyuMvpPbSHxxG5Vsp7nTG--

