Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1WrTgS-0006Vs-W3
	for mharc-grub-devel@gnu.org; Mon, 02 Jun 2014 10:57:56 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:45016)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1WrTgI-0006F7-VQ
	for grub-devel@gnu.org; Mon, 02 Jun 2014 10:57:55 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1WrTg9-0000CG-RU
	for grub-devel@gnu.org; Mon, 02 Jun 2014 10:57:46 -0400
Received: from mail-la0-x22a.google.com ([2a00:1450:4010:c03::22a]:58442)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1WrTg9-0000C9-Kk
	for grub-devel@gnu.org; Mon, 02 Jun 2014 10:57:37 -0400
Received: by mail-la0-f42.google.com with SMTP id el20so2667766lab.1
	for <grub-devel@gnu.org>; Mon, 02 Jun 2014 07:57:36 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=date:from:to:cc:subject:message-id:in-reply-to:references
	:mime-version:content-type:content-transfer-encoding;
	bh=teOCBlc4yVX2Qw3QiQELN55gWth4SnMj89+977HhCYw=;
	b=vw26jAjYwO4FzY9FNlfdq2vlg/KepT3LSkAce6V4ZzM6XTGDG0pKiZUtYywPHv2QjM
	TPzjgiUhXMf4w/B8pIbk5m/CzyLLhZGO0M4l2iUVHPui40HrX+i9BU0haxKrXonpkUsg
	F5y5drWBY/M6TwVYAAAp7/LSd8IT3mX8AgJWV9fmMhg6lDs/QdpKv9AEZC5vtT43s8Fw
	WWgIeXb9WgIepQu3G42Z5Qx/KzFKa1iy9FDTjyLwWMy8uuSsOHbWgaSuFMwwkSf8n8Fe
	3ldw6V44B0LQznYxlufKDfh84Wupexj1bk2wc1VrICCVPkAncIw0myKcgKPq08aiSMbT
	hWTw==
X-Received: by 10.112.35.136 with SMTP id h8mr27969763lbj.8.1401721056422;
	Mon, 02 Jun 2014 07:57:36 -0700 (PDT)
Received: from opensuse.site (ppp37-190-15-130.pppoe.spdop.ru. [37.190.15.130])
	by mx.google.com with ESMTPSA id k1sm13118331lbb.9.2014.06.02.07.57.35
	for <multiple recipients>
	(version=SSLv3 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Mon, 02 Jun 2014 07:57:35 -0700 (PDT)
Date: Mon, 2 Jun 2014 18:57:34 +0400
From: Andrey Borzenkov <arvidjaar@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: A few questions about GRUB 2
Message-ID: <20140602185734.1309bc27@opensuse.site>
In-Reply-To: <CAH-HCWXyd2+FEU5rJm9pwrsYYO=ULsGt9=_Twa4Uqry6W9W5NQ@mail.gmail.com>
References: <CAH-HCWXyd2+FEU5rJm9pwrsYYO=ULsGt9=_Twa4Uqry6W9W5NQ@mail.gmail.com>
X-Mailer: Claws Mail 3.9.2 (GTK+ 2.24.22; x86_64-suse-linux-gnu)
Mime-Version: 1.0
Content-Type: text/plain; charset=KOI8-R
Content-Transfer-Encoding: 8bit
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4010:c03::22a
Cc: samjnaa@gmail.com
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
X-List-Received-Date: Mon, 02 Jun 2014 14:57:56 -0000

В Tue, 6 May 2014 21:28:31 +0530
Shriramana Sharma <samjnaa@gmail.com> пишет:

>> 
> With the GRUB 2 coming with Kubuntu Trusty, I observe that
> menu_color_* only apply to the primary menu and not to the secondary
> menu, where only color_* are applied.
> 
> 3) Is this behaviour intentional? Calling it "menu_*" seems to
> indicate that the colors should apply to menu entries in general. The
> info page nodes on menu_color_* also refer to only menu entries in
> general.
> 

You need to export variables to make then available in submenus.
Unfortunately rules are not clear documented. I'm not sure also whether
this is intentional.

> 4) Is there a case *outside* the primary and any secondary menus (i.e.
> in GRUB commandline or otherwise) where the color_highlight would be
> meaningful?
> 

I think some commands use highlight colors so they are useful in
terminal without menu, yes.

