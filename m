Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 09BEBCFB424
	for <grub-devel@archiver.kernel.org>; Sun,  6 Oct 2024 14:16:26 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sxS2d-0002RU-Gq; Sun, 06 Oct 2024 10:15:23 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sergii.dmytruk@3mdeb.com>)
 id 1sxS2b-0002Qz-2v
 for grub-devel@gnu.org; Sun, 06 Oct 2024 10:15:21 -0400
Received: from 12.mo583.mail-out.ovh.net ([46.105.39.65])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sergii.dmytruk@3mdeb.com>)
 id 1sxS2X-0000zY-UQ
 for grub-devel@gnu.org; Sun, 06 Oct 2024 10:15:20 -0400
Received: from director9.ghost.mail-out.ovh.net (unknown [10.108.2.235])
 by mo583.mail-out.ovh.net (Postfix) with ESMTP id 4XM46y4cx1z1T7M
 for <grub-devel@gnu.org>; Sun,  6 Oct 2024 14:15:06 +0000 (UTC)
Received: from ghost-submission-55b549bf7b-65525 (unknown [10.111.182.119])
 by director9.ghost.mail-out.ovh.net (Postfix) with ESMTPS id E0ABF1FDBB;
 Sun,  6 Oct 2024 14:15:05 +0000 (UTC)
Received: from 3mdeb.com ([37.59.142.98])
 by ghost-submission-55b549bf7b-65525 with ESMTPSA
 id giH9JWmbAmcorSoABU1lFA
 (envelope-from <sergii.dmytruk@3mdeb.com>); Sun, 06 Oct 2024 14:15:05 +0000
Authentication-Results: garm.ovh; auth=pass
 (GARM-98R002e2d7a656-c8de-423f-92b6-b31df1180c62,
 51AD38A300CCEBEC0E61DDD3261F05675D51764D) smtp.auth=sergii.dmytruk@3mdeb.com
X-OVh-ClientIp: 176.111.181.250
From: Sergii Dmytruk <sergii.dmytruk@3mdeb.com>
To: grub-devel@gnu.org
Cc: Alex Burmashev <alexander.burmashev@oracle.com>,
 Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>,
 trenchboot-devel@googlegroups.com
Subject: [PATCH v4 0/6] i386: memory/MSR/CR code updates
Date: Sun,  6 Oct 2024 17:14:41 +0300
Message-ID: <cover.1728219382.git.sergii.dmytruk@3mdeb.com>
X-Mailer: git-send-email 2.46.2
MIME-Version: 1.0
X-Ovh-Tracer-Id: 11198763426139452572
X-VR-SPAMSTATE: OK
X-VR-SPAMSCORE: -100
X-VR-SPAMCAUSE: gggruggvucftvghtrhhoucdtuddrgeeftddrvddvjedgjeehucetufdoteggodetrfdotffvucfrrhhofhhilhgvmecuqfggjfdpvefjgfevmfevgfenuceurghilhhouhhtmecuhedttdenucesvcftvggtihhpihgvnhhtshculddquddttddmnecujfgurhephffvvefufffkofgggfestdekredtredttdenucfhrhhomhepufgvrhhgihhiucffmhihthhruhhkuceoshgvrhhgihhirdgumhihthhruhhkseefmhguvggsrdgtohhmqeenucggtffrrghtthgvrhhnpeduueehudeiudeftedvkeetfedvueevhffhtdetffejfeehgeejheeljeffuddttdenucffohhmrghinhepghhnuhdrohhrghdpghhithhhuhgsrdgtohhmnecukfhppeduvdejrddtrddtrddupddujeeirdduuddurddukedurddvhedtpdefjedrheelrddugedvrdelkeenucevlhhushhtvghrufhiiigvpedtnecurfgrrhgrmhepihhnvghtpeduvdejrddtrddtrddupdhmrghilhhfrhhomhepshgvrhhgihhirdgumhihthhruhhkseefmhguvggsrdgtohhmpdhnsggprhgtphhtthhopedupdhrtghpthhtohepghhruhgsqdguvghvvghlsehgnhhurdhorhhgpdfovfetjfhoshhtpehmohehkeefpdhmohguvgepshhmthhpohhuth
DKIM-Signature: a=rsa-sha256; bh=1DXHshYaRGyizCaeWxQZKcVLIns5mD/cPyqQ1+vzB+s=; 
 c=relaxed/relaxed; d=3mdeb.com; h=From;
 s=ovhmo3617313-selector1; t=1728224106; v=1;
 b=len4pBoJtwhBAU0tWcbXEUhjw+qUXJzvpwr0FzsUH35hdsG8+zxXs0zOZj4gWA7U6C07l95m
 X/KvStm8kmlGhonf+X7WpYPdmP+RKxD9ut3/BUunefhNbMjA3uvcQ+NUkcTs9nOmd75i1EyWuzj
 ot/0AERDddfPypqmZi5Tes4/cYDvdAujYE0jHrDKwXZCPNiOkpG3wSj3cTd3VF9wSa0fsXsYOL9
 au9mPOn1iOAKTRHGafCn0JbSN4URsKB01j2Ui6wgpGFwo/Hbcv4FXX96ptDmrO9wSBNVAwEjjqj
 f4XF2f0U4BUYbfQNpTTD9HMYQVbqBR5hcm7vG5IIPSY0A==
