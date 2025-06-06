Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 55CBBC5AD49
	for <grub-devel@archiver.kernel.org>; Fri,  6 Jun 2025 09:16:38 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uNTBL-0002ag-Fj; Fri, 06 Jun 2025 05:16:11 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <scdbackup@gmx.net>) id 1uNTBJ-0002Zi-BI
 for grub-devel@gnu.org; Fri, 06 Jun 2025 05:16:09 -0400
Received: from mout.gmx.net ([212.227.15.18])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <scdbackup@gmx.net>) id 1uNTBE-0007l8-0e
 for grub-devel@gnu.org; Fri, 06 Jun 2025 05:16:09 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.net;
 s=s31663417; t=1749201359; x=1749806159; i=scdbackup@gmx.net;
 bh=Wl3xj7jpNI//zgejIWXYZuRu0qxknq0+ahbO0asyH60=;
 h=X-UI-Sender-Class:Date:From:To:Subject:Content-Type:
 Content-Transfer-Encoding:Message-Id:cc:content-transfer-encoding:
 content-type:date:from:message-id:mime-version:reply-to:subject:
 to;
 b=VaPfXqi38oPxvJx0BePv2cail25kGi7HIL6nrq10lxFgWSuIt12DmZ53lDfN2XT0
 p67+u9XJdWohv2Q1GgKmvlrUVsBekpwRFg1i5Oq5dsMZfDxMqzAX7GFZI0U+4usHt
 Lt8VnNIrcT0+dJgE3H41oSTcOwijvBu4nPBGIYPbIIciV6VS2OQs9/K4dIuxp2va3
 BXRKpKQkS0+Nbq396ZRM6JgXjcZLdUGl2T9K0PLPSSkxGEE7qL68XS2UfeEC0FsLh
 SqFLbRL7YxV4VtdcSlsCAD1A6uMPvZ82EgA7jFbFhQ06p0vDbfbW3M4JXlH9eihLW
 G4AP7oEQA4z6Q/qNxg==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from scdbackup.webframe.org ([79.222.44.15]) by mail.gmx.net
 (mrgmx005 [212.227.17.190]) with ESMTPSA (Nemesis) id
 1Mj8mV-1v2I2s0bnZ-00hTHI for <grub-devel@gnu.org>; Fri, 06 Jun 2025 11:15:59
 +0200
Date: Fri, 06 Jun 2025 11:15:53 +0200
To: grub-devel@gnu.org
Subject: How to test grub-install from git tree without "make install" ?
Message-Id: <25156484940533833495@scdbackup.webframe.org>
X-Provags-ID: V03:K1:Zpi639sXM50hNB6+MQt6xZmgPhcXQN5EjSsPqkBsJZcLKDFyyH6
 crVBaw/It6MDOyJgR4ipK9lPfIuloxJP9JgITQNyC21GAmiZ4ND98lMhkM4CY/TcTs2tJcr
 g8VcT8P0MlEPFf5Udc16w0ggjiHlzaHu+UV9+1Kp0FCOWb829I5OJ3A4NGoc4nzONyKOYgv
 y9HibmRr2DnsdYfZ7hr1Q==
UI-OutboundReport: notjunk:1;M01:P0:IKFlScynARA=;8hmg9iX0LjwUm+2/OArp3XhdJkq
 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
Received-SPF: pass client-ip=212.227.15.18; envelope-from=scdbackup@gmx.net;
 helo=mout.gmx.net
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H4=0.001, RCVD_IN_MSPIKE_WL=0.001,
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
From: Thomas Schmitt via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Thomas Schmitt <scdbackup@gmx.net>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

SGksCgppIG1hZGUgYSBob3BlZnVsbHkgaGFybWxlc3MgY2hhbmdlIHRvIGdydWItaW5zdGFsbC1j
b21tb24uYyBpbiBvcmRlciB0bwphdm9pZCB0aGF0IGJhY2t1cCBmaWxlcyBvZiAvYm9vdC9ncnVi
L2xvY2FsZS8qLm1vIGdldCBjb3BpZWQgaW50bwp0aGUgcmVzdWx0aW5nIElTTyBpbWFnZSBvZiBn
cnViLW1rcmVzY3VlIHdoZW4gbW9yZSB0aGFuIG9uZQpwbGF0Zm9ybS10YXJnZXQgY29tYmluYXRp
b24gaXMgY29uZmlndXJlZC4gRS5nLiAieDg2XzY0LWVmaSIgdG9nZXRoZXIKd2l0aCAiaTM4Ni1w
YyIuCkJlZ2luIG9mIHRoZSB0aHJlYWQgd2hpY2ggbGVkIHRvIG15IGNoYW5nZSBwcm9wb3NhbDoK
ICAiRHVwbGljYXRlIGZpbGVzIC9ib290L2dydWIvbG9jYWxlLyoubW9+IGluIGlzbyBmaWxlIG1h
ZGUgYnkgZ3J1Yi1ta3Jlc2N1ZSIKICBodHRwczovL2xpc3RzLmdudS5vcmcvYXJjaGl2ZS9odG1s
L2J1Zy1ncnViLzIwMjUtMDUvbXNnMDAwMjguaHRtbApUaGUgY2hhbmdlIGluIHF1ZXN0aW9uIGlz
IGluCiAgaHR0cHM6Ly9saXN0cy5nbnUub3JnL2FyY2hpdmUvaHRtbC9idWctZ3J1Yi8yMDI1LTA2
L21zZzAwMDAwLmh0bWwKCkFsbCBteSBleHBlcmltZW50cyB3aXRoIGdydWItbWtyZXNjdWUgbG9v
ayBsaWtlIGkgZGlkIG5vdCBkYW1hZ2UKdGhlIGJhY2t1cCBmdW5jdGlvbmFsaXR5IHdoaWNoIG9s
ZCBncnViLW1rcmVzY3VlIHNoYXJlcyB3aXRoCmdydWItaW5zdGFsbC4gTmV2ZXJ0aGVsZXNzIGkg
c2hvdWxkIHRlc3QgZ3J1Yi1pbnN0YWxsIGRpcmVjdGx5LgpCdXQgaSBmYWlsIHRvIGZpbmQgdGhl
IHdvcmQgImdydWItaW5zdGFsbCIgaW4gR1JVQidzICIuL3Rlc3RzIiB0cmVlLgoKQXJlIHRoZXJl
IGV4YW1wbGVzIGF2YWlsYWJsZSBob3cgdG8gdGVzdCBncnViLWluc3RhbGwgZnJvbSB0aGUgZ2l0
IHRyZWUKYXMgc2FuZGJveCB1c2VyIHdpdGhvdXQgZW5kYW5nZXJpbmcgdGhlIHN5c3RlbSdzIGJv
b3RhYmx5LWluc3RhbGxlZApHUlVCID8KCgpIYXZlIGEgbmljZSBkYXkgOikKClRob21hcwoKCl9f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwg
bWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFp
bG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
