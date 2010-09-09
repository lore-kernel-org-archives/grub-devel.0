Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Otg1V-0005UQ-QQ
	for mharc-grub-devel@gnu.org; Thu, 09 Sep 2010 08:14:37 -0400
Received: from [140.186.70.92] (port=60627 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Otg1S-0005S9-CC
	for grub-devel@gnu.org; Thu, 09 Sep 2010 08:14:35 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <rmh.aybabtu@gmail.com>) id 1Otg1R-0000zx-88
	for grub-devel@gnu.org; Thu, 09 Sep 2010 08:14:34 -0400
Received: from mail-iw0-f169.google.com ([209.85.214.169]:40509)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <rmh.aybabtu@gmail.com>) id 1Otg1R-0000zq-5J
	for grub-devel@gnu.org; Thu, 09 Sep 2010 08:14:33 -0400
Received: by iwn33 with SMTP id 33so1584566iwn.0
	for <grub-devel@gnu.org>; Thu, 09 Sep 2010 05:14:32 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:sender:received
	:in-reply-to:references:date:x-google-sender-auth:message-id:subject
	:from:to:content-type;
	bh=2/VyWsDC26eWOq14YWD7s6g+crKH2sQNbBRGS7NUX5s=;
	b=agVBefFeG31lEd2WzOxDArs7qxVcd6wqEkQ18OvG+jlzMljEDjTU2E+EwhKuLsktas
	2clJQLiab+Thgkiy7TB2aSJBHChZVV3nqm3je+McMOWMBOnvqRfRQXc0Z7cCEw/xEGJH
	r3Tv6Mzzwj5s85R2JNJRtmBQRuv+YcAsZx0l4=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:sender:in-reply-to:references:date
	:x-google-sender-auth:message-id:subject:from:to:content-type;
	b=QgROBeTy3MRCsLVwtDhBBOPzUR0iUeU+Bf7ap9obyEdAttVyWXoqHYmo3yYzzqQcJo
	0qjWb/GNe/HcROXCLPJ7+mOroDUHXQ4t4nVJBAqTo5ASckVPSPiZ9mRA9d1e8MtQVu72
	h9wjkaDIc6ZgLWjKBNIE87/xxoUQ4Uk0d1PdQ=
MIME-Version: 1.0
Received: by 10.231.36.134 with SMTP id t6mr488448ibd.128.1284034471786; Thu,
	09 Sep 2010 05:14:31 -0700 (PDT)
Sender: rmh.aybabtu@gmail.com
Received: by 10.231.181.86 with HTTP; Thu, 9 Sep 2010 05:14:31 -0700 (PDT)
In-Reply-To: <239CEBDEE83EB949A48B6DB812AA19F60162E317@ex2.zuv.uni-muenchen.de>
References: <20100908194631.2a34ef7d@gmail.com>
	<239CEBDEE83EB949A48B6DB812AA19F60162E317@ex2.zuv.uni-muenchen.de>
Date: Thu, 9 Sep 2010 14:14:31 +0200
X-Google-Sender-Auth: G9TpfG2XvWqcoFL4wQnVO0vxyOc
Message-ID: <AANLkTi=px_gZgY-o3NVBNwj7UEKuNEFtrMT5Jud9+tno@mail.gmail.com>
From: Robert Millan <rmh@gnu.org>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: future of grub commands setup and install ?
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 09 Sep 2010 12:14:36 -0000

2010/9/9, Treutwein Bernhard <Bernhard.Treutwein@verwaltung.uni-muenchen.de>:
> according to the wiki the commands install & setup are "unecessary".
>
> I do consider setup (which itself uses install) as "desirable" at least.

GRUB lacks filesystem write support (intentionally).  Therefore, installing
GRUB from GRUB is not possible.  Given that setup command can only
perform part of this, it is unrealistic to pretend setup command is useful.
This is why it was removed.

-- 
Robert Millan

