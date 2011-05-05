Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1QI7W9-00032N-OO
	for mharc-grub-devel@gnu.org; Thu, 05 May 2011 18:59:33 -0400
Received: from eggs.gnu.org ([140.186.70.92]:60726)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <famcool@gmail.com>) id 1QI7W7-00032C-Fu
	for grub-devel@gnu.org; Thu, 05 May 2011 18:59:32 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <famcool@gmail.com>) id 1QI7W6-0006OR-OY
	for grub-devel@gnu.org; Thu, 05 May 2011 18:59:31 -0400
Received: from mail-pw0-f41.google.com ([209.85.160.41]:64187)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <famcool@gmail.com>) id 1QI7W6-0006OK-Jr
	for grub-devel@gnu.org; Thu, 05 May 2011 18:59:30 -0400
Received: by pwi10 with SMTP id 10so1690384pwi.0
	for <grub-devel@gnu.org>; Thu, 05 May 2011 15:59:29 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:in-reply-to:references:from:date
	:message-id:subject:to:cc:content-type;
	bh=EKnoVetFMJGMekQYRB9AeXWvVcKZl9RjrlBG21xECHQ=;
	b=HrPrIIp4mwIqjTrbxbW01FdXkzYnE75w/YrkB1D1XYzBC5RBXXC7/GzyKzJ2eMEE58
	qn5M1GWPlF7M822IpmV0Thyu0JcYasL6baV2E8ZJSSZC0yGOXV7wNOWKnOFW4l6KbcBM
	WyxRfyUKhADvqausEWtGUW000bDcKrn6OMX4Q=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to
	:cc:content-type;
	b=KUKc9/16tLLvmr9T61CH+ildZ4OD9wM612OLKTV55vvqo0jA+JgMV4eeVbkXWywZlG
	seaKZYXd4kFQmEo7etAv46MDuerzttPbJIrw2KJWofmw1FzuIi/5C2EwEWoQVdxeIsKt
	+OIV0/JqwOdsnvbrFfLuPtaQrOYX3xgim88LM=
Received: by 10.68.59.225 with SMTP id c1mr2040063pbr.354.1304636369073; Thu,
	05 May 2011 15:59:29 -0700 (PDT)
MIME-Version: 1.0
Received: by 10.68.41.98 with HTTP; Thu, 5 May 2011 15:59:09 -0700 (PDT)
In-Reply-To: <BANLkTikUruaW6dJ2uAo94fwY-4UGdv4-+w@mail.gmail.com>
References: <AANLkTik2U7FRO=+Wy9R9PFakOdeNG7Xftoor=gxXPGPe@mail.gmail.com>
	<4DA1F948.4020506@gmail.com>
	<BANLkTikUruaW6dJ2uAo94fwY-4UGdv4-+w@mail.gmail.com>
From: Feiran Zheng <famcool@gmail.com>
Date: Fri, 6 May 2011 06:59:09 +0800
Message-ID: <BANLkTi=1oCvkjNVP3=o24f0BK_3F=q5K9Q@mail.gmail.com>
Subject: Re: [PATCH] MINIX file system version 3 support
To: =?UTF-8?Q?Vladimir_=27=CF=86=2Dcoder=2Fphcoder=27_Serbinenko?=
	<phcoder@gmail.com>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 209.85.160.41
Cc: The development of GNU GRUB <grub-devel@gnu.org>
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
X-List-Received-Date: Thu, 05 May 2011 22:59:32 -0000

Hi Vladimir,

What's the status of minix3 fs patch now, please? Anything else I can do?

>> I've cleaned it up. Could you test it and point me as to where I can get
>> an minix3 image for my own tests?


-- 
Best regards!
Fam Zheng

