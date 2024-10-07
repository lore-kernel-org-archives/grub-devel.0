Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id BAFA0CFB451
	for <grub-devel@archiver.kernel.org>; Mon,  7 Oct 2024 18:18:53 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sxsJY-0005WI-Br; Mon, 07 Oct 2024 14:18:40 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lsandova@redhat.com>)
 id 1sxsJR-0005Ud-0N
 for grub-devel@gnu.org; Mon, 07 Oct 2024 14:18:29 -0400
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lsandova@redhat.com>)
 id 1sxsJP-0003bE-94
 for grub-devel@gnu.org; Mon, 07 Oct 2024 14:18:28 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1728325105;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=8pWdZT4TV6BvelXd+zkl5/ZYSVcxcbdoUFZsho1qieo=;
 b=TOcNG0eA3Lv2rEBVOgMnaNedgO1iMYGVJIbio3EmMRsBxcb502ao2zqkGwhFxvPaOG8A/l
 SumX3VKogbhOscImUUYaJO4zT55YNserVHzc50ffEUA+IYaiieVYt1mFtzrY2YC2oRhXg6
 GHeYkUOpQ+Nc60c36PQ7W+243EBIL+E=
Received: from mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-82-2YYaRWFuM1SNFeKWoXNTzg-1; Mon,
 07 Oct 2024 14:18:23 -0400
X-MC-Unique: 2YYaRWFuM1SNFeKWoXNTzg-1
Received: from mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.4])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 133BF1943CD4
 for <grub-devel@gnu.org>; Mon,  7 Oct 2024 18:18:23 +0000 (UTC)
Received: from localhost.localdomain (unknown [10.2.16.252])
 by mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 754E0300018D
 for <grub-devel@gnu.org>; Mon,  7 Oct 2024 18:18:22 +0000 (UTC)
From: Leo Sandoval <lsandova@redhat.com>
To: grub-devel@gnu.org
Subject: [PATCH v2 07/17] 20_ppc_terminfo.in: Migrate ieee1275/PPC from Yaboot
 to Grub2
