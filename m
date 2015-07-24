Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ZIi3m-0002no-V4
	for mharc-grub-devel@gnu.org; Fri, 24 Jul 2015 14:51:06 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:60964)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1ZIi3l-0002nf-Ou
	for grub-devel@gnu.org; Fri, 24 Jul 2015 14:51:06 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1ZIi3h-000316-KJ
	for grub-devel@gnu.org; Fri, 24 Jul 2015 14:51:05 -0400
Received: from mail-lb0-x230.google.com ([2a00:1450:4010:c04::230]:36163)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1ZIi3h-00030f-Bi
	for grub-devel@gnu.org; Fri, 24 Jul 2015 14:51:01 -0400
Received: by lbbqi7 with SMTP id qi7so20656231lbb.3
	for <grub-devel@gnu.org>; Fri, 24 Jul 2015 11:51:00 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=date:from:to:subject:message-id:mime-version:content-type
	:content-transfer-encoding;
	bh=Vudom6FqU+syA+g1V00r+bA9J3cam80sXWMtmnrftSs=;
	b=a+48Pj7JTHaKIDLajBVPyWJlOsvXwKmpIu5Y5BlrWGdvmONfjM9WtbQHMg6g0KHiUz
	A37QNVc3KSQYBt5cjZVa/tYK/wz46GkD1xtf3XBEFiDRILpmCOEFR9i07WDZCUJw0rG5
	F/ewsZK4gd2aWAr6tu45ivK3nGbzeHn05WOlMs4zLnCue3lPXN3zBLHWR+lkZw+8Gteu
	+IZRK/7TWBXlZBbe+ldZYEh2VCDKPh1WeiDqs9oefHSPrjVjhufpLWgcaUINucUPbrd1
	7tKIO1+0Dfz7nvxXPj+qqDRrOViv2aebQSCsu2yEjvHzybbxeJ5xp4I59drh6iVFf9yY
	+T/Q==
X-Received: by 10.112.137.164 with SMTP id qj4mr14994531lbb.105.1437763860508; 
	Fri, 24 Jul 2015 11:51:00 -0700 (PDT)
Received: from opensuse.site (ppp91-76-6-204.pppoe.mtu-net.ru. [91.76.6.204])
	by smtp.gmail.com with ESMTPSA id
	yf5sm1971515lab.1.2015.07.24.11.50.59 for <grub-devel@gnu.org>
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Fri, 24 Jul 2015 11:51:00 -0700 (PDT)
Date: Fri, 24 Jul 2015 21:50:59 +0300
From: Andrei Borzenkov <arvidjaar@gmail.com>
To: grub-devel@gnu.org
Subject: ELF check: GRUB_ERR_BAD_FILE_TYPE vs. GRUB_ERR_BAD_OS
Message-ID: <20150724215059.5e06dace@opensuse.site>
X-Mailer: Claws Mail 3.11.0 (GTK+ 2.24.28; x86_64-suse-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4010:c04::230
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
X-List-Received-Date: Fri, 24 Jul 2015 18:51:06 -0000

There are two places using GRUB_ERR_BAD_FILE_TYPE and other are using
GRUB_ERR_BAD_OS when EFL class check fails. I am not sure about exact
semantics of either but probably they should be the same?

