Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ZHDcf-0005SM-Pw
	for mharc-grub-devel@gnu.org; Mon, 20 Jul 2015 12:08:57 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:52117)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1ZHDcZ-0005RF-IU
	for grub-devel@gnu.org; Mon, 20 Jul 2015 12:08:55 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1ZHDcU-0000pk-8g
	for grub-devel@gnu.org; Mon, 20 Jul 2015 12:08:51 -0400
Received: from mail-la0-x236.google.com ([2a00:1450:4010:c03::236]:34425)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1ZHDcU-0000pc-0M
	for grub-devel@gnu.org; Mon, 20 Jul 2015 12:08:46 -0400
Received: by lahe2 with SMTP id e2so37630601lah.1
	for <grub-devel@gnu.org>; Mon, 20 Jul 2015 09:08:45 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=date:from:to:cc:subject:message-id:in-reply-to:references
	:mime-version:content-type:content-transfer-encoding;
	bh=0gB7DffuXRMDN+UgU5c2k/0JvujPnk8osDuEwuaHO7k=;
	b=IVgQyfuOUGdj/jFPcFzhvjTSzIBr0y6lWIM559S+h8/aVLf9nPRyyQSnjjtGWmPVon
	OcWXI77ICoJsnzW3vapRHhz98pafjDwlcjNts+ADJ1QFgIDzablDDNBB63QI+77EoBqi
	dgCRScw/jBi/upUaz/ub7QV/Ntc+4CRrtoW/182nhMmgdry+FYAZf7lmUjKvCGDtSYnC
	dyl8DOVFr7WWSp/Qy5SqiuMu5nOf/6AK+Ni1HbgbrAb32sm41EVb+J//BCte2tivB07M
	jdyrkmJdfZpScDn5MfFrtE5HV7qPDo0lB1ax7+Y871aBLbBiB91MqxNH9Ihy6NUUzd37
	XtfA==
X-Received: by 10.112.89.201 with SMTP id bq9mr27825899lbb.39.1437408525242;
	Mon, 20 Jul 2015 09:08:45 -0700 (PDT)
Received: from opensuse.site (ppp91-76-6-204.pppoe.mtu-net.ru. [91.76.6.204])
	by smtp.gmail.com with ESMTPSA id
	r2sm5340085laj.6.2015.07.20.09.08.44
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Mon, 20 Jul 2015 09:08:44 -0700 (PDT)
Date: Mon, 20 Jul 2015 19:08:43 +0300
From: Andrei Borzenkov <arvidjaar@gmail.com>
To: Bernhard =?UTF-8?B?w5xiZWxhY2tlcg==?= <bernhardu@vr-web.de>
Subject: Re: Wimboot fails to get initrd data (probably regression)
Message-ID: <20150720190843.424b9798@opensuse.site>
In-Reply-To: <55ACEBCF.9060200@vr-web.de>
References: <55ACEBCF.9060200@vr-web.de>
X-Mailer: Claws Mail 3.11.0 (GTK+ 2.24.28; x86_64-suse-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4010:c03::236
Cc: grub-devel@gnu.org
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
X-List-Received-Date: Mon, 20 Jul 2015 16:08:56 -0000

=D0=92 Mon, 20 Jul 2015 14:38:39 +0200
Bernhard =C3=9Cbelacker <bernhardu@vr-web.de> =D0=BF=D0=B8=D1=88=D0=B5=D1=
=82:

> This makes the boot succeed again (Also attached as patch to current grub=
 git):
>=20

Applied.

