Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 924CBC3601A
	for <grub-devel@archiver.kernel.org>; Thu,  3 Apr 2025 15:19:55 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1u0MLv-0007ld-8n; Thu, 03 Apr 2025 11:19:38 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1u0MLY-0007iy-RR
 for grub-devel@gnu.org; Thu, 03 Apr 2025 11:19:13 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1u0MLW-0000UO-PE
 for grub-devel@gnu.org; Thu, 03 Apr 2025 11:19:12 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:33274 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S1844118AblDCPTH (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 3 Apr 2025 17:19:07 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 3 Apr 2025 17:19:06 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Vladimir Serbinenko <phcoder@gmail.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH 6/7] libgcrypt: Fix coverity warnings
Message-ID: <20250403151906.ki66arncpv2chtgq@tomti.i.net-space.pl>
References: <20250401125921.2794962-1-phcoder@gmail.com>
 <20250401125921.2794962-6-phcoder@gmail.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20250401125921.2794962-6-phcoder@gmail.com>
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

T24gVHVlLCBBcHIgMDEsIDIwMjUgYXQgMDM6NTg6NTdQTSArMDMwMCwgVmxhZGltaXIgU2VyYmlu
ZW5rbyB3cm90ZToKClBsZWFzZSBzcGxpdCB0aGlzIHBhdGNoIGludG8gKHByb2JhYmx5KSB0aHJl
ZSBhbmQgYWRkIENJRCB0byBlYWNoIG9uZS4KR29vZCBleGFtcGxlIGlzIGluIGNvbW1pdCA0ZGM2
MTY2NTcgKGxvYWRlci9pMzg2L2JzZDogVXNlIHNhZmUgbWF0aCB0bwphdm9pZCB1bmRlcmZsb3cp
LiBPZiBjb3Vyc2UgcGF0Y2hlcyBzaG91bGQgbGFuZCBpbgpncnViLWNvcmUvbGliL2xpYmdjcnlw
dC1wYXRjaGVzLgoKRGlkIHlvdSByZXBvcnQgdGhlc2UgaXNzdWVzIHRvIGxpYmdjcnlwdCBtYWlu
dGFpbmVycz8KCkFuZC4uLgoKICBBcHBseWluZzogbGliZ2NyeXB0OiBGaXggY292ZXJpdHkgd2Fy
bmluZ3MKICAuZ2l0L3JlYmFzZS1hcHBseS9wYXRjaDoxNzogc3BhY2UgYmVmb3JlIHRhYiBpbiBp
bmRlbnQuCiAgICAgICAgICBpbnQgbiA9IChhLT5zaWduKzcpLzg7CiAgLmdpdC9yZWJhc2UtYXBw
bHkvcGF0Y2g6MTg6IHNwYWNlIGJlZm9yZSB0YWIgaW4gaW5kZW50LgogICAgICAgICAgdm9pZCAq
cCA9IF9nY3J5X2lzX3NlY3VyZShhLT5kKT8geHRyeW1hbGxvY19zZWN1cmUgKG4pCiAgLmdpdC9y
ZWJhc2UtYXBwbHkvcGF0Y2g6MjM6IHNwYWNlIGJlZm9yZSB0YWIgaW4gaW5kZW50LgogICAgICAg
ICAgbWVtY3B5KCBwLCBhLT5kLCBuICk7CiAgLmdpdC9yZWJhc2UtYXBwbHkvcGF0Y2g6MjQ6IHNw
YWNlIGJlZm9yZSB0YWIgaW4gaW5kZW50LgogICAgICAgICAgYiA9IG1waV9zZXRfb3BhcXVlKCBO
VUxMLCBwLCBhLT5zaWduICk7CiAgLmdpdC9yZWJhc2UtYXBwbHkvcGF0Y2g6MzM6IHRyYWlsaW5n
IHdoaXRlc3BhY2UuCgogIHdhcm5pbmc6IHNxdWVsY2hlZCAyIHdoaXRlc3BhY2UgZXJyb3JzCiAg
d2FybmluZzogNyBsaW5lcyBhZGQgd2hpdGVzcGFjZSBlcnJvcnMuCgpCeSB0aGUgd2F5LCB3aGVu
IEkgcnVuIGJvb3RzdHJhcCBJIGNhbiB0aGVzZSB3YXJuaW5nczoKCiAgSW1wb3J0aW5nIGxpYmdj
cnlwdC4uLgogIFdBUk5JTkc6IEMgZmlsZSBpc24ndCBhIG1vZHVsZTogYmxha2UyLmMKICBXQVJO
SU5HOiBDIGZpbGUgaXNuJ3QgYSBtb2R1bGU6IGVjYy1jdXJ2ZXMuYwogIFdBUk5JTkc6IEMgZmls
ZSBpc24ndCBhIG1vZHVsZTogZWNjLWVjZGguYwogIFdBUk5JTkc6IEMgZmlsZSBpc24ndCBhIG1v
ZHVsZTogZWNjLWVjZHNhLmMKICBXQVJOSU5HOiBDIGZpbGUgaXNuJ3QgYSBtb2R1bGU6IGVjYy1l
ZGRzYS5jCiAgV0FSTklORzogQyBmaWxlIGlzbid0IGEgbW9kdWxlOiBlY2MtZ29zdC5jCiAgV0FS
TklORzogQyBmaWxlIGlzbid0IGEgbW9kdWxlOiBlY2MtbWlzYy5jCiAgV0FSTklORzogQyBmaWxl
IGlzbid0IGEgbW9kdWxlOiBlY2Mtc20yLmMKICBXQVJOSU5HOiBDIGZpbGUgaXNuJ3QgYSBtb2R1
bGU6IGdvc3Qtcy1ib3guYwogIFdBUk5JTkc6IEMgZmlsZSBpc24ndCBhIG1vZHVsZTogcG9seTEz
MDUuYwogIFdBUk5JTkc6IEMgZmlsZSBpc24ndCBhIG1vZHVsZTogcHJpbWVnZW4uYwoKRGFuaWVs
CgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRl
dmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3Jn
L21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
