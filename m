Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OjapH-000347-TS
	for mharc-grub-devel@gnu.org; Thu, 12 Aug 2010 12:40:20 -0400
Received: from [140.186.70.92] (port=54132 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OjapF-00033r-Ru
	for grub-devel@gnu.org; Thu, 12 Aug 2010 12:40:18 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <rmh.aybabtu@gmail.com>) id 1OjapE-0008PD-Pr
	for grub-devel@gnu.org; Thu, 12 Aug 2010 12:40:17 -0400
Received: from mail-ey0-f169.google.com ([209.85.215.169]:56231)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <rmh.aybabtu@gmail.com>) id 1OjapE-0008P8-Hp
	for grub-devel@gnu.org; Thu, 12 Aug 2010 12:40:16 -0400
Received: by eyg24 with SMTP id 24so849727eyg.0
	for <grub-devel@gnu.org>; Thu, 12 Aug 2010 09:40:15 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:sender:received
	:in-reply-to:references:date:x-google-sender-auth:message-id:subject
	:from:to:content-type;
	bh=OyedtIt+Pco96XHN6sVVFZ5/7+p3wOZuF2iE01cJ0Js=;
	b=n0nfip9f7ooq7/BnNKXHUvuZBg+F5u6/c0G8EZ73krVaPCbjMef+jmhW/p4uAQqH7c
	htvyojTCYl6aYdZDopU6xFVba8o7pH3HGSm8occ6wObi48wgTtth/z1sQ4MEEc3kQp7s
	VLx/eSHPkuUWLzoF5AiJcBZAJGFJIjCWYe2rI=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:sender:in-reply-to:references:date
	:x-google-sender-auth:message-id:subject:from:to:content-type;
	b=LtqZhqUcgGaA1yVXO4UbscJ7zftcrHSeUnjYVyaJOLwwGWEzm0PT2MHuiSP1tlB4tv
	dLNs/rGvAUY+LOs8YBCo0MAekP/wWxX4IzDGSbNzWUx5kxzu7NDu4G5Bqqc68YRXvwyR
	IYLirLYcixMIdRiOUzDJ+xcm6Lnw7LqLLIWsU=
MIME-Version: 1.0
Received: by 10.216.238.37 with SMTP id z37mr6909947weq.26.1281631215670; Thu,
	12 Aug 2010 09:40:15 -0700 (PDT)
Sender: rmh.aybabtu@gmail.com
Received: by 10.216.181.4 with HTTP; Thu, 12 Aug 2010 09:40:15 -0700 (PDT)
In-Reply-To: <alpine.DEB.2.00.1008101054280.2956@brickies>
References: <alpine.DEB.2.00.1008101054280.2956@brickies>
Date: Thu, 12 Aug 2010 18:40:15 +0200
X-Google-Sender-Auth: PKkV7Zc8ter0YrsKCff0Mzj319M
Message-ID: <AANLkTikUyq7koWJK5tSDGOUt5qqgpk3b=cf_p10jog_b@mail.gmail.com>
From: Robert Millan <rmh@gnu.org>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] add grub-mbchk utility to grub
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
X-List-Received-Date: Thu, 12 Aug 2010 16:40:19 -0000

Btw I think this is not true anymore:

+      /* This is a GRUB-specific limitation.  */
+      if (mbh->load_addr < 0x100000)
+	{
+	  fprintf (stderr,
+		   "%s: Cannot be loaded at less than 1MB by GRUB"
+		   " (0x%x).\n",
+		   filename, mbh->load_addr);
+	  return 0;
+	}

-- 
Robert Millan

