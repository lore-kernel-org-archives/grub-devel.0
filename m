Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JATLr-0001xA-Mv
	for mharc-grub-devel@gnu.org; Thu, 03 Jan 2008 11:55:27 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JATLp-0001vf-2k
	for grub-devel@gnu.org; Thu, 03 Jan 2008 11:55:25 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JATLl-0001uA-G8
	for grub-devel@gnu.org; Thu, 03 Jan 2008 11:55:24 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JATLl-0001u2-6d
	for grub-devel@gnu.org; Thu, 03 Jan 2008 11:55:21 -0500
Received: from wa-out-1112.google.com ([209.85.146.176])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <oleg.strikov@gmail.com>) id 1JATLk-00070M-QX
	for grub-devel@gnu.org; Thu, 03 Jan 2008 11:55:21 -0500
Received: by wa-out-1112.google.com with SMTP id k34so9723846wah.10
	for <grub-devel@gnu.org>; Thu, 03 Jan 2008 08:55:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:mime-version:content-type;
	bh=z7IrQY8tMrBBBbFhaslvJHTzF2U5rwqFLyw4a+S5ZDI=;
	b=aMVndNzgAstsgOdl9rO3fxEBdL8k1Q0oPQxo9sIwvBINIKmUhWqHbQ6w39n1gsNBrlK9BjMAsFkNTXBwVfvdIvd8KzY8TIuPootlA8ZvlHXzWh4e4Xe9gm/DpvRmJRfoPbFpDlOYbayRwJ7t9gy+KihFaPB0EaCtAaHRlNCOn7s=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:mime-version:content-type;
	b=ir028z+OcT6cdZuDyWGzNOwkTM+J3+B8FT2ux7ChqeQy7lYf0L4B4KP9ETYBTu3pEtWlOacvmYLQQfiVYekaUCOn71KdhCYIjkN2hLwhp71U3y6gu49RDAqCA/mvQWO/o/nwjxE0h1zTE/1l+eonmRybGvB0tQnFovRa6gvSCHE=
Received: by 10.114.156.1 with SMTP id d1mr8087267wae.120.1199379316874;
	Thu, 03 Jan 2008 08:55:16 -0800 (PST)
Received: by 10.114.255.15 with HTTP; Thu, 3 Jan 2008 08:55:16 -0800 (PST)
Message-ID: <94a0ccbc0801030855i3e66ecb3w55484543429b72e2@mail.gmail.com>
Date: Thu, 3 Jan 2008 16:55:16 +0000
From: "Oleg Strikov" <oleg.strikov@gmail.com>
To: grub-devel@gnu.org
MIME-Version: 1.0
Content-Type: multipart/alternative; 
	boundary="----=_Part_35279_15806954.1199379316870"
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Using UTF-8 in grub2 env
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
X-List-Received-Date: Thu, 03 Jan 2008 16:55:25 -0000

------=_Part_35279_15806954.1199379316870
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

Good day!
Is there any way to grub_printf() UTF-8 string?
I wanna make some i18n output using cyrillic symbols (with L"strings"), but
i get only "?????" :(
Thanks!

------=_Part_35279_15806954.1199379316870
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

Good day!<br>Is there any way to grub_printf() UTF-8 string? <br>I wanna make some i18n output using cyrillic  symbols (with L&quot;strings&quot;), but i get only &quot;?????&quot; :(<br>Thanks!<br>

------=_Part_35279_15806954.1199379316870--


