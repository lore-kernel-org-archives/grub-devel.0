Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1N7WaO-0003jG-7R
	for mharc-grub-devel@gnu.org; Mon, 09 Nov 2009 10:55:20 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1N7WaM-0003iv-Ok
	for grub-devel@gnu.org; Mon, 09 Nov 2009 10:55:18 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1N7WaI-0003iB-8d
	for grub-devel@gnu.org; Mon, 09 Nov 2009 10:55:18 -0500
Received: from [199.232.76.173] (port=45246 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1N7WaI-0003i8-3G
	for grub-devel@gnu.org; Mon, 09 Nov 2009 10:55:14 -0500
Received: from mail-pw0-f47.google.com ([209.85.160.47]:64805)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1N7WaH-0005bT-A2
	for grub-devel@gnu.org; Mon, 09 Nov 2009 10:55:13 -0500
Received: by pwi9 with SMTP id 9so304111pwi.26
	for <grub-devel@gnu.org>; Mon, 09 Nov 2009 07:55:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type;
	bh=IP7RJImuVJfcPcWzcUBQ9elwZrM2rIdCe1UPiLWRZrA=;
	b=YvUNUtfUPwv4+nWzDegBPV/IY262vqfB0eExsjZ3ZpV0gG0NSq/YU984AOY+XYLeJ/
	DicHaYgccQsBs01DhHtLhItInhPIYNS8g2yTZ3GiNaVGh3m3bw5HxLi6wQXGuEi0IQE9
	jcDJrMdNEXF/ny1guDDJzBSuVX/P9li9h2Weo=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=SLIETnwyXjAQ6XFNRjxGwMDp4mJ+aDZPWOtughucGi3XpQpcVECcQbtygfkOYRhJQp
	f9Kfc1q4utRkUBlCHWsgPc3cLkN/Gx6oOysD+5/ysJERYjwN6qu7vMu6+E+WlbK159mP
	WhDGGdgNwYyz0re5+y/BXF1ia67tLD0z+2hsk=
MIME-Version: 1.0
Received: by 10.140.161.14 with SMTP id j14mr454914rve.246.1257782112085; Mon, 
	09 Nov 2009 07:55:12 -0800 (PST)
In-Reply-To: <ca0f59980911010916t619f4f5agf53e55751b1bde29@mail.gmail.com>
References: <ca0f59980909161355h35df69a8ra32ccc3b4b06a41f@mail.gmail.com>
	<ca0f59980910281329v336841e4oe96954b7368737d7@mail.gmail.com>
	<4AE8B3B3.7090103@gmail.com>
	<ca0f59980910282024m63c4fc14na8c2e6f19d7b1aa6@mail.gmail.com>
	<4AE95BEC.4040102@gmail.com>
	<ca0f59980910290225g7dbbdea6id71b458db4b61bc2@mail.gmail.com>
	<4AE96168.8070605@gmail.com>
	<ca0f59980910290252w3767e00bm96f50cb1766038c4@mail.gmail.com>
	<ca0f59980910300507w8f92b21r5f462099c85f936@mail.gmail.com>
	<ca0f59980911010916t619f4f5agf53e55751b1bde29@mail.gmail.com>
Date: Mon, 9 Nov 2009 23:55:11 +0800
Message-ID: <ca0f59980911090755u7b60d2fft95516b8ab5a53502@mail.gmail.com>
From: Bean <bean123ch@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [GITGRUB] New menu interface (implementation)
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 09 Nov 2009 15:55:18 -0000

Hi,

Update:

Sync with upstream r1810, also fix a few compile error of grub-mkisofs
in mingw and ubuntu karmic.

-- 
Bean

My repository: https://launchpad.net/burg
Document: https://help.ubuntu.com/community/Burg


