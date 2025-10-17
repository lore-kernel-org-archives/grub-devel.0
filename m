Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 34B43CCD184
	for <grub-devel@archiver.kernel.org>; Fri, 17 Oct 2025 23:10:08 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1v9tZi-0002cR-CR; Fri, 17 Oct 2025 19:09:30 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <logang@deltatee.com>)
 id 1v9tZe-0002bs-AF
 for grub-devel@gnu.org; Fri, 17 Oct 2025 19:09:26 -0400
Received: from ale.deltatee.com ([204.191.154.188])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <logang@deltatee.com>)
 id 1v9tZb-0002sg-UM
 for grub-devel@gnu.org; Fri, 17 Oct 2025 19:09:26 -0400
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=deltatee.com; s=20200525; h=Subject:In-Reply-To:From:References:Cc:To:
 MIME-Version:Date:Message-ID:content-disposition;
 bh=x9OEMgcwqe5QuG9A36FF2WDCaH2vjiJchxWZHGaxsxo=; b=O80EY8bP0AtR5k6BpkYjHHBeXO
 bLeCwdEdF0KRpjIbMfPDO0sWscL3T6YVt9KHp+7wgMRvQR1kDFX98oY/WA0QLXBq52tkrdklwNevh
 h8tTX9UnHM79Y0K3UplRSl+z1vi/qbZaXNf1mJG6Qagq8KKzmiz5ZxB1CCq0JwzQm83/lkZXHCOyN
 +urrQQcQZQZDl0Ou5iEHOgtFXfDEdrmQbATDuCLgEMmvCIOUNJjvZfqczGxdz43qL+y6BT/NoStDm
 FpeMYzOeTqXWYcYI4OfV2Zi8T+q5G8U57gPiRqLPqRKDXmds3dJy4Db2dqbQYuFBw4N0i3WN8BZ6/
 Uvd5YACg==;
Received: from guinness.priv.deltatee.com ([172.16.1.162])
 by ale.deltatee.com with esmtpsa (TLS1.3) tls
 TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256 (Exim 4.98.2)
 (envelope-from <logang@deltatee.com>) id 1v9tZS-0000000EzDi-0iH1;
 Fri, 17 Oct 2025 17:09:14 -0600
Message-ID: <8a8e2ec4-7761-40d4-9395-05f2f37b45d4@deltatee.com>
Date: Fri, 17 Oct 2025 17:09:09 -0600
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Avnish Chouhan <avnish@linux.ibm.com>
References: <mailman.11310.1760472901.1111.grub-devel@gnu.org>
 <8df3efa89b797f94afb1d101e498f42b@linux.ibm.com>
Content-Language: en-CA
In-Reply-To: <8df3efa89b797f94afb1d101e498f42b@linux.ibm.com>
X-SA-Exim-Connect-IP: 172.16.1.162
X-SA-Exim-Rcpt-To: avnish@linux.ibm.com, grub-devel@gnu.org,
 daniel.kiper@oracle.com, alexander.burmashev@oracle.com, phcoder@gmail.com,
 nagy.elemer.karoly@gmail.com
X-SA-Exim-Mail-From: logang@deltatee.com
Subject: Re: [PATCH 1/4] io: Implement zstdio decompression
X-SA-Exim-Version: 4.2.1 (built Sun, 23 Feb 2025 07:57:16 +0000)
X-SA-Exim-Scanned: Yes (on ale.deltatee.com)
Received-SPF: pass client-ip=204.191.154.188; envelope-from=logang@deltatee.com;
 helo=ale.deltatee.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_VALIDITY_CERTIFIED_BLOCKED=0.001, RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
From: Logan Gunthorpe via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Logan Gunthorpe <logang@deltatee.com>, grub-devel@gnu.org,
 Daniel Kiper <daniel.kiper@oracle.com>, alexander.burmashev@oracle.com,
 phcoder@gmail.com, nagy.elemer.karoly@gmail.com
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

SGkgQXZuaXNoLAoKT24gMjAyNS0xMC0xNSAwNDo1MiwgQXZuaXNoIENob3VoYW4gd3JvdGU6Cj4g
T24gMjAyNS0xMC0xNSAwMTo0NSwgZ3J1Yi1kZXZlbC1yZXF1ZXN0QGdudS5vcmcgd3JvdGU6Cj4g
UGxlYXNlIHJlY2hlY2sgdGhlIGluZGVudGF0aW9uIGluICJ3aGlsZSIgbG9vcC4gRm9yIHNvbWUg
cmVhc29uLCBzb21lIAo+IHBsYWNlcyBpdHMgc3RpbGwgbG9va3Mgb2ZmIQo+IFRoYW5rIHlvdSEK
ClRoYW5rcywgZm9yIHRoZSByZXZpZXcuCgpJJ20gbm90IHN1cmUgZXhhY3RseSB0aGUgaXNzdWUs
IGJ1dCBJJ3ZlIGZpbHRlcmVkIHRoZSBmaWxlIGFuZCByZW1vdmVkCmFsbCB0YWIgY2hhcmFjdGVy
cy4gTXVjaCBvZiB0aGlzIGNvbWVzIGZyb20gdGhlIHh6aW8uYyBmaWxlIHRoYXQgSQpjb3BpZWQg
ZnJvbS4gQnV0IGlmIHRhYiBjaGFyYWN0ZXJzIGFyZSBub3Qgd2FudGVkIHRoZXkgYXJlIGVhc3kg
Zm9yIG1lCnRvIHJlbW92ZS4KCkknbGwgc2VuZCBhIG5ldyB2ZXJzaW9uIG5leHQgd2Vlay4KCkxv
Z2FuCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnVi
LWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUu
b3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
