Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Lu6yJ-0005Tm-7r
	for mharc-grub-devel@gnu.org; Wed, 15 Apr 2009 11:24:19 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Lu6yH-0005Rm-J4
	for grub-devel@gnu.org; Wed, 15 Apr 2009 11:24:17 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Lu6yD-0005Mk-Sd
	for grub-devel@gnu.org; Wed, 15 Apr 2009 11:24:17 -0400
Received: from [199.232.76.173] (port=33268 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Lu6yD-0005MV-ER
	for grub-devel@gnu.org; Wed, 15 Apr 2009 11:24:13 -0400
Received: from ti-out-0910.google.com ([209.85.142.189]:16955)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1Lu6yC-0002rH-V9
	for grub-devel@gnu.org; Wed, 15 Apr 2009 11:24:13 -0400
Received: by ti-out-0910.google.com with SMTP id b6so230663tic.10
	for <grub-devel@gnu.org>; Wed, 15 Apr 2009 08:24:11 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=gJXg4WXA6A8wZRvx++1wbdm+JLY2aC00wDOyasVs7fk=;
	b=JxqBj0t3rGu8p/8Ym0GfAPAgIiisHpry7ogya0AuMGFOakQabZTpbdD1Rt6H0pR214
	tToomCUHLMfn1N9110R+3032Bo6pwBq2Rd1jFHYSrQOfCV+HffCDhAsAehYCSw5RuHFb
	xR0dPz0Frlw1Nc1f7jXqxms7mHfio7A+NKXQI=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=UzG3pj3hhYcPiHj4cFCrdFjerDvRQ6oGQFmE0tv4kAzECVOBjvuKO9xgaYKOUcpG45
	lfCS62CfK11MiOTMDzwhs9j4ZrEkcOrzOtb94TCrMQW/OEibLXNe2lfbD/PrdsLqZkWL
	WxjByeOn1nNrgR/wPfkYFH0wH1rqiVYMEu9mA=
MIME-Version: 1.0
Received: by 10.110.68.10 with SMTP id q10mr309173tia.30.1239809051120; Wed, 
	15 Apr 2009 08:24:11 -0700 (PDT)
In-Reply-To: <3DCAF722-1A21-4614-B511-D7DA787F8C39@mac.com>
References: <fd8d61830903180608l2ad4b32ag8122fbc748c64515@mail.gmail.com>
	<fd8d61830903180622w622c5892wf92ad2d7de73ad00@mail.gmail.com>
	<63BFAF74-73DE-4AB9-9243-FB54293863C8@mac.com>
	<49E45389.8040301@gmail.com>
	<3DCAF722-1A21-4614-B511-D7DA787F8C39@mac.com>
Date: Wed, 15 Apr 2009 23:24:11 +0800
Message-ID: <ca0f59980904150824n77e47ca7t184cec684cc34917@mail.gmail.com>
From: Bean <bean123ch@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: multiboot module in grub2 --with-platform=efi --target=i386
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
X-List-Received-Date: Wed, 15 Apr 2009 15:24:17 -0000

Hi,

From the wiki page you put up, you're obvious not familiar with
grub2's efi support. x86_64-efi have been in grub2 for a long time,
you just need to know how to build it, take a look at this page:

http://grub.enbug.org/TestingOnMacbook

Also, you can check out this post at ubuntu forum:

http://ubuntuforums.org/showthread.php?t=995704

D4T have successfully booted both 32-bit and 64-bit linux with Xserver
1.1 and 1.2.

BTW, please don't put anything you're not sure of to the wiki page,
it's misleading for other users.

On Wed, Apr 15, 2009 at 9:58 PM, Drew Rosen <drewsta@mac.com> wrote:
> We're interested, I've got 30 Xserves that will be paper weights pretty soon
> if we don't get a 64 bit linux OS on them... rendering for 3d fx in movies.
>
> I'll try to start a http://grub.enbug.org/TestingOnXserve page shortly to
> combine all the info we've gathered so far.

-- 
Bean


