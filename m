Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VuJw0-00016R-Fn
	for mharc-grub-devel@gnu.org; Sat, 21 Dec 2013 05:37:28 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:55553)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1VuJvq-00014h-J2
	for grub-devel@gnu.org; Sat, 21 Dec 2013 05:37:26 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1VuJvf-0006rk-5V
	for grub-devel@gnu.org; Sat, 21 Dec 2013 05:37:18 -0500
Received: from mail-lb0-x229.google.com ([2a00:1450:4010:c04::229]:46894)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1VuJve-0006rQ-UT
	for grub-devel@gnu.org; Sat, 21 Dec 2013 05:37:07 -0500
Received: by mail-lb0-f169.google.com with SMTP id u14so1566497lbd.0
	for <grub-devel@gnu.org>; Sat, 21 Dec 2013 02:37:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:subject:from:to:date:in-reply-to:references:content-type
	:mime-version:content-transfer-encoding;
	bh=FhcUlDSeVYPFGBrKvSlPRa6qMESz/8WXr6U8QP8B5SQ=;
	b=bfehB7VDBG0SebEr0oR2ru+Q4CeNksyUgg3jpnoeM+iKk0aVIQhc01vErIoWrbOjvg
	aVwJygR9Tv/Y8Q16SmWvQbutOe0bWM9Eh8Mnmc4mqDnltRWSIdnO5YxQkF2qEhFZj9f/
	azLsjI4znpCfUTHUMWFMqPpKIoyEGEPTiHQmHo8JbHpwnDa57NmlEGMmtSW3jfTYY8Ds
	L210r/Z4Ua4ELiXV+sLR82PLBMPDeTBZR+UcwpFABZkCurtTHIj10Kf0c6Qx2y7ZlCj3
	/zTtZnhO6Z+kuNOK0StWKXTY5whcNDUQNDONB3Ye7YKVeQrSiCL7yCqc1+y6JTzpNMtJ
	hJ5Q==
X-Received: by 10.152.238.34 with SMTP id vh2mr780153lac.50.1387622225732;
	Sat, 21 Dec 2013 02:37:05 -0800 (PST)
Received: from [192.168.1.44] (ppp91-76-134-134.pppoe.mtu-net.ru.
	[91.76.134.134])
	by mx.google.com with ESMTPSA id np10sm6760943lbb.7.2013.12.21.02.37.04
	for <grub-devel@gnu.org> (version=SSLv3 cipher=RC4-SHA bits=128/128);
	Sat, 21 Dec 2013 02:37:05 -0800 (PST)
Message-ID: <1387622224.918.3.camel@opensuse.site>
Subject: Re: [PATCH] add --boot-directory option to grub-mkstandalone
From: Andrey Borzenkov <arvidjaar@gmail.com>
To: grub-devel@gnu.org
Date: Sat, 21 Dec 2013 14:37:04 +0400
In-Reply-To: <1387621792.918.2.camel@opensuse.site>
References: <20131213131841.GW5883@riva.ucam.org>
	<1386949254-7733-1-git-send-email-arvidjaar@gmail.com>
	<20131220121616.GA25815@riva.ucam.org>
	<1387621792.918.2.camel@opensuse.site>
Content-Type: text/plain; charset="UTF-8"
X-Mailer: Evolution 3.10.2 
Mime-Version: 1.0
Content-Transfer-Encoding: 8bit
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4010:c04::229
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
X-List-Received-Date: Sat, 21 Dec 2013 10:37:27 -0000

В Сб, 21/12/2013 в 14:29 +0400, Andrey Borzenkov пишет:
> +				xasprintf ("(memdisk)%s", bootdir),

Fixed as well.



