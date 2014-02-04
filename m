Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1WAcNL-0003bN-JD
	for mharc-grub-devel@gnu.org; Tue, 04 Feb 2014 04:33:03 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:60862)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <grrwlf@gmail.com>) id 1WAcNI-0003a4-9s
	for grub-devel@gnu.org; Tue, 04 Feb 2014 04:33:01 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <grrwlf@gmail.com>) id 1WAcNH-0008NE-Hw
	for grub-devel@gnu.org; Tue, 04 Feb 2014 04:33:00 -0500
Received: from mail-qa0-x230.google.com ([2607:f8b0:400d:c00::230]:44915)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <grrwlf@gmail.com>) id 1WAcNH-0008N9-Cw
	for grub-devel@gnu.org; Tue, 04 Feb 2014 04:32:59 -0500
Received: by mail-qa0-f48.google.com with SMTP id f11so11751815qae.7
	for <grub-devel@gnu.org>; Tue, 04 Feb 2014 01:32:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:date:message-id:subject:from:to:content-type;
	bh=PDYwDxk92XBTCONqrGWAkPuXhBh0H3sM6IoMcY0pWYI=;
	b=VN1IZB3SFCOCL0Qr4ZuWYbs2CGiV41MATs9VZyn3Mx2bTjyfsW6f9AHqlJqGqUk9Jw
	5mUbLp75Z/O3Mtiit1pS7xcZVef0C5oxzoKX2I+bi/Xwzk1RaWUrwtmDCPYTh4KnSvLG
	9CuOtkqbqH83w0QM3b7RGOfxhwW5SH4/ncHBHrFN5ZxDU8jAjsDoG7NC7tW03XXLzFV5
	GfBkPDAZhmV0qXJsmaeimH6qSyRBGHNxo5LBxqILpJl23i1sgKs7GPBnJUU2sgfsrj5p
	x55ddTh8QwnVKmRtEMTeDnEoCgPIy54wSDPD1loC9nm8cXMsGsxStMMRZaSll4mbKH3b
	QEmQ==
MIME-Version: 1.0
X-Received: by 10.140.48.104 with SMTP id n95mr60291257qga.90.1391506378819;
	Tue, 04 Feb 2014 01:32:58 -0800 (PST)
Received: by 10.96.114.133 with HTTP; Tue, 4 Feb 2014 01:32:58 -0800 (PST)
Date: Tue, 4 Feb 2014 13:32:58 +0400
Message-ID: <CAMOkk_YpQ6rZrjcvko-zmk=2DvHeDZgU09urg_3-TonnTRtotQ@mail.gmail.com>
Subject: Storing grubenv in nvram
From: Sergey Mironov <grrwlf@gmail.com>
To: grub-devel@gnu.org
Content-Type: text/plain; charset=ISO-8859-1
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:400d:c00::230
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
X-List-Received-Date: Tue, 04 Feb 2014 09:33:01 -0000

Hello, list!

I want to write a grub.conf which would allow me to keep a
crash-detection/fallback logic. In order to implement it, I need to
keep a state, so load_env and save_env are my friends. Unfortunately,
the storage I am using  is unreliable and I don't want to store the
bootloader's state in the filesystem. I am thinking about storing it
in the nvram. AFAIK, mainstream grub doesn't support accessing nvram
at the moment. But are there any forks which do support it? If no,
could you please point me to examples of accessing X86-64 nvram chips
in other projects (I am not afraid of doing some coding) ?

Thanks in advance,
Sergey