Date: Mon,  7 Oct 2024 12:17:58 -0600
Message-ID: <20241007181808.1407978-8-lsandova@redhat.com>
In-Reply-To: <20241007181808.1407978-1-lsandova@redhat.com>
References: <20241007181808.1407978-1-lsandova@redhat.com>
MIME-Version: 1.0
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.4
X-Mimecast-Spam-Score: 0
X-Mimecast-Originator: redhat.com
Received-SPF: pass client-ip=170.10.133.124; envelope-from=lsandova@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -21
X-Spam_score: -2.2
X-Spam_bar: --
X-Spam_report: (-2.2 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.153,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
 RCVD_IN_VALIDITY_CERTIFIED_BLOCKED=0.001, RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

RnJvbTogTWFyayBIYW16eSA8aGFtenlAdXMuaWJtLmNvbT4KCkFkZCBjb25maWd1cmF0aW9uIHN1
cHBvcnQgZm9yIGllZWUxMjc1L1BQQyBvZmNvbnNvbGUgc2VyaWFsIHRlcm1pbmFsLgoKU2lnbmVk
LW9mZi1ieTogTWFyayBIYW16eSA8aGFtenlAdXMuaWJtLmNvbT4KU2lnbmVkLW9mZi1ieTogUm9i
YmllIEhhcndvb2QgPHJoYXJ3b29kQHJlZGhhdC5jb20+Ci0tLQogTWFrZWZpbGUudXRpbC5kZWYg
ICAgICAgICAgICAgIHwgICA3ICsrCiB1dGlsL2dydWIuZC8yMF9wcGNfdGVybWluZm8uaW4gfCAx
MTQgKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrCiAyIGZpbGVzIGNoYW5nZWQsIDEy
MSBpbnNlcnRpb25zKCspCiBjcmVhdGUgbW9kZSAxMDA2NDQgdXRpbC9ncnViLmQvMjBfcHBjX3Rl
cm1pbmZvLmluCgpkaWZmIC0tZ2l0IGEvTWFrZWZpbGUudXRpbC5kZWYgYi9NYWtlZmlsZS51dGls
LmRlZgppbmRleCA5NDMyMzY1YTkuLjA5YmZjYWRkOSAxMDA2NDQKLS0tIGEvTWFrZWZpbGUudXRp
bC5kZWYKKysrIGIvTWFrZWZpbGUudXRpbC5kZWYKQEAgLTUxNyw2ICs1MTcsMTMgQEAgc2NyaXB0
ID0gewogICBpbnN0YWxsZGlyID0gZ3J1YmNvbmY7CiB9OwogCitzY3JpcHQgPSB7CisgIG5hbWUg
PSAnMjBfcHBjX3Rlcm1pbmZvJzsKKyAgY29tbW9uID0gdXRpbC9ncnViLmQvMjBfcHBjX3Rlcm1p
bmZvLmluOworICBpbnN0YWxsZGlyID0gZ3J1YmNvbmY7CisgIGNvbmRpdGlvbiA9IENPTkRfSE9T
VF9MSU5VWDsKK307CisKIHNjcmlwdCA9IHsKICAgbmFtZSA9ICczMF9vcy1wcm9iZXInOwogICBj
b21tb24gPSB1dGlsL2dydWIuZC8zMF9vcy1wcm9iZXIuaW47CmRpZmYgLS1naXQgYS91dGlsL2dy
dWIuZC8yMF9wcGNfdGVybWluZm8uaW4gYi91dGlsL2dydWIuZC8yMF9wcGNfdGVybWluZm8uaW4K
bmV3IGZpbGUgbW9kZSAxMDA2NDQKaW5kZXggMDAwMDAwMDAwLi4xMGQ2NjU4NjgKLS0tIC9kZXYv
bnVsbAorKysgYi91dGlsL2dydWIuZC8yMF9wcGNfdGVybWluZm8uaW4KQEAgLTAsMCArMSwxMTQg
QEAKKyMhIC9iaW4vc2gKK3NldCAtZQorCisjIGdydWItbWtjb25maWcgaGVscGVyIHNjcmlwdC4K
KyMgQ29weXJpZ2h0IChDKSAyMDA2LDIwMDcsMjAwOCwyMDA5LDIwMTAgIEZyZWUgU29mdHdhcmUg
Rm91bmRhdGlvbiwgSW5jLgorIworIyBHUlVCIGlzIGZyZWUgc29mdHdhcmU6IHlvdSBjYW4gcmVk
aXN0cmlidXRlIGl0IGFuZC9vciBtb2RpZnkKKyMgaXQgdW5kZXIgdGhlIHRlcm1zIG9mIHRoZSBH
TlUgR2VuZXJhbCBQdWJsaWMgTGljZW5zZSBhcyBwdWJsaXNoZWQgYnkKKyMgdGhlIEZyZWUgU29m
dHdhcmUgRm91bmRhdGlvbiwgZWl0aGVyIHZlcnNpb24gMyBvZiB0aGUgTGljZW5zZSwgb3IKKyMg
KGF0IHlvdXIgb3B0aW9uKSBhbnkgbGF0ZXIgdmVyc2lvbi4KKyMKKyMgR1JVQiBpcyBkaXN0cmli
dXRlZCBpbiB0aGUgaG9wZSB0aGF0IGl0IHdpbGwgYmUgdXNlZnVsLAorIyBidXQgV0lUSE9VVCBB
TlkgV0FSUkFOVFk7IHdpdGhvdXQgZXZlbiB0aGUgaW1wbGllZCB3YXJyYW50eSBvZgorIyBNRVJD
SEFOVEFCSUxJVFkgb3IgRklUTkVTUyBGT1IgQSBQQVJUSUNVTEFSIFBVUlBPU0UuICBTZWUgdGhl
CisjIEdOVSBHZW5lcmFsIFB1YmxpYyBMaWNlbnNlIGZvciBtb3JlIGRldGFpbHMuCisjCisjIFlv
dSBzaG91bGQgaGF2ZSByZWNlaXZlZCBhIGNvcHkgb2YgdGhlIEdOVSBHZW5lcmFsIFB1YmxpYyBM
aWNlbnNlCisjIGFsb25nIHdpdGggR1JVQi4gIElmIG5vdCwgc2VlIDxodHRwOi8vd3d3LmdudS5v
cmcvbGljZW5zZXMvPi4KKworcHJlZml4PUBwcmVmaXhACitleGVjX3ByZWZpeD1AZXhlY19wcmVm
aXhACitiaW5kaXI9QGJpbmRpckAKK2xpYmRpcj1AbGliZGlyQAorLiAiQGRhdGFkaXJAL0BQQUNL
QUdFQC9ncnViLW1rY29uZmlnX2xpYiIKKworZXhwb3J0IFRFWFRET01BSU49QFBBQ0tBR0VACitl
eHBvcnQgVEVYVERPTUFJTkRJUj1AbG9jYWxlZGlyQAorCitYPTgwCitZPTI0CitURVJNSU5BTD1v
ZmNvbnNvbGUKKworYXJndW1lbnQgKCkgeworICBvcHQ9JDEKKyAgc2hpZnQKKworICBpZiB0ZXN0
ICQjIC1lcSAwOyB0aGVuCisgICAgICBlY2hvICIkMDogb3B0aW9uIHJlcXVpcmVzIGFuIGFyZ3Vt
ZW50IC0tICckb3B0JyIgMT4mMgorICAgICAgZXhpdCAxCisgIGZpCisgIGVjaG8gJDEKK30KKwor
Y2hlY2tfdGVybWluZm8gKCkgeworCisgIHdoaWxlIHRlc3QgJCMgLWd0IDAKKyAgZG8KKyAgICBv
cHRpb249JDEKKyAgICBzaGlmdAorCisgICAgY2FzZSAiJG9wdGlvbiIgaW4KKyAgICB0ZXJtaW5m
byB8IFRFUk1JTkZPKQorICAgICAgICA7OworCisgICAgLWcpCisgICAgICAgIE5FV1hZPWBhcmd1
bWVudCAkb3B0aW9uICIkQCJgCisgICAgICAgIE5FV1g9YGVjaG8gJE5FV1hZIHwgY3V0IC1kIHgg
LWYgMWAKKyAgICAgICAgTkVXWT1gZWNobyAkTkVXWFkgfCBjdXQgLWQgeCAtZiAyYAorCisgICAg
ICAgIGlmIFsgJHtORVdYfSAtZ2UgODAgXSA7IHRoZW4KKyAgICAgICAgICBYPSR7TkVXWH0KKyAg
ICAgICAgZWxzZQorICAgICAgICAgIGVjaG8gIldhcm5pbmc6ICR7TkVXWH0gaXMgbGVzcyB0aGFu
IHRoZSBtaW5pbXVtIHNpemUgb2YgODAiCisgICAgICAgIGZpCisKKyAgICAgICAgaWYgWyAke05F
V1l9IC1nZSAyNCBdIDsgdGhlbgorICAgICAgICAgIFk9JHtORVdZfQorICAgICAgICBlbHNlCisg
ICAgICAgICAgZWNobyAiV2FybmluZzogJHtORVdZfSBpcyBsZXNzIHRoYW4gdGhlIG1pbmltdW0g
c2l6ZSBvZiAyNCIKKyAgICAgICAgZmkKKworICAgICAgICBzaGlmdAorICAgICAgICA7OworCisg
ICAgKikKKyMgICAgICAgIyBhY2NlcHQgY29uc29sZSBvciBvZmNvbnNvbGUKKyMgICAgICAgaWYg
WyAiJG9wdGlvbiIgIT0gImNvbnNvbGUiIC1hICIkb3B0aW9uIiAhPSAib2Zjb25zb2xlIiBdIDsg
dGhlbgorIyAgICAgICAgIGVjaG8gIkVycm9yOiBHUlVCX1RFUk1JTkZPIHVua25vd24gY29uc29s
ZTogJG9wdGlvbiIKKyMgICAgICAgICBleGl0IDEKKyMgICAgICAgZmkKKyMgICAgICAgIyBwZXJm
ZXIgY29uc29sZQorIyAgICAgICBURVJNSU5BTD1jb25zb2xlCisgICAgICAgICMgYWNjZXB0IG9m
Y29uc29sZQorICAgICAgICBpZiBbICIkb3B0aW9uIiAhPSAib2Zjb25zb2xlIiBdIDsgdGhlbgor
ICAgICAgICAgIGVjaG8gIkVycm9yOiBHUlVCX1RFUk1JTkZPIHVua25vd24gY29uc29sZTogJG9w
dGlvbiIKKyAgICAgICAgICBleGl0IDEKKyAgICAgICAgZmkKKyAgICAgICAgIyBwZXJmZXIgY29u
c29sZQorICAgICAgICBURVJNSU5BTD1vZmNvbnNvbGUKKyAgICAgICAgOzsKKyAgICBlc2FjCisK
KyAgZG9uZQorCit9CisKK2lmICEgdW5hbWUgLW0gfCBncmVwIC1xIHBwYyA7IHRoZW4KKyAgZXhp
dCAwCitmaQorCitpZiBbICJ4JHtHUlVCX1RFUk1JTkZPfSIgIT0gIngiIF0gOyB0aGVuCisgIEYx
PWBlY2hvICR7R1JVQl9URVJNSU5GT30gfCBjdXQgLWQgIiAiIC1mIDFgCisKKyAgaWYgWyAiJHtG
MX0iICE9ICJ0ZXJtaW5mbyIgXSA7IHRoZW4KKyAgICBlY2hvICJFcnJvcjogR1JVQl9URVJNSU5G
TyBpcyBzZXQgdG8gXCIke0dSVUJfVEVSTUlORk99XCIgVGhlIGZpcnN0IHdvcmQgc2hvdWxkIGJl
IHRlcm1pbmZvLiIKKyAgICBleGl0IDEKKyAgZmkKKworICBjaGVja190ZXJtaW5mbyAke0dSVUJf
VEVSTUlORk99CitmaQorCitjYXQgPDwgRU9GCisgIHRlcm1pbmZvIC1nICR7WH14JHtZfSAke1RF
Uk1JTkFMfQorRU9GCi0tIAoyLjQ2LjIKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5v
cmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
