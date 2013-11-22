Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VjsZA-0006a9-H1
	for mharc-grub-devel@gnu.org; Fri, 22 Nov 2013 10:22:44 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:47191)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <rsb@berentweb.com>) id 1VjsZ1-0006Iy-4h
	for grub-devel@gnu.org; Fri, 22 Nov 2013 10:22:43 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <rsb@berentweb.com>) id 1VjsYt-0000XJ-3u
	for grub-devel@gnu.org; Fri, 22 Nov 2013 10:22:35 -0500
Received: from mail-qa0-x22c.google.com ([2607:f8b0:400d:c00::22c]:48132)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <rsb@berentweb.com>) id 1VjsYs-0000Wg-VG
	for grub-devel@gnu.org; Fri, 22 Nov 2013 10:22:27 -0500
Received: by mail-qa0-f44.google.com with SMTP id i13so558850qae.17
	for <grub-devel@gnu.org>; Fri, 22 Nov 2013 07:22:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=berentweb.com; s=google;
	h=mime-version:reply-to:sender:in-reply-to:references:date:message-id
	:subject:from:to:content-type;
	bh=1EQ1Vp5i9btvzZu4xzzv6LkxcDAipFjJtYjc1R02X7k=;
	b=T4hPbfY4FWXXM/nJslHnGs1Ii2kujSXYKBLXM0ijS1ATXmEcACwQZWiCrvpu98xvtK
	59Cc9L4/z5IXGQCXLAYI7x7AUfo3YyS909tp7S8g8iyczJKChPK5Cw53cR3UD9jVhB4r
	gTTAYdjy7s2U8vB532Wv3lPHzI6kYUKoidUtM=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:reply-to:sender:in-reply-to
	:references:date:message-id:subject:from:to:content-type;
	bh=1EQ1Vp5i9btvzZu4xzzv6LkxcDAipFjJtYjc1R02X7k=;
	b=RUdUsblOXxjXGTZED7Tc9LWhDwe6rGJboRjXL1FUIeFg0in69dtfBXuL+QTsycLPMW
	33FuxW0SnybM9uS32P1BER+Z3XSQf4ZYA59oVyKLTDNUyoZYPGCtv0ypE82TAqhpXgEk
	mGTeLZYB8K15cmedOXEE2mdhw5kJKyxT9jR/yGzqhhrfQOw/ZKuEr0BUOulmHJnkpyNX
	A1EV8G2Vm6hPQZZt+qdOZaUvFlGUsICzrqumcaAM7dHwIQsl3F/sBxq/xN1BE7+LW/B6
	14Cqkd23+RwPl4bJi25J9OjbZGqc0BBTkWTfg5FAXCZ1IWctFZki/9kAuNqSiijR0JjW
	xIdA==
X-Gm-Message-State: ALoCoQmOiwxDwyIiaMPfiHBjO5zmupKJWigtnoCVXyVhrfwT/TqPciuneoN6uifrdkEoCU6+iBsh
MIME-Version: 1.0
X-Received: by 10.229.182.69 with SMTP id cb5mr22504608qcb.19.1385133746409;
	Fri, 22 Nov 2013 07:22:26 -0800 (PST)
Sender: rsb@berentweb.com
Received: by 10.224.122.19 with HTTP; Fri, 22 Nov 2013 07:22:26 -0800 (PST)
X-Originating-IP: [83.66.216.233]
In-Reply-To: <CAPSTskuZ2nHt6iKHfgFfWeBxpRyuqPmyXHd3AYCr1muaua+H7w@mail.gmail.com>
References: <CAPSTsksnEsjLfhjzT1+mXhFmwc4DpiAEQq4eg6Aiyxevfdua_A@mail.gmail.com>
	<CAPSTskuZ2nHt6iKHfgFfWeBxpRyuqPmyXHd3AYCr1muaua+H7w@mail.gmail.com>
Date: Fri, 22 Nov 2013 17:22:26 +0200
X-Google-Sender-Auth: JWDM2oOYgOt_Q7go-yiynKIiwAs
Message-ID: <CAPSTskthox0_u0FUsMFZiazwf9MhBBFkgXmK031uOgf+hD6HVA@mail.gmail.com>
Subject: Re: grub2 boot root-on-zfs errors
From: Beeblebrox <zaphod@berentweb.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:400d:c00::22c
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
X-List-Received-Date: Fri, 22 Nov 2013 15:22:43 -0000

config.log re-sent as link, as requested by mail list admin (file too large)

https://drive.google.com/file/d/0Bxs_eepbMt6qejJBZVQyZngtdTA/edit?usp=sharing

Regards.

