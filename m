Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id B34C2E668B4
	for <grub-devel@archiver.kernel.org>; Sat, 20 Dec 2025 14:24:33 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vWxsM-0007si-Cu; Sat, 20 Dec 2025 09:24:06 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1vWxsI-0007sN-Ep
 for grub-devel@gnu.org; Sat, 20 Dec 2025 09:24:02 -0500
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1vWxsH-0001F2-5h
 for grub-devel@gnu.org; Sat, 20 Dec 2025 09:24:02 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:47922 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S998669AblLTOX7 (ORCPT <rfc822;grub-devel@gnu.org>);
 Sat, 20 Dec 2025 15:23:59 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Sat, 20 Dec 2025 15:23:58 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Radoslav Kolev <radoslav.kolev@suse.com>
Cc: grub-devel@gnu.org, alec.r.brown@oracle.com, pjones@redhat.com,
 93sam@debian.org, mlewando@redhat.com, lsandova@redhat.com,
 bluca@debian.org, mate.kukri@canonical.com, julian.klode@canonical.com
Subject: Re: [PATCH v3 0/5] blsuki: fix misc comments/issues
Message-ID: <20251220142358.rzchdlbkazdgamcx@tomti.i.net-space.pl>
References: <20251219142503.417995-1-radoslav.kolev@suse.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20251219142503.417995-1-radoslav.kolev@suse.com>
User-Agent: NeoMutt/20170113 (1.7.2)
Received-SPF: pass client-ip=84.10.22.86; envelope-from=dkiper@net-space.pl;
 helo=dibed.net-space.pl
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9,
 RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001, RCVD_IN_VALIDITY_SAFE_BLOCKED=0.001,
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

T24gRnJpLCBEZWMgMTksIDIwMjUgYXQgMDQ6MjQ6NThQTSArMDIwMCwgUmFkb3NsYXYgS29sZXYg
dmlhIEdydWItZGV2ZWwgd3JvdGU6Cj4gQSBudW1iZXIgb2Ygc21hbGwgZml4ZXMgdG8gY29tbWVu
dHMvZGVzY3JpcHRpb24gaW4gdGhlIGJsc3VraSBjb21tYW5kLgo+IEFsc28gYWRkIGEgY2hlY2sg
dGhhdCBubyBhcmd1bWVudHMgYXJlIHN1cHBsaWVkIChub25lIGFyZSBleHBlY3RlZCkgYW5kCj4g
aWYgYW55IGFyZSBmb3VuZCBkaXNwbGF5IGFuIGVycm9yIGluc3RlYWQgb2YgaWdub3JpbmcgdGhl
bSBzaWxlbnRseS4KPgo+IFRoZSBvbmx5IGNoYW5nZSBpbiBiZWhhdmlvdXIgaXMgaW4gdGhlIGZh
bGxiYWNrIGNhc2UgZm9yIGJsc2NmZywgd2hlcmUKPiBjdXJyZW50bHkgaXQgYWx3YXlzIGZhbGxz
IGJhY2sgdG8gdGhlIGRldmljZSBwb2ludGVkIGJ5ICRyb290LCBldmVuIGlmCj4gYW5vdGhlciBv
bmUgd2FzIHNwZWNpZmllZCB2aWEgdGhlIC1wIG9wdGlvbi4KPgo+IHYyOgo+ICAqIE1vdmVkIHRo
ZSBubyBhcmd1bWVudHMgY2hlY2sgdG8gY2FsbGVyIGZ1bmN0aW9ucwo+ICAqIEFkZGVkIGRlc2Ny
aXB0aW9uIG9mIHR5cG8gZml4IGluIHBhdGNoICMxCj4KPiB2MzoKPiAgKiBBZGRlZCBtb3JlIGRl
dGFpbHMgaW4gY29tbWl0IG1lc3NhZ2Ugb2YgcGF0Y2gjMgo+ICAqIFJlcGhyYXNlZCBlcnJvciBp
biBwYXRjaCM1IGZyb20gIm5vIGFyZ3VtZW50cyBleHBlY3RlZCwgc2VlIC0taGVscCIKPiAgICB0
byAidW5leHBlY3RlZCBhcmd1bWVudChzKSBmb3VuZCwgc2VlIC0taGVscCIgYW5kIGFkZGVkIG1v
cmUgZGV0YWlscwo+ICAgIGluIGNvbW1pdCBtZXNzYWdlCj4KPiBSYWRvc2xhdiBLb2xldiAoNSk6
Cj4gICBibHN1a2k6IGZpeCB0eXBvIGluIGVudHJ5IHBhcmFtZXRlciBkZXNjcmlwdGlvbgo+ICAg
YmxzdWtpOiBmaXggcG9zaXRpb24gb2YgRElSIHBhcmFtZXRlciBpbiBibHNjZmcgY29tbWFuZCBz
dW1tYXJ5Cj4gICBibHN1a2k6IHVzZSBzcGVjaWZpZWQgZGV2aWNlIGluIGNhc2Ugb2YgZmFsbGJh
Y2sKPiAgIGJsc3VraTogZml4IGRlZmF1bHQgbG9jYXRpb24gaW4gY29tbW1lbnQgdG8gL2xvYWRl
ci9lbnRyaWVzCj4gICBibHN1a2k6IGVycm9yIG91dCBpZiB1bmV4cGVjdGVkIGFyZ3VtZW50cyBh
cmUgc3VwcGxpZWQKCkZvciBhbGwgcGF0Y2hlcyBSZXZpZXdlZC1ieTogRGFuaWVsIEtpcGVyIDxk
YW5pZWwua2lwZXJAb3JhY2xlLmNvbT4uLi4KCkRhbmllbAoKX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1k
ZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWIt
ZGV2ZWwK
