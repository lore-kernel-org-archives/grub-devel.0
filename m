Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ULYel-0006Le-K3
	for mharc-grub-devel@gnu.org; Fri, 29 Mar 2013 08:43:43 -0400
Received: from eggs.gnu.org ([208.118.235.92]:52300)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1ULYej-0006Kv-Lb
	for grub-devel@gnu.org; Fri, 29 Mar 2013 08:43:42 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1ULYeh-0000Ae-N0
	for grub-devel@gnu.org; Fri, 29 Mar 2013 08:43:41 -0400
Received: from mail-lb0-f169.google.com ([209.85.217.169]:34979)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1ULYeh-0000AU-C3
	for grub-devel@gnu.org; Fri, 29 Mar 2013 08:43:39 -0400
Received: by mail-lb0-f169.google.com with SMTP id p11so292009lbi.14
	for <grub-devel@gnu.org>; Fri, 29 Mar 2013 05:43:37 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=x-received:date:from:to:subject:message-id:x-mailer:mime-version
	:content-type:content-transfer-encoding;
	bh=43XRNOGT4i9+Uborb8K1muV3WEpc40F038SxNEsEanI=;
	b=BDcyiFa2RGCrmjBXK2Gt+b3kkKyL3XfBZz1eC6rJQ+CcyX+J2Nmzf/CQ5iSpN6vkoE
	TYfsC51gIHb/9ckIb4AGuvQA4wH3UPe0K44gHKyNaZFbyBhx7Wpp5KqNGkCxXvGyV5GJ
	RsaPv1ZRfhd6cXgFoUx9CVCq5ThFpG0Qbqozrj9T3HFGK27zDjSIebrZ194CKHHIuQjo
	GWa5ytRNs+izEiuJrBqR+90dnomWIfL7ILG1P/msYDjOshELKx++mxZiH0P5ZpeT/bwC
	RSfcp58XzkrQpQHMLTIFAZwmBQxMARRrO2OfdNnI/N2ziV8ID3A5MX5BfcEVku2QzznA
	FUNQ==
X-Received: by 10.112.42.37 with SMTP id k5mr1347459lbl.49.1364561017552;
	Fri, 29 Mar 2013 05:43:37 -0700 (PDT)
Received: from opensuse.site (ppp79-139-243-180.pppoe.spdop.ru.
	[79.139.243.180])
	by mx.google.com with ESMTPS id o11sm1177944lbu.6.2013.03.29.05.43.36
	(version=SSLv3 cipher=RC4-SHA bits=128/128);
	Fri, 29 Mar 2013 05:43:36 -0700 (PDT)
Date: Fri, 29 Mar 2013 16:43:35 +0400
From: Andrey Borzenkov <arvidjaar@gmail.com>
To: grub-devel@gnu.org
Subject: GRUB_CRYPTODISK_ENABLE undocumented
Message-ID: <20130329164335.6d89ab0a@opensuse.site>
X-Mailer: Claws Mail 3.9.0 (GTK+ 2.24.14; x86_64-suse-linux-gnu)
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [fuzzy]
X-Received-From: 209.85.217.169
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
X-List-Received-Date: Fri, 29 Mar 2013 12:43:42 -0000

Is it intentional? I hit it when testing grub on encrypted partition.
When no, I'll submit a patch.

