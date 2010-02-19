Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NiQfc-0005MR-IR
	for mharc-grub-devel@gnu.org; Fri, 19 Feb 2010 06:05:16 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NiQfZ-0005Ll-7o
	for grub-devel@gnu.org; Fri, 19 Feb 2010 06:05:13 -0500
Received: from [140.186.70.92] (port=51694 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NiQbB-0004Rc-UC
	for grub-devel@gnu.org; Fri, 19 Feb 2010 06:05:12 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <hramrach@gmail.com>) id 1NiQb6-0004hB-D1
	for grub-devel@gnu.org; Fri, 19 Feb 2010 06:00:36 -0500
Received: from mail-bw0-f219.google.com ([209.85.218.219]:60898)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <hramrach@gmail.com>) id 1NiQb6-0004h7-8C
	for grub-devel@gnu.org; Fri, 19 Feb 2010 06:00:36 -0500
Received: by bwz19 with SMTP id 19so1192554bwz.26
	for <grub-devel@gnu.org>; Fri, 19 Feb 2010 03:00:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:sender:received:in-reply-to
	:references:from:date:x-google-sender-auth:message-id:subject:to
	:content-type; bh=fOcBatQm/J3fKm1HAF2XNBx0q25fFrcXQ1To2rBPnTc=;
	b=FNE7auvkeb3fCTxD4PWKHMnww2sKQsQIRB/BdVVH8GYciqMUPXUZ3GpjoQVXa/Udlc
	VRwT2K2ALhMe8zK4pL08JZr4zOqgyxdNSs7d+njK+aspQmwjIE6f38YikKk5mUnlEDye
	YAG2YZ8n4d9XMNgjI2gxe4hWjjfmzRjY694hM=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:sender:in-reply-to:references:from:date
	:x-google-sender-auth:message-id:subject:to:content-type;
	b=JN3gri2XIRuu16Hi3ujjZzlQzaTq2nV68fsdVPFw2GMdYnWut6RbTfWEfK00x1dnmc
	UJjFNJ+jhhToD4asV49Bk0HPbBFBZpBs4ax/OBt++89yH2ZaqCCgPfNFbEGClMgPU1z0
	vnRsOi+hgPW1G2ZYi5gVYil9quCfQw8NZ0Amw=
MIME-Version: 1.0
Sender: hramrach@gmail.com
Received: by 10.239.177.211 with SMTP id w19mr1224065hbf.162.1266577235134; 
	Fri, 19 Feb 2010 03:00:35 -0800 (PST)
In-Reply-To: <fecbf8581002180224id69f632h25de19c656c4f8e0@mail.gmail.com>
References: <fecbf8581002180224id69f632h25de19c656c4f8e0@mail.gmail.com>
From: Michal Suchanek <hramrach@centrum.cz>
Date: Fri, 19 Feb 2010 12:00:15 +0100
X-Google-Sender-Auth: 9ddb6cba67fe4048
Message-ID: <a5d587fb1002190300o3121b695t48aef40e85adccab@mail.gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Lead-up message 'Welcome to GRUB!' inverted text printed
	lowlevel via BIOS ?!?
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 19 Feb 2010 11:05:13 -0000

On 18 February 2010 11:24, Robo L <robo.om1ld@gmail.com> wrote:
> Hi All
> I have a problem with remove the message "Welcome to GRUB!" in text Mode.
> In source 1.96 I remove Welcome text message, when call function
> grub_printf().
> In gfx mod is all OK, but If I not initialize gfx mode grub steel show
> "Welcome to GRUB!" inverted (black on white)
> I mean, that Grub print via lowlevel printig (int 0x10) with proprietary
> string data.

I don't see why you would want to remove this message. It's quite
useful as it shows progress in the early initialization stages of grub
and should grub crash before getting to the menu you would know it was
started at least. It's not possible to configure in a configuration
file because it is not loaded at this point yet.

Still the message is only in one place in the source and if you remove
the printf it is not shown.

It is usually not visible in graphics mode because it is cleared when
grub switches to graphics and it does not stay long enough to be
noticed.

To sum up if you installed a version of grub with this printf removed
you would not see the message. The default grub build would always
show it.

HTH

Michal


