Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1E4J4d-00039g-LA
	for mharc-grub-devel@gnu.org; Sun, 14 Aug 2005 10:02:51 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1E4J4Y-00035z-MH
	for grub-devel@gnu.org; Sun, 14 Aug 2005 10:02:47 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1E4J4W-00034V-8H
	for grub-devel@gnu.org; Sun, 14 Aug 2005 10:02:45 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1E4J4W-00034S-4t
	for grub-devel@gnu.org; Sun, 14 Aug 2005 10:02:44 -0400
Received: from [64.233.170.200] (helo=rproxy.gmail.com)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1E4JAv-00081T-Ac
	for grub-devel@gnu.org; Sun, 14 Aug 2005 10:09:21 -0400
Received: by rproxy.gmail.com with SMTP id y7so680378rne
	for <grub-devel@gnu.org>; Sun, 14 Aug 2005 06:53:47 -0700 (PDT)
DomainKey-Signature: a=rsa-sha1; q=dns; c=nofws; s=beta; d=gmail.com;
	h=received:message-id:disposition-notification-to:date:from:user-agent:x-accept-language:mime-version:to:subject:references:in-reply-to:content-type:content-transfer-encoding;
	b=HT/sgQwvAm3yiL3i0JBY+d0B0HtYawb79ecpS+bkwDdl5WFMMclkbUFqcOxMw6/0viHwhLs0ItG8Bjzws1wGsoE+2V3+J1ShGE5+DpTRweb4r+0MyoAUNPe2ZWyBCel8JiaeVrxsYLiaXZE465DHofma2gSPgUo55NXyRtC+pag=
Received: by 10.38.97.60 with SMTP id u60mr1661886rnb;
	Sun, 14 Aug 2005 06:53:47 -0700 (PDT)
Received: from ?192.168.1.100? ([83.76.3.140])
	by mx.gmail.com with ESMTP id k23sm1020959rnb.2005.08.14.06.53.45;
	Sun, 14 Aug 2005 06:53:47 -0700 (PDT)
Message-ID: <42FF4CE4.50404@gmail.com>
Date: Sun, 14 Aug 2005 15:53:40 +0200
From: Vladimir Serbinenko <phcoder@gmail.com>
User-Agent: Mozilla Thunderbird 1.0.2-1.3.2 (X11/20050324)
X-Accept-Language: en-us, en
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <42FF0C53.1070601@gmail.com>
	<20050814132946.GB27055@pell.home.ka8zrt.com>
In-Reply-To: <20050814132946.GB27055@pell.home.ka8zrt.com>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Subject: Re: [DISCUSSION] Scripts and menus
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
X-List-Received-Date: Sun, 14 Aug 2005 14:02:49 -0000

Douglas Wade Needham wrote:

>The problem with your idea is that it at least appears to be too
>Linux-centric, and forgets entirely about other operating systems,
>invalidating the "unified" part of the GRUB name.  And I get fed up
>when on my machine which as FC3 has one of the OSes (along with NetBSD
>and several others), up2date ignores the fact that FC3 **is not** the
>default.
>  
>
Why linux centric? Scripting is an universal thing. If you speak
about

for x in /boot/vmlinuz-*; [...]
it was just an example.

"Menu modules" are also general thing. Lilo-like menu was also an example
but it could also be used with other OS that linux (other loaders can
also check for additional commands).
About menu-entry syntax - I see nothing linux-centric

Or don't I understand something?

                                                                        
      Vladimir


