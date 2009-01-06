Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LKCom-0002XW-Do
	for mharc-grub-devel@gnu.org; Tue, 06 Jan 2009 09:22:04 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LKCok-0002Vz-DL
	for grub-devel@gnu.org; Tue, 06 Jan 2009 09:22:02 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LKCoi-0002V6-Mk
	for grub-devel@gnu.org; Tue, 06 Jan 2009 09:22:02 -0500
Received: from [199.232.76.173] (port=57305 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LKCoi-0002V0-Ev
	for grub-devel@gnu.org; Tue, 06 Jan 2009 09:22:00 -0500
Received: from wa-out-1112.google.com ([209.85.146.178]:32605)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1LKCoi-0007Vi-7O
	for grub-devel@gnu.org; Tue, 06 Jan 2009 09:22:00 -0500
Received: by wa-out-1112.google.com with SMTP id j32so4548405waf.26
	for <grub-devel@gnu.org>; Tue, 06 Jan 2009 06:21:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:in-reply-to:mime-version:content-type
	:content-transfer-encoding:content-disposition:references;
	bh=WRjO7AbMClHX+yUBSRN06O9ZtAs7WneVqxrVVFT0gGo=;
	b=bFlzklM6DFk54TQW/sZpNt6ID8A2iodUuMCWfrldE3wGwvEWRxAJIX4KwENj3hXGtE
	QlIWMLsnog7CXvPZKqPAaitRdLjxfCcJyci47kIwZ3xoUSY4nMbw7nsHJX63nsWDMPaV
	ToJ/sXuDnFoqpVxkfayyOXiiucqhjlhlSwJRQ=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version
	:content-type:content-transfer-encoding:content-disposition
	:references;
	b=KyqQ+D1gLPa+iZ37MHCV52nPnfJtUcPbJyX7qyyeOOT+1vqqyvo9vdMbcwqXWkOAIp
	wCWZad8YJpb87u5afTY5Vg0JjJQE594j7OgvkBKyuvqpwzEct0mjoU5zLwyFY9pp7nbp
	8+obpSJC6ce1FgSsm16X3ralCaerAp/3l66Wo=
Received: by 10.115.106.18 with SMTP id i18mr14533528wam.213.1231251718648;
	Tue, 06 Jan 2009 06:21:58 -0800 (PST)
Received: by 10.114.13.4 with HTTP; Tue, 6 Jan 2009 06:21:57 -0800 (PST)
Message-ID: <ca0f59980901060621n42fb8900v1b8bd3fb35e7e8e7@mail.gmail.com>
Date: Tue, 6 Jan 2009 22:21:57 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <49636827.8050303@nic.fi>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline
References: <ca0f59980901060607w1a2bfbei4b4951ad594b57ad@mail.gmail.com>
	<49636827.8050303@nic.fi>
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] Converter for the new font engine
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
X-List-Received-Date: Tue, 06 Jan 2009 14:22:02 -0000

On Tue, Jan 6, 2009 at 10:18 PM, Vesa J=E4=E4skel=E4inen <chaac@nic.fi> wro=
te:
> Perhaps --range=3D0x1234-0x2345 ? (and allowing multiple of those)

Yeah, looks good.

> Btw. what does --no-bitmap do here?

Some outline font contain bitmap strike as well, this option tell
freetype to ignore bitmap font when outline font exists.

--=20
Bean


