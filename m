Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LjwSk-0002OD-26
	for mharc-grub-devel@gnu.org; Wed, 18 Mar 2009 10:09:42 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LjwSi-0002Nw-2s
	for grub-devel@gnu.org; Wed, 18 Mar 2009 10:09:40 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LjwSd-0002NL-IF
	for grub-devel@gnu.org; Wed, 18 Mar 2009 10:09:39 -0400
Received: from [199.232.76.173] (port=49992 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LjwSd-0002NI-CM
	for grub-devel@gnu.org; Wed, 18 Mar 2009 10:09:35 -0400
Received: from mail-fx0-f166.google.com ([209.85.220.166]:33634)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1LjwSc-0000Vp-TZ
	for grub-devel@gnu.org; Wed, 18 Mar 2009 10:09:35 -0400
Received: by fxm10 with SMTP id 10so61309fxm.42
	for <grub-devel@gnu.org>; Wed, 18 Mar 2009 07:09:34 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:subject:references:in-reply-to
	:content-type:content-transfer-encoding;
	bh=sY6nARVUl05DjtOtqsax4cG0AJ3XtgxqhXHfilNj9xw=;
	b=nR3uMNsRr7MC4djYZNy1tdTL1NmFhCpzywUD189i9VUae5/9AUtyxwuoRx/37tJr0v
	Gh4NIc0xh2Y4e7Al6Hy7VaApvWdM5sZqqmzz+GV3N4Y4AQrHvh6Ijc9Z1FkHiojkUFFn
	x4OFXxaQviPYL3hI+41OQs+CNs+KTuUVuYugw=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:content-type:content-transfer-encoding;
	b=K5sPI//hmoldmMZu1Fs81gbERgAKLw2+aa8YCim2KN8VdrUE3/FEL6lkAa+c0lYl2b
	5XnXiqCa1lCcYBMufdaPOVr3GrbL3qXftqzjMY1ENE7yU3kC4iupIvTeOumsQK23hkmv
	XOSmoFbmlsDsbY9FlK1kLMiQiqnPUuwq/Q2JE=
Received: by 10.223.114.135 with SMTP id e7mr1044954faq.89.1237385374128;
	Wed, 18 Mar 2009 07:09:34 -0700 (PDT)
Received: from ?82.130.79.102? (ifw-public-dock-102-dhcp.ethz.ch
	[82.130.79.102])
	by mx.google.com with ESMTPS id e17sm267349fke.28.2009.03.18.07.09.33
	(version=SSLv3 cipher=RC4-MD5); Wed, 18 Mar 2009 07:09:33 -0700 (PDT)
Message-ID: <49C1009E.2080709@gmail.com>
Date: Wed, 18 Mar 2009 15:09:34 +0100
From: phcoder <phcoder@gmail.com>
User-Agent: Thunderbird 2.0.0.19 (X11/20090105)
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <fd8d61830903180608l2ad4b32ag8122fbc748c64515@mail.gmail.com>	<fd8d61830903180622w622c5892wf92ad2d7de73ad00@mail.gmail.com>	<49C0F96A.5080807@gmail.com>
	<fd8d61830903180654k20ec5c4p94fb84dcd41df695@mail.gmail.com>
In-Reply-To: <fd8d61830903180654k20ec5c4p94fb84dcd41df695@mail.gmail.com>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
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
X-List-Received-Date: Wed, 18 Mar 2009 14:09:40 -0000

You don't need to. commit=upload. download=checkout. See instructions on 
grub.enbug.org
uzer cheg wrote:
> Thank you Vladimir.
> 
> I'm really interested in it.
> I'd like to be a tester.
> 
> Is it hard to commit into SVN?
> 
> Thank you in advance,
> Sergey
> 
> 
> It's very interesting for me.
> I'd like to be a tester.
> 
> On Wed, Mar 18, 2009 at 3:38 PM, phcoder <phcoder@gmail.com> wrote:
>> It isn't done yet but I'm working on it. You can be tester if you're
>> interested
> 
> 
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel


-- 

Regards
Vladimir 'phcoder' Serbinenko


