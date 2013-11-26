Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VlCzE-0004Yn-II
	for mharc-grub-devel@gnu.org; Tue, 26 Nov 2013 02:23:08 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:50765)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <rsb@berentweb.com>) id 1VlCz6-0004YE-3I
	for grub-devel@gnu.org; Tue, 26 Nov 2013 02:23:06 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <rsb@berentweb.com>) id 1VlCyz-0005Bc-GI
	for grub-devel@gnu.org; Tue, 26 Nov 2013 02:23:00 -0500
Received: from mail-qe0-x22e.google.com ([2607:f8b0:400d:c02::22e]:57034)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <rsb@berentweb.com>) id 1VlCyz-0005BY-Bq
	for grub-devel@gnu.org; Tue, 26 Nov 2013 02:22:53 -0500
Received: by mail-qe0-f46.google.com with SMTP id a11so5131037qen.19
	for <grub-devel@gnu.org>; Mon, 25 Nov 2013 23:22:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=berentweb.com; s=google;
	h=mime-version:reply-to:sender:in-reply-to:references:date:message-id
	:subject:from:to:content-type;
	bh=UY8RQCpmEKuuQmEEc+m7kzNKwFnasoAZCcRiP9xLLKU=;
	b=Ni07rZYiQoNut9UqU//ggAo6rGlM1oV07niJdtGytIFe9qAw9sFzvbYQwC8WCvHBl9
	8Five0M1wiLqTo1Nkl+8DZpi6rffJ2BCiiZc+pbIcounj1uszkm5LAn2DBdgzLoupQXH
	3HXP7qs9p9S8yxCH1wtNeAm842d2lPyrQaiBE=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:reply-to:sender:in-reply-to
	:references:date:message-id:subject:from:to:content-type;
	bh=UY8RQCpmEKuuQmEEc+m7kzNKwFnasoAZCcRiP9xLLKU=;
	b=ZZsg+0gq/hrWcnuhKKF+Lp43LhqXAjrWJRKPLGy8QuqKUC9UPVYIZ3+tgsAeVqcDRu
	dCjm73Etiva6k7BgQ0UscsXNOMq0yVY0EDb3qwlQUV7YuoENG9zo/zJ8dMMpGF+SQEdr
	11OlJEmtSv8lU1/++yqD+6bWyNuDXQiqrgED2pBUtxOo/C+fl1qjL88p5WXKLO42dNqJ
	j/4dPc9Iqh5fvx2jywCDLBpBmUc63JPRdhzVcQU8txV41fUtya4vUbEvjajwfcRPeBbS
	D44LRjXPlRYZDdPG3I0BOZ8bNlIxTa61pYG5OaDjkD2Q5BwwsMYxe7Hz7a3KixProQFu
	EW5Q==
X-Gm-Message-State: ALoCoQmeoQbWSY4N/GmZmQfLSMG5HAU1Hx/ioll4ML9Wj1PVtOcitEhfVInNn+fFXA9CchPHqA0G
MIME-Version: 1.0
X-Received: by 10.224.47.3 with SMTP id l3mr53149455qaf.25.1385450572883; Mon,
	25 Nov 2013 23:22:52 -0800 (PST)
Sender: rsb@berentweb.com
Received: by 10.224.122.19 with HTTP; Mon, 25 Nov 2013 23:22:52 -0800 (PST)
X-Originating-IP: [83.66.220.80]
In-Reply-To: <CAPSTskuBvdaVH=WPHcaKLTC_9czPk4hxEwvo_ETahJ8i-SePvQ@mail.gmail.com>
References: <CAPSTskt19WDELzTM230a2-JWJQycKPTWgag4UqJEckzvZ6vFLA@mail.gmail.com>
	<CAPSTskuBvdaVH=WPHcaKLTC_9czPk4hxEwvo_ETahJ8i-SePvQ@mail.gmail.com>
Date: Tue, 26 Nov 2013 09:22:52 +0200
X-Google-Sender-Auth: gLA3uKFrdp8B4XRot5tUPO-HU5E
Message-ID: <CAPSTskunuaq8X6zaphbOS8qrC5qLDR2pE24XiPmxEPfOuqEhZw@mail.gmail.com>
Subject: Re: Configure grub for pxe boot and nfs-mounted root
From: Beeblebrox <zaphod@berentweb.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:400d:c02::22e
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
X-List-Received-Date: Tue, 26 Nov 2013 07:23:06 -0000

>> Found the problem. Either use -d or upgrade.
The -d flag did not work (gave error), so I I upgraded. Works now!

# grub-mknetdir  --net-directory=/data/tftp --subdir=boot
Netboot directory for i386-pc created. Configure your DHCP server to
point to /data/tftp/boot/i386-pc/core.0

The DHCP message (where to point) is also very helpful and important.
A big hank-you to all of you.

