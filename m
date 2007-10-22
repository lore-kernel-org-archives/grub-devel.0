Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Ik4tg-0002Yr-JP
	for mharc-grub-devel@gnu.org; Mon, 22 Oct 2007 17:33:16 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Ik4tf-0002XC-Eo
	for grub-devel@gnu.org; Mon, 22 Oct 2007 17:33:15 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Ik4td-0002Tv-Lz
	for grub-devel@gnu.org; Mon, 22 Oct 2007 17:33:14 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Ik4td-0002TW-Fd
	for grub-devel@gnu.org; Mon, 22 Oct 2007 17:33:13 -0400
Received: from rn-out-0910.google.com ([64.233.170.188]
	helo=rn-out-0102.google.com)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <morgoth6@gmail.com>) id 1Ik4td-0006Ua-Ff
	for grub-devel@gnu.org; Mon, 22 Oct 2007 17:33:13 -0400
Received: by rn-out-0102.google.com with SMTP id e27so565601rng
	for <grub-devel@gnu.org>; Mon, 22 Oct 2007 14:33:12 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=beta;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	bh=z4HINhKuBPuyhsZHnlCjyT9TqAXDeAEiWjxAc9/BBys=;
	b=t6XMpTVFKdOHXuwG4WZlJIYIvGqdtw+GmfN/kjqVFIrDRXti9T9JzhE6ljNVFeXITo2lPHmxlmKqCUBbaSp8BkDVESv7cNAZI7mQGPK4FgNLmTzkNAX2kX/ImiV7CNbTYZAWPEHApQ+HM4O2d6X834AHlRcYPTVdIsz98CQB6lg=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=beta;
	h=received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=tYlf4ZLwf5fZXS7inonRMhFuB0FouGBtCYYeTjQ3S7Dfs2CsaYU6jaBiE73hgvqohTHkATk15AAg+nwjPMnr5QQCiHNq07eCJowJIoOeDx6xIobw7VSSx6Buj1mgdg7rFS6fpEde3lWBa0kPu56X1KqvAzPw1xrkLcjP5H3iCDs=
Received: by 10.150.186.12 with SMTP id j12mr891695ybf.1193088791959;
	Mon, 22 Oct 2007 14:33:11 -0700 (PDT)
Received: by 10.90.27.9 with HTTP; Mon, 22 Oct 2007 14:33:11 -0700 (PDT)
Message-ID: <8a2a06bb0710221433r4b023fd6ud79226770c8234b7@mail.gmail.com>
Date: Mon, 22 Oct 2007 22:33:11 +0100
From: "Marcin Kurek" <morgoth6@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <20071022200919.GA11800@thorin>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <8a2a06bb0710100815g5facd8eeyf836034b8b450447@mail.gmail.com>
	<20071010192711.GB26777@thorin>
	<8a2a06bb0710101435vc0da37o3600611bf223906c@mail.gmail.com>
	<20071022200919.GA11800@thorin>
X-detected-kernel: by monty-python.gnu.org: Linux 2.4-2.6 (Google crawlbot)
Subject: Re: [PATCH] Workaround for grub_ofdisk_read()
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
X-List-Received-Date: Mon, 22 Oct 2007 21:33:15 -0000

Hell[o]

> What do we need to do with this one?  Perhaps you could investigate and
> report?

If I remember correctly I alreay send a patch for this one ... or I
forgot ? Sorry I have some personal troubles around and only a little
free time for computers :(


-- 
--- Marcin 'Morgoth' Kurek ---


