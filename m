Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MdUDZ-0004T4-3C
	for mharc-grub-devel@gnu.org; Tue, 18 Aug 2009 15:19:37 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MdUDW-0004Sn-Ps
	for grub-devel@gnu.org; Tue, 18 Aug 2009 15:19:34 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MdUDW-0004Sa-1d
	for grub-devel@gnu.org; Tue, 18 Aug 2009 15:19:34 -0400
Received: from [199.232.76.173] (port=41055 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MdUDV-0004SX-So
	for grub-devel@gnu.org; Tue, 18 Aug 2009 15:19:33 -0400
Received: from fg-out-1718.google.com ([72.14.220.155]:57757)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <hramrach@gmail.com>) id 1MdUDV-00039Y-Ey
	for grub-devel@gnu.org; Tue, 18 Aug 2009 15:19:33 -0400
Received: by fg-out-1718.google.com with SMTP id l27so622415fgb.7
	for <grub-devel@gnu.org>; Tue, 18 Aug 2009 12:19:32 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:sender:received:in-reply-to
	:references:date:x-google-sender-auth:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	bh=77g/qZyDrSajghFX6k4iIiPTG+Q6GJ0vnELuLfzkAI0=;
	b=ZUaoq+pPE5ycPtmxjXaYnj6Ejqn0jWZIIy3y44z5NdUsaGKDGVpAu+soWsZ706APNK
	BVDqloJF4D95t2L9ikIxswdZz7Bmmr3YHZaFn5zmIr4BXnmEq91jxfVp4ks1Y+LNKki3
	p5VPoeNV3QR2myWkKUqMsPtyKA6WibU5Ljvro=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:sender:in-reply-to:references:date
	:x-google-sender-auth:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	b=YBNoXaIQdSJlESw9Z37q5BPJCzgP2CS4l6e+vObRK636rNniiBPOQbmqOEt8lCG1W2
	7UoYp4Pg8LxZlzUB3PqiHwGtcE8+zlmiKvorzYWKNPNFUx6d84nsAACEXXRvu/1O+PQw
	98aYXKKVMrRCesMCtUq61dp98WzUY7J7nPg10=
MIME-Version: 1.0
Sender: hramrach@gmail.com
Received: by 10.86.164.6 with SMTP id m6mr291408fge.42.1250623172209; Tue, 18 
	Aug 2009 12:19:32 -0700 (PDT)
In-Reply-To: <49FF1BBE.4090001@googlemail.com>
References: <49FB60BE.7090806@googlemail.com> <1241411539.26483.42.camel@mj>
	<49FF1BBE.4090001@googlemail.com>
Date: Tue, 18 Aug 2009 21:19:31 +0200
X-Google-Sender-Auth: c72833cadcd49ee4
Message-ID: <a5d587fb0908181219gf68477ese827bc4b06590500@mail.gmail.com>
From: Michal Suchanek <hramrach@centrum.cz>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] prevent duplicated entries due to symlinks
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
X-List-Received-Date: Tue, 18 Aug 2009 19:19:35 -0000

2009/5/4 Andreas <futur.andy@googlemail.com>:

>
> You have a symlink named /boot/vmlinuz which points at the current kernel
> version. Now you could of course find out which kernel version it's pointing
> at but that version could change anytime. /boot/vmlinu[zx] and /vmlinu[zx

Both are typically present on x86 and x86_64 systems running oprofile
due to oprofile limitations.

While you can technically store the uncompressed kernel anywhere
storing it together with the bootable kernel (and its config, symbol
list, ...) is suggested in oprofile documentation and it is place no
worse than any other.

Thanks

Michal


