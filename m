Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1W2kdW-0000p6-EQ
	for mharc-grub-devel@gnu.org; Mon, 13 Jan 2014 11:45:14 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:60461)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1W2kdM-0000hg-E1
	for grub-devel@gnu.org; Mon, 13 Jan 2014 11:45:12 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1W2kdE-0004LA-0Z
	for grub-devel@gnu.org; Mon, 13 Jan 2014 11:45:04 -0500
Received: from mail-lb0-x234.google.com ([2a00:1450:4010:c04::234]:56876)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1W2kdD-0004L2-OP
	for grub-devel@gnu.org; Mon, 13 Jan 2014 11:44:55 -0500
Received: by mail-lb0-f180.google.com with SMTP id n15so1256343lbi.25
	for <grub-devel@gnu.org>; Mon, 13 Jan 2014 08:44:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=date:from:to:cc:subject:message-id:in-reply-to:references
	:mime-version:content-type:content-transfer-encoding;
	bh=B2ykYMrfGIh8n5p+XtW3+GD31yhy6S2Dy1NeHQsptxU=;
	b=MIcilvBsYocB7X7suP2h+dO27gw8OEtpV2ZZKCfARRCBrqameBUZjDz1J4LmvGlw9l
	1W4bqclpKnDbQ55Fvwjoq6AYw5UpP+/6NNIRR01s4eZFDMp50+LmAuAaO4DEEVBYU+xL
	aAg/YFcr4KYkLx/ImEUzoA4CIL4Jrn5qs85jCsCpml+SGAi/33YKibZJ1G0PVw+EprOp
	5XO1VEhhPnvD2WpVCEhtL1sTXpPfs3pFErQenx2y0tYCI7shNDPNLQMuJ/j8hN5EMTbZ
	Wb9eMdo1+tm4S3SJPezkb0mfbzgSLkXLS7wxfMmpjcWfB3IEU9XimR7u0YGvQe/Y45Ky
	5tCw==
X-Received: by 10.152.22.228 with SMTP id h4mr119592laf.71.1389631494631;
	Mon, 13 Jan 2014 08:44:54 -0800 (PST)
Received: from opensuse.site (ppp91-76-163-241.pppoe.mtu-net.ru.
	[91.76.163.241]) by mx.google.com with ESMTPSA id
	bo10sm9977717lbb.16.2014.01.13.08.44.53 for <multiple recipients>
	(version=SSLv3 cipher=RC4-SHA bits=128/128);
	Mon, 13 Jan 2014 08:44:54 -0800 (PST)
Date: Mon, 13 Jan 2014 20:44:53 +0400
From: Andrey Borzenkov <arvidjaar@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: Starfield theme font quality
Message-ID: <20140113204453.1dc008b1@opensuse.site>
In-Reply-To: <20140113154044.GA6665@pavo.local>
References: <20140112172548.2d5ec549@opensuse.site>
	<20140113154044.GA6665@pavo.local>
X-Mailer: Claws Mail 3.9.2 (GTK+ 2.24.22; x86_64-suse-linux-gnu)
Mime-Version: 1.0
Content-Type: text/plain; charset=KOI8-R
Content-Transfer-Encoding: 8bit
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4010:c04::234
Cc: cjns1989@gmail.com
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
X-List-Received-Date: Mon, 13 Jan 2014 16:45:13 -0000

В Mon, 13 Jan 2014 10:40:44 -0500
Chris Jones <cjns1989@gmail.com> пишет:

> On Sun, Jan 12, 2014 at 08:25:48AM EST, Andrey Borzenkov wrote:
> 
> > I was rather shocked when I tried to use starfield theme. Theme itself
> > and menu are very nice but command like and menu editing is near to
> > unusable. See screenshot. Is it some local problem or others see the
> > same?
> 
> Not sure if this helps.. but this looks suspiciously like you are using
> a proportional font in a cell-based display.
> 

That helps a lot. grub looks for DejaVuSans and finds it. Now we also
have DejaVuSansMono and using this one really looks much better. Thank
you!

> Do recent versions of grub support proportional fonts?
> 

Apparently not.

> CJ
> 


