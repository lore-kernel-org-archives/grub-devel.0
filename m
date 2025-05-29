Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 72F02C54FB3
	for <grub-devel@archiver.kernel.org>; Thu, 29 May 2025 16:23:13 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uKg1s-00085F-LC; Thu, 29 May 2025 12:22:52 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1uKg1n-00084u-EW
 for grub-devel@gnu.org; Thu, 29 May 2025 12:22:47 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1uKg1l-0004dE-PD
 for grub-devel@gnu.org; Thu, 29 May 2025 12:22:47 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:58574 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S1090441AblE2QWl (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 29 May 2025 18:22:41 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 29 May 2025 18:22:40 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Avnish Chouhan <avnish@linux.ibm.com>
Cc: grub-devel@gnu.org, brking@linux.ibm.com, meghanaprakash@in.ibm.com
Subject: Re: [PATCH v2] ieee1275: support added for multiple nvme bootpaths
Message-ID: <20250529162240.i66eevvrvtyv2qd7@tomti.i.net-space.pl>
References: <20250519110434.28686-1-avnish@linux.ibm.com>
 <20250526193053.7vk2abhrzvwhd5bv@tomti.i.net-space.pl>
 <edf8e532f0fde0b07e915f3b1cdc04cd@linux.ibm.com>
 <20250528175620.mqiom7twky6gha2f@tomti.i.net-space.pl>
 <d406cf0e8c37e91e367882659722df22@linux.ibm.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <d406cf0e8c37e91e367882659722df22@linux.ibm.com>
User-Agent: NeoMutt/20170113 (1.7.2)
Received-SPF: pass client-ip=84.10.22.86; envelope-from=dkiper@net-space.pl;
 helo=dibed.net-space.pl
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9,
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

SGkgQXZuaXNoLAoKT24gVGh1LCBNYXkgMjksIDIwMjUgYXQgMTE6NTk6MjdBTSArMDUzMCwgQXZu
aXNoIENob3VoYW4gd3JvdGU6Cj4gSGkgRGFuaWVsLAo+Cj4gSSBiZWxpZXZlIHdlIG5lZWQgdGhp
cyBjaGFuZ2UuIFdlIGFyZSB1c2luZyB0aGlzIGZ1bmN0aW9uCj4gIm9mX3BhdGhfZ2V0X252bWVf
bnNpZCIgaW4gdGhlIHBhdGNoIHdoaWNoIGlzIGRlZmluZWQgaW4gb3RoZXIgZmlsZSwgYW5kCj4g
dGhpcyAib2ZfcGF0aF9nZXRfbnZtZV9uc2lkIiBjYWxscyB0aGUgZnVuY3Rpb24KPiAiYmxvY2tf
ZGV2aWNlX2dldF9zeXNmc19wYXRoX2FuZF9saW5rIi4gSWYgd2UgZG9uJ3QgZGVmaW5lIHRoaXMg
aW4gdGhlCj4gaGVhZGVyIGZpbGUsIHdlIGdldCB0aGlzIGVycm9yIGJlbG93Lgo+IFRoYW5rIHlv
dSEKPgo+ICoqKioqCj4KPiBJbiBmaWxlIGluY2x1ZGVkIGZyb20gZ3J1Yi1jb3JlL29zZGVwL29m
cGF0aC5jOjI6Cj4gZ3J1Yi1jb3JlL29zZGVwL2xpbnV4L29mcGF0aC5jOjIyODoxOiBlcnJvcjog
bm8gcHJldmlvdXMgcHJvdG90eXBlIGZvcgo+IOKAmGJsb2NrX2RldmljZV9nZXRfc3lzZnNfcGF0
aF9hbmRfbGlua+KAmSBbLVdlcnJvcj1taXNzaW5nLXByb3RvdHlwZXNdCj4gICAyMjggfCBibG9j
a19kZXZpY2VfZ2V0X3N5c2ZzX3BhdGhfYW5kX2xpbmsoY29uc3QgY2hhciAqZGV2aWNlbm9kZSkK
PiAgICAgICB8IF5+fn5+fn5+fn5+fn5+fn5+fn5+fn5+fn5+fn5+fn5+fn5+fgoKSWYgeW91IGRy
b3AgYm90aCBjaGFuZ2VzIHRoZW4gZXZlcnl0aGluZyBzaG91bGQgYmUgT0suCgpEYW5pZWwKCl9f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwg
bWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFp
bG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
