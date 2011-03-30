Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Q4jnG-0003ky-Lx
	for mharc-grub-devel@gnu.org; Tue, 29 Mar 2011 21:01:54 -0400
Received: from [140.186.70.92] (port=40609 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Q4jnA-0003hJ-C3
	for grub-devel@gnu.org; Tue, 29 Mar 2011 21:01:53 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <jordan.uggla@gmail.com>) id 1Q4jme-0000un-5V
	for grub-devel@gnu.org; Tue, 29 Mar 2011 21:01:17 -0400
Received: from mail-vx0-f169.google.com ([209.85.220.169]:57491)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <jordan.uggla@gmail.com>) id 1Q4jme-0000uj-1h
	for grub-devel@gnu.org; Tue, 29 Mar 2011 21:01:16 -0400
Received: by vxk20 with SMTP id 20so830706vxk.0
	for <grub-devel@gnu.org>; Tue, 29 Mar 2011 18:01:15 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:in-reply-to:references:from:date
	:message-id:subject:to:cc:content-type;
	bh=S83cU04tUrJqRCogtg7+EQ+Yg+VIqTf3Z297/MCtvPc=;
	b=WboAsRvWkzjvUKwTfSpMrU+D++kEONDQVGtbO+mzNzxLTLLsdX6VDABZ0JkF3hoB3F
	LTRMHnNVZBlGCr04G8/XGRrHFbes/UVO8LtIaoCAW6xsV81AURrBMsh9SfZGuXzS2lGb
	gRYk0K9c6HJxZ29E1uhjVre3eX2ufw+KnSTSc=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to
	:cc:content-type;
	b=xESESCpJLZT0WBt9QQuH8aUZrXbuW9qb8pjOlG+XVOtdp7P4UsHSieBckT2ij7f5wB
	JgO48YJm4WAqoTEvp0sOLIpL9p0IuZLMphS1Jnr6yAj+b7e27wvTCHuqCtX3xkeSoR4I
	6OhFL38JJ4YDAD9/yQhzU8+BWJO0c1TCmYSI4=
Received: by 10.52.92.38 with SMTP id cj6mr637287vdb.254.1301446875130; Tue,
	29 Mar 2011 18:01:15 -0700 (PDT)
MIME-Version: 1.0
Received: by 10.52.164.161 with HTTP; Tue, 29 Mar 2011 18:00:55 -0700 (PDT)
In-Reply-To: <152220.20849.qm@web63503.mail.re1.yahoo.com>
References: <4D913069.4040300@gmail.com>
	<152220.20849.qm@web63503.mail.re1.yahoo.com>
From: Jordan Uggla <jordan.uggla@gmail.com>
Date: Tue, 29 Mar 2011 18:00:55 -0700
Message-ID: <AANLkTinjY+y-xtZYT5y_6JMg_bQWmYo+rom0nHKfB_a6@mail.gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 209.85.220.169
Cc: Gus Zernial <gus_zernial@yahoo.com>
Subject: Re: Out of Memory Error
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
X-List-Received-Date: Wed, 30 Mar 2011 01:01:53 -0000

2011/3/29 Gus Zernial <gus_zernial@yahoo.com>:
> Thanks for your reply. First of all, the error is "Out of disk", not
> "Out of memory", my bad

"Out of disk" is a very different error from "Out of memory". "Out of
disk" means that you have a buggy BIOS which can't handle large drives
properly. To work around this create a small /boot/ partition near the
beginning of the drive.

-- 
Jordan Uggla (Jordan_U on irc.freenode.net)

