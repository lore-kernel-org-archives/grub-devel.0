Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KhkPP-0006Ad-Ls
	for mharc-grub-devel@gnu.org; Mon, 22 Sep 2008 08:20:55 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KhkPN-00068q-Lc
	for grub-devel@gnu.org; Mon, 22 Sep 2008 08:20:53 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KhkPL-00067t-B1
	for grub-devel@gnu.org; Mon, 22 Sep 2008 08:20:53 -0400
Received: from [199.232.76.173] (port=37608 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KhkPL-00067o-7J
	for grub-devel@gnu.org; Mon, 22 Sep 2008 08:20:51 -0400
Received: from ti-out-0910.google.com ([209.85.142.186]:25022)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <y.volta@gmail.com>) id 1KhkPK-0001BI-Pz
	for grub-devel@gnu.org; Mon, 22 Sep 2008 08:20:51 -0400
Received: by ti-out-0910.google.com with SMTP id u5so945515tia.10
	for <grub-devel@gnu.org>; Mon, 22 Sep 2008 05:20:48 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:from:to:subject
	:date:mime-version:content-type:content-transfer-encoding:x-priority
	:x-msmail-priority:x-mailer:x-mimeole;
	bh=lxPkpm8sNBZnIs2aSc1vQV9WWiJ3JKX9FxoBHzZxFxo=;
	b=OmstpHSO2s6GaDrr4ejX8E3P5Qwq+0YqNgc8Zsx27hiNbF8WRSI9CmzN1OUAYwjMZ9
	8MTP2Ar5xvceMzu/zOCDH9ScmN+drwXw0UC8LfaSgnlW1Cgr2RpC+7eAMqhAR5mI6GIE
	7fi96Ie/gvy/2xB8MN212ZOEYTx/4UAPOwGvg=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:from:to:subject:date:mime-version:content-type
	:content-transfer-encoding:x-priority:x-msmail-priority:x-mailer
	:x-mimeole;
	b=k/E2xmT90iiLz/I82R5pcy2FDdDazREGHoN0UHlaksX/sDUDNNwlluPXeLehoHpb39
	dSyMNXt+W3NzHDBGMMW+Uuh/S9T5l6xmD2mg+w2AO3nhXjHFA3ztj24W49dy1yra2K7K
	P9hMEtLmIJx3q8JaDl9WAzfVLS9nLtrJxZ1lQ=
Received: by 10.110.46.3 with SMTP id t3mr4926023tit.33.1222086048356;
	Mon, 22 Sep 2008 05:20:48 -0700 (PDT)
Received: from hp2003 ( [221.218.28.22])
	by mx.google.com with ESMTPS id 22sm665013tim.16.2008.09.22.05.20.46
	(version=SSLv3 cipher=RC4-MD5); Mon, 22 Sep 2008 05:20:47 -0700 (PDT)
Message-ID: <09BA3EE3B7B645548C61420713371E95@hp2003>
From: "y.volta" <y.volta@gmail.com>
To: <grub-devel@gnu.org>
Date: Mon, 22 Sep 2008 20:20:45 +0800
MIME-Version: 1.0
Content-Type: text/plain;
	charset="gb2312"
Content-Transfer-Encoding: base64
X-Priority: 3
X-MSMail-Priority: Normal
X-Mailer: Microsoft Outlook Express 6.00.3790.3959
X-MimeOLE: Produced By Microsoft MimeOLE V6.00.3790.4325
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: configure grub makefile in cygwin
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 22 Sep 2008 12:20:54 -0000

V2h5IG5vdCB0cnkgTWluR1c/IHRoZSBsYXRlc3Qgc3ZuIHZlcnNpb24sIGl0IHBhc3NlZCBjb21w
aWxpbmcgYW5kIGJvb3RhYmxlLiANCg0KT2YgY291cnNlLCBpZiB5b3UgaW5zaXN0ZSBvbiBpdCwg
YXMgQmVhbiBwb2ludGVkIG91dCwgeW91IHNob3VsZCBjb252ZXJ0IHlvdXIgbG9jYWwgc291cmNl
IHRvIExpbnV4IHN0eWxlLCBvciB1c2Ugc252IHRvb2wgdG8gZXhwb3J0IHNvdXJjZSB3aXRoIGxp
bnV4IHN0eWxlLg0KDQoNCi0tLS0tLS0tLS0tLS0NCnkudm9sdGE=



