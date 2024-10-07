Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 5F3A6CFB453
	for <grub-devel@archiver.kernel.org>; Mon,  7 Oct 2024 18:20:08 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sxsKa-0006CB-UH; Mon, 07 Oct 2024 14:19:41 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lsandova@redhat.com>)
 id 1sxsJU-0005VX-Ks
 for grub-devel@gnu.org; Mon, 07 Oct 2024 14:18:33 -0400
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lsandova@redhat.com>)
 id 1sxsJT-0003cR-8j
 for grub-devel@gnu.org; Mon, 07 Oct 2024 14:18:32 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1728325110;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=ClacsIuPsAQN9HNwQZKasBGvSqAHL1giSw4YhMOvqeY=;
 b=W8QJofxPYRm36Mm0IVVYHKop+49QoPe/sj1EO6bNKq0Zt1AikIfZxc6FiGbHbOpTHUE40Q
 1tl4q+1fuHVj+zj2/F3Do64jgxyDCZWXRrj8/+ddjNSom5DactrUNNcq7DDghXLjtnEAY0
 /pAAedSia+5+GrFS39t46eDhMeIOqWw=
Received: from mx-prod-mc-02.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-440-V0FKQ-YQOXmnw_H0mLN3FA-1; Mon,
 07 Oct 2024 14:18:28 -0400
X-MC-Unique: V0FKQ-YQOXmnw_H0mLN3FA-1
Received: from mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.4])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-02.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 1B2CE1955EA9
 for <grub-devel@gnu.org>; Mon,  7 Oct 2024 18:18:28 +0000 (UTC)
Received: from localhost.localdomain (unknown [10.2.16.252])
 by mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 72FF7300018D
 for <grub-devel@gnu.org>; Mon,  7 Oct 2024 18:18:27 +0000 (UTC)
From: Leo Sandoval <lsandova@redhat.com>
To: grub-devel@gnu.org
Subject: [PATCH v2 12/17] Makefile.common: Add .eh_frame to list of
 relocations stripped
Date: Mon,  7 Oct 2024 12:18:03 -0600
Message-ID: <20241007181808.1407978-13-lsandova@redhat.com>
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

RnJvbTogRmVkb3JhIE5pbmphcyA8Z3J1YjItb3duZXJAZmVkb3JhcHJvamVjdC5vcmc+CgpTaWdu
ZWQtb2ZmLWJ5OiBQZXRlciBKb25lcyA8cGpvbmVzQHJlZGhhdC5jb20+Ci0tLQogY29uZi9NYWtl
ZmlsZS5jb21tb24gfCAyICstCiAxIGZpbGUgY2hhbmdlZCwgMSBpbnNlcnRpb24oKyksIDEgZGVs
ZXRpb24oLSkKCmRpZmYgLS1naXQgYS9jb25mL01ha2VmaWxlLmNvbW1vbiBiL2NvbmYvTWFrZWZp
bGUuY29tbW9uCmluZGV4IGI4ZjIxNmY2Yy4uZWNlOWVkOGExIDEwMDY0NAotLS0gYS9jb25mL01h
a2VmaWxlLmNvbW1vbgorKysgYi9jb25mL01ha2VmaWxlLmNvbW1vbgpAQCAtNDEsNyArNDEsNyBA
QCBDRkxBR1NfS0VSTkVMID0gJChDRkxBR1NfUExBVEZPUk0pIC1mZnJlZXN0YW5kaW5nCiBMREZM
QUdTX0tFUk5FTCA9ICQoTERGTEFHU19QTEFURk9STSkgLW5vc3RkbGliICQoVEFSR0VUX0xERkxB
R1NfT0xETUFHSUMpCiBDUFBGTEFHU19LRVJORUwgPSAkKENQUEZMQUdTX0NQVSkgJChDUFBGTEFH
U19QTEFURk9STSkgLURHUlVCX0tFUk5FTD0xCiBDQ0FTRkxBR1NfS0VSTkVMID0gJChDQ0FTRkxB
R1NfQ1BVKSAkKENDQVNGTEFHU19QTEFURk9STSkKLVNUUklQRkxBR1NfS0VSTkVMID0gLVIgLnJl
bC5keW4gLVIgLnJlZ2luZm8gLVIgLm5vdGUgLVIgLmNvbW1lbnQgLVIgLmRyZWN0dmUgLVIgLm5v
dGUuZ251LmdvbGQtdmVyc2lvbiAtUiAuTUlQUy5hYmlmbGFncyAtUiAuQVJNLmV4aWR4CitTVFJJ
UEZMQUdTX0tFUk5FTCA9IC1SIC5laF9mcmFtZSAtUiAucmVsLmR5biAtUiAucmVnaW5mbyAtUiAu
bm90ZSAtUiAuY29tbWVudCAtUiAuZHJlY3R2ZSAtUiAubm90ZS5nbnUuZ29sZC12ZXJzaW9uIC1S
IC5NSVBTLmFiaWZsYWdzIC1SIC5BUk0uZXhpZHgKIGlmICFDT05EX2VtdQogaWYgQ09ORF9IQVZF
X0FTTV9VU0NPUkUKICAgTERGTEFHU19LRVJORUwgKz0gLVdsLC0tZGVmc3ltPV9tYWxsb2M9X2dy
dWJfbWFsbG9jIC1XbCwtLWRlZnN5bT1fZnJlZT1fZ3J1Yl9mcmVlCi0tIAoyLjQ2LjIKCgpfX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1h
aWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxt
YW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
