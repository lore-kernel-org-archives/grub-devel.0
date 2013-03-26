Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1UKUxe-0005gZ-9d
	for mharc-grub-devel@gnu.org; Tue, 26 Mar 2013 10:34:50 -0400
Received: from eggs.gnu.org ([208.118.235.92]:46663)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lavrin@gmail.com>) id 1UKUxb-0005gB-2w
	for grub-devel@gnu.org; Tue, 26 Mar 2013 10:34:49 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <lavrin@gmail.com>) id 1UKUxY-0003Gy-Sf
	for grub-devel@gnu.org; Tue, 26 Mar 2013 10:34:47 -0400
Received: from mail-da0-x230.google.com ([2607:f8b0:400e:c00::230]:55974)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lavrin@gmail.com>) id 1UKUxY-0003Gh-Ml
	for grub-devel@gnu.org; Tue, 26 Mar 2013 10:34:44 -0400
Received: by mail-da0-f48.google.com with SMTP id p8so3679656dan.35
	for <grub-devel@gnu.org>; Tue, 26 Mar 2013 07:34:43 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:x-received:date:message-id:subject:from:to
	:content-type; bh=uO3lrZlo9aNB5IPVj1Mhcsg94UbgHKiVEWrDdNgBOKM=;
	b=mo3Ul9C6+lqhL4Ba2a4gnLRVx8ZHxUABPSKlzFtggp6++Qx52nnolOjKhRNFX7uYsy
	TaGnOST7JrCCSUFXlX36g8HgvvfbpDUQtH+h0BopeJMePqprlFnJb2o7tkspurwEiLXU
	MlLplVpDA2mIUUgCFUPBA3pjoNYCwjWrO41Kf/ysVfTtWqJistFIcv3hvO40iVNWGewG
	mjxUGTg+XJ9YGNe5TVPkVH0nSgScp/Yrv1asNJooigblKzb8ZtigXPFG1jeDIcvcTRNU
	uajKINlMrzOnaf9HCU2yIdYz4K3GgEjhdtUvjaZL/M0c9H8k6kEPCaOdn5es5u9pmkjF
	HhlQ==
MIME-Version: 1.0
X-Received: by 10.66.150.198 with SMTP id uk6mr24183233pab.57.1364308483372;
	Tue, 26 Mar 2013 07:34:43 -0700 (PDT)
Received: by 10.70.15.226 with HTTP; Tue, 26 Mar 2013 07:34:43 -0700 (PDT)
Date: Tue, 26 Mar 2013 15:34:43 +0100
Message-ID: <CAG=dCO3Ub+v8rmc_xA90vJu+YusaYL45M1Ub2dWFvKqGKE2Qkw@mail.gmail.com>
Subject: [PATCH] Note that xorriso is required for make check
From: =?UTF-8?Q?Rados=C5=82aw_Szymczyszyn?= <lavrin@gmail.com>
To: grub-devel@gnu.org
Content-Type: multipart/mixed; boundary=047d7b6d876e83ff8804d8d4d22a
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:400e:c00::230
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 26 Mar 2013 14:34:49 -0000

--047d7b6d876e83ff8804d8d4d22a
Content-Type: text/plain; charset=UTF-8



--047d7b6d876e83ff8804d8d4d22a
Content-Type: application/octet-stream; name="install-xorriso.patch"
Content-Disposition: attachment; filename="install-xorriso.patch"
Content-Transfer-Encoding: base64
X-Attachment-Id: f_her4s3fi0

ZGlmZiAtLWdpdCBhL0lOU1RBTEwgYi9JTlNUQUxMCmluZGV4IGUzMjVmYTIuLmI5Mjc1M2QgMTAw
NjQ0Ci0tLSBhL0lOU1RBTEwKKysrIGIvSU5TVEFMTApAQCAtNDUsNiArNDUsNyBAQCBuZWVkIHRo
ZSBmb2xsb3dpbmcuCiBQcmVyZXF1aXNpdGVzIGZvciBtYWtlLWNoZWNrOgogCiAqIHFlbXUsIHNw
ZWNpZmljYWxseSB0aGUgYmluYXJ5ICdxZW11LXN5c3RlbS1pMzg2JworKiB4b3JyaXNvIGZvciBn
cnViLW1rcmVzY3VlIHRvIHdvcmsKIAogQ29uZmlndXJpbmcgdGhlIEdSVUIKID09PT09PT09PT09
PT09PT09PT09Cg==
--047d7b6d876e83ff8804d8d4d22a--

