Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 41A49C83F32
	for <grub-devel@archiver.kernel.org>; Thu, 31 Aug 2023 17:11:24 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qblC3-0008FZ-WF; Thu, 31 Aug 2023 13:10:56 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1qblBz-0008Ep-J0
 for grub-devel@gnu.org; Thu, 31 Aug 2023 13:10:52 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1qblBx-0001oc-Cw
 for grub-devel@gnu.org; Thu, 31 Aug 2023 13:10:51 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:46674 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2200286AbjHaRJa (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 31 Aug 2023 19:09:30 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 31 Aug 2023 19:09:27 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Vitaly Kuzmichev <vitaly.kuzmichev@rtsoft.de>
Cc: grub-devel@gnu.org, development@efficientek.com
Subject: Re: [PATCH v5 04/16] include/grub/misc.h: Fix edge case in
 grub_uuidcasecmp()
Message-ID: <20230831170927.y4ov5v472kpjpo2q@tomti.i.net-space.pl>
References: <20230822213924.183321-1-vitaly.kuzmichev@rtsoft.de>
 <20230822213924.183321-5-vitaly.kuzmichev@rtsoft.de>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20230822213924.183321-5-vitaly.kuzmichev@rtsoft.de>
User-Agent: NeoMutt/20170113 (1.7.2)
Received-SPF: pass client-ip=84.10.22.86; envelope-from=dkiper@net-space.pl;
 helo=dibed.net-space.pl
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, SPF_HELO_NONE=0.001,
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
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gVHVlLCBBdWcgMjIsIDIwMjMgYXQgMTE6Mzk6MTJQTSArMDIwMCwgVml0YWx5IEt1em1pY2hl
diB3cm90ZToKPiBGaXggY29tcGFyaXNvbiBvZiB0d28gaWRlbnRpY2FsIFVVSUQgc3RyaW5ncyBl
bmRpbmcgd2l0aCBkYXNoICctJy4KPgo+IEluIHRoaXMgY2FzZSBncnViX3V1aWRjYXNlY21wKCkg
cGFzc2VzIHRocm91Z2ggdGhlIG51bGwgdGVybWluYXRvcnMKPiBhbmQgYWN0dWFsIHJlc3VsdCBk
ZXBlbmRzIG9uIHdoYXRldmVyIGdhcmJhZ2UgZm9sbG93cyB0aGVtLgo+Cj4gU28gYnJlYWsgaW1t
ZWRpYXRlbHkgd2hlbiBpdCByZWFjaGVzIHRoZSBlbmQgaW4gYW55IG9mIHRoZSBzdHJpbmdzCj4g
YWZ0ZXIgYSBkYXNoIGNoYXJhY3RlciAnLScuCj4KPiBTaWduZWQtb2ZmLWJ5OiBWaXRhbHkgS3V6
bWljaGV2IDx2aXRhbHkua3V6bWljaGV2QHJ0c29mdC5kZT4KPiAtLS0KPiAgaW5jbHVkZS9ncnVi
L21pc2MuaCB8IDMgKystCj4gIDEgZmlsZSBjaGFuZ2VkLCAyIGluc2VydGlvbnMoKyksIDEgZGVs
ZXRpb24oLSkKPgo+IGRpZmYgLS1naXQgYS9pbmNsdWRlL2dydWIvbWlzYy5oIGIvaW5jbHVkZS9n
cnViL21pc2MuaAo+IGluZGV4IDFiMzVhMTY3Zi4uMTJmYWRlNWRlIDEwMDY0NAo+IC0tLSBhL2lu
Y2x1ZGUvZ3J1Yi9taXNjLmgKPiArKysgYi9pbmNsdWRlL2dydWIvbWlzYy5oCj4gQEAgLTI2NCw3
ICsyNjQsOCBAQCBncnViX3V1aWRjYXNlY21wIChjb25zdCBjaGFyICp1dWlkMSwgY29uc3QgY2hh
ciAqdXVpZDIsIGdydWJfc2l6ZV90IG4pCj4gICAgICAgIHdoaWxlICgnLScgPT0gKnV1aWQyKQo+
ICAgICAgICAgICsrdXVpZDI7Cj4KPiAtICAgICAgaWYgKGdydWJfdG9sb3dlciAoKGdydWJfdWlu
dDhfdCkgKnV1aWQxKSAhPSBncnViX3RvbG93ZXIgKChncnViX3VpbnQ4X3QpICp1dWlkMikpCj4g
KyAgICAgIGlmICghKnV1aWQxIHx8ICEqdXVpZDIgfHwKCkkgcHJlZmVyCgogIGlmICgqdXVpZDEg
IT0gJ1wwJyB8fCAqdXVpZDIgIT0gJ1wwJyB8fCAuLi4KCi4uLiBpZiBpdCBpcyB3aGF0IHlvdSBt
ZWFudC4uLgoKSWYgeW91IGFyZSBPSyB3aXRoIHRoYXQgY2hhbmdlIHlvdSBnZXQgUmV2aWV3ZWQt
Ynk6IERhbmllbCBLaXBlciA8ZGFuaWVsLmtpcGVyQG9yYWNsZS5jb20+Li4uCgo+ICsJICBncnVi
X3RvbG93ZXIgKChncnViX3VpbnQ4X3QpICp1dWlkMSkgIT0gZ3J1Yl90b2xvd2VyICgoZ3J1Yl91
aW50OF90KSAqdXVpZDIpKQo+ICAJYnJlYWs7CgpEYW5pZWwKCl9fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWIt
ZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnVi
LWRldmVsCg==
