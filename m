Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1PMnqN-0002uw-0q
	for mharc-grub-devel@gnu.org; Sun, 28 Nov 2010 15:27:31 -0500
Received: from [140.186.70.92] (port=42160 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1PMnqK-0002uW-EJ
	for grub-devel@gnu.org; Sun, 28 Nov 2010 15:27:29 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <jordan.uggla@gmail.com>) id 1PMnqJ-0000AB-Er
	for grub-devel@gnu.org; Sun, 28 Nov 2010 15:27:28 -0500
Received: from mail-qy0-f169.google.com ([209.85.216.169]:54959)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <jordan.uggla@gmail.com>) id 1PMnqJ-0000A4-Az
	for grub-devel@gnu.org; Sun, 28 Nov 2010 15:27:27 -0500
Received: by qyk7 with SMTP id 7so774996qyk.0
	for <grub-devel@gnu.org>; Sun, 28 Nov 2010 12:27:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:mime-version:received:in-reply-to
	:references:from:date:message-id:subject:to:content-type;
	bh=7pR5Vt1pGtn0rbVQOOezDnRvadv0JUGLhlprJl88V9Y=;
	b=eMAY4kWy/wsPon6AaYMYsE3+wQuQ0krtdNN15c1OhJ/6s8NkflKZYgchGP1XHASPy3
	XiQp7xDnEKJYdRd9vfTybYaW7OXDnqPAHY/QrlrDcXLA9KIWUixdMab8rkxszRLN/yzs
	1pPeO8TLojEWQpuFPCCueYtU6Cx2N6PEC9dxg=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to
	:content-type;
	b=BfRrnNQez7Pv49KRQF4tkcBDoHy0oyaTUWZO5puO/FTiuYwVjQADnH5tK3J9/Zyyq9
	Qo/jcDdRd4i0S6bKz4TTQYER+jWPXCtW0+4OdJR0JwQKHK8iUFETH3DMp1v/KUNX8n8m
	/3sKVuqo+ZpNSXlVOycs2tGA4PdFa4v4M/yw4=
Received: by 10.229.191.75 with SMTP id dl11mr4022664qcb.248.1290976044253;
	Sun, 28 Nov 2010 12:27:24 -0800 (PST)
MIME-Version: 1.0
Received: by 10.220.159.144 with HTTP; Sun, 28 Nov 2010 12:27:04 -0800 (PST)
In-Reply-To: <926068.28819.qm@web114708.mail.gq1.yahoo.com>
References: <926068.28819.qm@web114708.mail.gq1.yahoo.com>
From: Jordan Uggla <jordan.uggla@gmail.com>
Date: Sun, 28 Nov 2010 12:27:04 -0800
Message-ID: <AANLkTinPBd+9AehzErSaT2GjpisgMpJpRXVV8Y_OLhLT@mail.gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Grub2 Feature Request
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
X-List-Received-Date: Sun, 28 Nov 2010 20:27:29 -0000

On Fri, Nov 26, 2010 at 12:20 PM, Dan M <imwithid@yahoo.com> wrote:
>
> Support for USB devices even though BIOS does not support boot from USB.

Such support already exists: http://grub.enbug.org/USBSupport

-- 
Jordan Uggla (Jordan_U on irc.freenode.net)