Received-SPF: pass client-ip=46.105.39.65;
 envelope-from=sergii.dmytruk@3mdeb.com; helo=12.mo583.mail-out.ovh.net
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H3=-0.01, RCVD_IN_MSPIKE_WL=-0.01,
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

SGksCgpUaGVzZSBhcmUgZ2VuZXJhbGx5IHVzZWZ1bCB4ODYtcmVsYXRlZCBjaGFuZ2VzIHdoaWNo
IHdlcmUgb3JpZ2luYWxseSBwb3N0ZWQgYXMKcGFydCBvZiBEUlRNIHBhdGNoc2V0IFswXS4gIFRo
ZSBjaGFuZ2VzIGNhbiBhbHNvIGJlIHZpZXdlZCBvbiBHaXRIdWIgWzFdLgoKQmVzdCByZWdhcmRz
LApTZXJnaWkKCkNoYW5nZXMgaW4gdjI6CiAtIHVwZGF0ZWQgY29tbWl0IG1lc3NhZ2VzCiAtIGFk
ZGVkIG1pc3NpbmcgU2lnbmVkLW9mZi1ieQoKQ2hhbmdlcyBpbiB2MzoKIC0gcGF0Y2hlcyAxLTM6
IGFkZGVkIHJldmlld2VkLWJ5CiAtIHBhdGNoIDY6IHVwZGF0ZWQgY29tbWl0IG1lc3NhZ2UgYW5k
IG1hZGUgcGFnZSBtYXNrIHNpZ25lZAogLSBwYXRjaCA3OiBtb3JlIGFjY3VyYXRlIGNvbW1pdCBt
ZXNzYWdlCiAtIHBhdGNoIDg6IGFkZCBvdmVydmlldyBvZiBjaGFuZ2VzIHRvIGNvbW1pdCBtZXNz
YWdlCgpDaGFuZ2VzIGluIHY0OgogLSBwYXRjaGVzIDEsNCw1OiB1cGRhdGVkIGNvbW1pdCBtZXNz
YWdlcwogLSBwYXRjaGVzIDEtNjogYWRkZWQgcmV2aWV3ZWQtYnkKIC0gcGF0Y2hlcyA3LDg6IHJl
bW92ZWQgZnJvbSB0aGUgc2VyaWVzIHRvIG5vdCBhZGQgdW51c2VkIGNvZGUKClswXTogaHR0cHM6
Ly9saXN0cy5nbnUub3JnL2FyY2hpdmUvaHRtbC9ncnViLWRldmVsLzIwMjQtMDgvbXNnMDAwODgu
aHRtbApbMV06IGh0dHBzOi8vZ2l0aHViLmNvbS9UcmVuY2hCb290L2dydWIvY29tcGFyZS9lMWJl
ZTE1Li4udGItZ2VuZXJpYy0yLjEyLTcyLXY0CgpEYW5pZWwgS2lwZXIgKDUpOgogIGkzODYvbXNy
OiBNZXJnZSByZG1zci5oIGFuZCB3cm1zci5oIGludG8gbXNyLmgKICBpMzg2L21zcjogUmVuYW1l
IGdydWJfbXNyX3JlYWQoKSBhbmQgZ3J1Yl9tc3Jfd3JpdGUoKQogIGkzODYvbXNyOiBFeHRyYWN0
IGFuZCBpbXByb3ZlIE1TUiBzdXBwb3J0IGRldGVjdGlvbiBjb2RlCiAgaTM4Ni9tZW1vcnk6IFJl
bmFtZSBQQUdFX1NISUZUIHRvIEdSVUJfUEFHRV9TSElGVAogIGkzODYvbWVtb3J5OiBSZW5hbWUg
UEFHRV9TSVpFIHRvIEdSVUJfUEFHRV9TSVpFIGFuZCBtYWtlIGl0IGdsb2JhbAoKS3J5c3RpYW4g
SGViZWwgKDEpOgogIGkzODYvbWVtb3J5OiBEZWZpbmUgR1JVQl9QQUdFX01BU0sgYW5kIEdSVUJf
UEFHRV97VVAsRE9XTn0gbWFjcm9zCgogZ3J1Yi1jb3JlL2NvbW1hbmRzL2kzODYvcmRtc3IuYyAg
ICAgIHwgMjUgKysrKy0tLS0tLS0tCiBncnViLWNvcmUvY29tbWFuZHMvaTM4Ni93cm1zci5jICAg
ICAgfCAyNSArKysrLS0tLS0tLS0KIGdydWItY29yZS9saWIvaTM4Ni94ZW4vcmVsb2NhdG9yLlMg
ICB8ICA2ICstLQogZ3J1Yi1jb3JlL2xpYi94ODZfNjQveGVuL3JlbG9jYXRvci5TIHwgIDQgKy0K
IGdydWItY29yZS9sb2FkZXIvaTM4Ni94ZW4uYyAgICAgICAgICB8IDYxICsrKysrKysrKysrKysr
LS0tLS0tLS0tLS0tLS0KIGluY2x1ZGUvZ3J1Yi9pMzg2L21lbW9yeS5oICAgICAgICAgICB8ICA4
ICsrKy0KIGluY2x1ZGUvZ3J1Yi9pMzg2L3t3cm1zci5oID0+IG1zci5ofSB8IDQ3ICsrKysrKysr
KysrKysrKysrKystLQogaW5jbHVkZS9ncnViL2kzODYvcmRtc3IuaCAgICAgICAgICAgIHwgMzcg
LS0tLS0tLS0tLS0tLS0tLS0KIDggZmlsZXMgY2hhbmdlZCwgOTkgaW5zZXJ0aW9ucygrKSwgMTE0
IGRlbGV0aW9ucygtKQogcmVuYW1lIGluY2x1ZGUvZ3J1Yi9pMzg2L3t3cm1zci5oID0+IG1zci5o
fSAoNTIlKQogZGVsZXRlIG1vZGUgMTAwNjQ0IGluY2x1ZGUvZ3J1Yi9pMzg2L3JkbXNyLmgKCgpi
YXNlLWNvbW1pdDogOWMzNGQ1NmMyZGFmY2QyNzM3ZGIwZTNlNDlkZjYzYmNlNGQ4YjUwNApwcmVy
ZXF1aXNpdGUtcGF0Y2gtaWQ6IDkyNTU1NjhmODFkYmZlYmM0MGU0OWEwODZlNDBjNjQzY2UyZTc5
YjkKLS0gCjIuNDYuMgoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczov
L2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
