Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OD7B1-0000Nf-RK
	for mharc-grub-devel@gnu.org; Fri, 14 May 2010 22:32:31 -0400
Received: from [140.186.70.92] (port=46436 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OD7Ay-0000Mm-TR
	for grub-devel@gnu.org; Fri, 14 May 2010 22:32:29 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <bvk.groups@gmail.com>) id 1OD7At-0003g8-Q7
	for grub-devel@gnu.org; Fri, 14 May 2010 22:32:28 -0400
Received: from mail-vw0-f41.google.com ([209.85.212.41]:51900)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <bvk.groups@gmail.com>) id 1OD7At-0003g1-NO
	for grub-devel@gnu.org; Fri, 14 May 2010 22:32:23 -0400
Received: by vws7 with SMTP id 7so1162638vws.0
	for <grub-devel@gnu.org>; Fri, 14 May 2010 19:32:22 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:received:in-reply-to
	:references:date:message-id:subject:from:to:content-type;
	bh=XlbM0O4zsOoxAT/4BULkcoalzMwiebJUqVwPL9VvC5A=;
	b=HWWeH/x/ToITZ0APsTWMlpnNuUhu0zB/EhEPlUZhYL/dO2lvv5iBSg5mj9a80dvMcs
	rb3Tw5Vv4YPyHGTHHjWH0/GnPojtUQumLXlkylECcAJ05vCfYEdJmjRAIP1GNYJFk/Wv
	wSnA6e+eIcucXxMs9A2eN95pwWcoPtkl0R6zI=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=RbPQJDR6S3jUPSQHTt1p7d3xGS/6rXGOr0zptSHXcQNPC6EtuGJ12voJkqD9iOfe+Z
	mgBEI3abJWz4yawQjc7nW/Bdq3UQWpjiD5eNn8xhNLzNz6ISNlWkc+ONuscPzvDxwJB4
	8/Mk+TOwY7pTv4kyZQJLPP9s+pO/50UZJA6wE=
MIME-Version: 1.0
Received: by 10.220.62.134 with SMTP id x6mr1005207vch.188.1273890742182; Fri, 
	14 May 2010 19:32:22 -0700 (PDT)
Received: by 10.220.81.132 with HTTP; Fri, 14 May 2010 19:32:22 -0700 (PDT)
In-Reply-To: <AANLkTilXGzpim5IoA4zEsVH9BkTXw9ABllDOARPn5DAh@mail.gmail.com>
References: <AANLkTilXGzpim5IoA4zEsVH9BkTXw9ABllDOARPn5DAh@mail.gmail.com>
Date: Sat, 15 May 2010 08:02:22 +0530
Message-ID: <AANLkTimE2LigB9CGerONiqCWgF3yVpzQD0u-ZiQ53q3O@mail.gmail.com>
From: BVK Chaitanya <bvk.groups@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: grub2 back to lilo ?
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
X-List-Received-Date: Sat, 15 May 2010 02:32:30 -0000

I tend to agree.  IIRC, with grub-legacy (on debian), we could simply
add any user customizations at the end of the menu.lst (after auto
generated list markers) which would remain there even after
update-grub operations.  Thus user had an easier way to add his
customizations (without even need to run update-grub).

With GRUB2 that simplicity is not there anymore.  User has to add his
customizations in two places, /etc/grub.d/40_custom and
/etc/default/grub  Also, he has to run update-grub after any changes.
IMO we need to fix this usecase ASAP.



-- 
bvk.chaitanya

