Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Q95WE-0005Ig-Et
	for mharc-grub-devel@gnu.org; Sun, 10 Apr 2011 21:02:18 -0400
Received: from [140.186.70.92] (port=36772 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Q95WC-0005Ia-Kr
	for grub-devel@gnu.org; Sun, 10 Apr 2011 21:02:17 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <famcool@gmail.com>) id 1Q95WB-0001kq-DD
	for grub-devel@gnu.org; Sun, 10 Apr 2011 21:02:16 -0400
Received: from mail-pz0-f41.google.com ([209.85.210.41]:54659)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <famcool@gmail.com>) id 1Q95WB-0001kd-3W
	for grub-devel@gnu.org; Sun, 10 Apr 2011 21:02:15 -0400
Received: by pzk32 with SMTP id 32so2458751pzk.0
	for <grub-devel@gnu.org>; Sun, 10 Apr 2011 18:02:13 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:in-reply-to:references:from:date
	:message-id:subject:to:cc:content-type;
	bh=3wMwIDJFPpCM6LnmrdObHJcFJEeQhW6aDtFbAynKiiU=;
	b=EP7kSDFoiNZJBgTssmS8HMWwTxq0uhJGK8RlmBoNGc5th+GnaZQg0iyUDpp7bM0VHj
	i0RJJ7rYIvFM8ayYnmqfeZx9j9s8XQtIxaJkhg014HlNXjA1hSDnCzbZb91MBlUG6vcG
	LByAtH0JzdASkU2kTNmuRs053FrZ1WjysYIbM=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to
	:cc:content-type;
	b=l+df7AVAMY7YR3YCmTRTpLy+R3NKEW6ncC8I6oYnB/xJXcequp7CNCktTVITzBtP/Y
	tMshNLQUt2Ej5YUIhTbBrv8i15LXfcMSEi7+BlIWRlyeboNZcnuIJ59PoQGwlUVYO93Z
	TYHb0P4RW4uEqi5eVxIdompFrp2FtYCeo8N6E=
Received: by 10.142.208.14 with SMTP id f14mr4523077wfg.183.1302483732084;
	Sun, 10 Apr 2011 18:02:12 -0700 (PDT)
MIME-Version: 1.0
Received: by 10.68.66.102 with HTTP; Sun, 10 Apr 2011 18:01:52 -0700 (PDT)
In-Reply-To: <4DA1F948.4020506@gmail.com>
References: <AANLkTik2U7FRO=+Wy9R9PFakOdeNG7Xftoor=gxXPGPe@mail.gmail.com>
	<4DA1F948.4020506@gmail.com>
From: Feiran Zheng <famcool@gmail.com>
Date: Mon, 11 Apr 2011 09:01:52 +0800
Message-ID: <BANLkTikUruaW6dJ2uAo94fwY-4UGdv4-+w@mail.gmail.com>
To: =?UTF-8?Q?Vladimir_=27=CF=86=2Dcoder=2Fphcoder=27_Serbinenko?=
	<phcoder@gmail.com>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 209.85.210.41
Cc: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH] MINIX file system version 3 support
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
X-List-Received-Date: Mon, 11 Apr 2011 01:02:17 -0000

> I've cleaned it up. Could you test it and point me as to where I can get
> an minix3 image for my own tests?
Thank you. This is the download page of minix3 installation image
which uses minix3 fs.
http://www.minix3.org/download/
And I've also put my VM disk image with default installation (three
MINIX3 subpartitions in first primary partition, which are /, /home
and /usr) here:
http://warm.la/minix.img.bz2
which can be attached to KVM (decompressed) to test.

I've tested the patch too, it's doing good.

-- 
Best regards!
Fam Zheng

