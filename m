Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VlCvl-0003tu-OT
	for mharc-grub-devel@gnu.org; Tue, 26 Nov 2013 02:19:33 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:50209)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <rsb@berentweb.com>) id 1VlCvd-0003oZ-JY
	for grub-devel@gnu.org; Tue, 26 Nov 2013 02:19:32 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <rsb@berentweb.com>) id 1VlCvX-0004Le-2I
	for grub-devel@gnu.org; Tue, 26 Nov 2013 02:19:25 -0500
Received: from mail-qa0-x22b.google.com ([2607:f8b0:400d:c00::22b]:44459)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <rsb@berentweb.com>) id 1VlCvW-0004LX-Tc
	for grub-devel@gnu.org; Tue, 26 Nov 2013 02:19:18 -0500
Received: by mail-qa0-f43.google.com with SMTP id ii20so4053812qab.16
	for <grub-devel@gnu.org>; Mon, 25 Nov 2013 23:19:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=berentweb.com; s=google;
	h=mime-version:reply-to:sender:date:message-id:subject:from:to:cc
	:content-type; bh=s3cYoyBDKLbhF12WLQmxrDsoMqqwh+SMrJIeOGXDZXw=;
	b=WuSyjw6ySEQrp90CFaJlRkS3dpEbzx3nS1WoDmdCq8gDkJ4sruEzb25zdRGhxFEfi5
	TqBlhLV+RW7yF/gQ0WLBs/LA+jeO0IVuP/KNJPqHnoq69JLZx7k4gLm7WH9AwsDIZX/e
	tskRqfCXYMyQdoP/7ilM4Uko8vIuXJ7LkhrUg=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:reply-to:sender:date:message-id
	:subject:from:to:cc:content-type;
	bh=s3cYoyBDKLbhF12WLQmxrDsoMqqwh+SMrJIeOGXDZXw=;
	b=R0a9s9cTtIjUABovaTL+ExBDpAjPQTdg688v8CyKX2DNtNgNvzl/KlEechoW5tk4r1
	RlICS7hiaHm7dVt+YqBZbXtfLc4LTzVU1Q37rHGnqX3zmhGWt6ncJS/01jwnU9CaA86t
	fFAufAIwAXP61vJYmN1O/2ZIR2T60MiEeAYrFm7qkQ7hWUaE0Lf08GJXf/PihVxtSOpC
	poCxXvjTCNXi68/4MJSppcL34hqK7jLKpiA1TYuouNI1jzt8rGOTkSgmcqCxg6VyLdsT
	uIB8X+zKupO9lJW/olS6Fp8TrC76494JYUeceoYwxRJttTLD6TcpcMUYiqQeaL66cxAL
	4WDw==
X-Gm-Message-State: ALoCoQk9+F3HtVLK+HS6jJjo7RPBMrOqp/l9QEr+wKfRsrWR/yUSD5UfKfwMz/sjfq7754jzin8b
MIME-Version: 1.0
X-Received: by 10.49.2.132 with SMTP id 4mr8998348qeu.15.1385450358513; Mon,
	25 Nov 2013 23:19:18 -0800 (PST)
Sender: rsb@berentweb.com
Received: by 10.224.122.19 with HTTP; Mon, 25 Nov 2013 23:19:18 -0800 (PST)
X-Originating-IP: [83.66.220.80]
Date: Tue, 26 Nov 2013 09:19:18 +0200
X-Google-Sender-Auth: 42EFMLcCqXPAywPe5xdeGQ6qshU
Message-ID: <CAPSTsku+3NywSXOArm_=gq8pKY+Jcq6eziWi5oqvzE7gHu-X4Q@mail.gmail.com>
Subject: Re: [PATCH v2] Explicitly check for linking format to use for
	efiemu64 module
From: Beeblebrox <zaphod@berentweb.com>
To: Andrey Borzenkov <arvidjaar@gmail.com>
Content-Type: text/plain; charset=ISO-8859-1
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:400d:c00::22b
Cc: The development of GNU GRUB <grub-devel@gnu.org>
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
X-List-Received-Date: Tue, 26 Nov 2013 07:19:32 -0000

>> Or just update to current trunk, I committed this patch.

Updated to trunk, it all works & gets compiled.
Still have to manually clean out the "docs" references in Makefile however.

Thanks for the swift work.

