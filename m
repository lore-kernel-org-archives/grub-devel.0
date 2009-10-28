Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1N3Bvc-00071t-OI
	for mharc-grub-devel@gnu.org; Wed, 28 Oct 2009 13:03:20 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1N3Bva-0006z5-1F
	for grub-devel@gnu.org; Wed, 28 Oct 2009 13:03:18 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1N3BvV-0006tS-7b
	for grub-devel@gnu.org; Wed, 28 Oct 2009 13:03:17 -0400
Received: from [199.232.76.173] (port=33948 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1N3BvV-0006tD-0w
	for grub-devel@gnu.org; Wed, 28 Oct 2009 13:03:13 -0400
Received: from mail-bw0-f219.google.com ([209.85.218.219]:35691)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bakshi12@gmail.com>) id 1N3BvU-0004Zv-FR
	for grub-devel@gnu.org; Wed, 28 Oct 2009 13:03:12 -0400
Received: by bwz19 with SMTP id 19so1295923bwz.8
	for <grub-devel@gnu.org>; Wed, 28 Oct 2009 10:03:11 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:date:from:to:subject
	:message-id:in-reply-to:references:x-mailer:mime-version
	:content-type:content-transfer-encoding;
	bh=KOm2j2jPDHW2+L9wYSKs3Yt4xwV+neKcAKD2hGES4NE=;
	b=xAK4U+oYt0+gOfQb8/Xo+GUpxA6tDEVYqIacPojhPwWaawXOe6T1O5LRJj0YiquAof
	1mGj5tUmsu30JQOOHcxmdkXJbW9gJK4ZKwqOB4N0Ol1TbJwqeJ95jYblGw5P2JlZgUFF
	K0U6S444rzWFtOaGTZkZA2gKH16CsgbqhAwQE=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=date:from:to:subject:message-id:in-reply-to:references:x-mailer
	:mime-version:content-type:content-transfer-encoding;
	b=oqYryqxYHnJRRwTgpgWQn0PVsPR/Xmy5aiuFY1A3D658SUOaWUm86zZaT7rmC9wO2f
	4q7jWYxaRSPXsMc19IsqsjCFjKXY6QitppNwkj1DlAFq5+QDlD6bK6qu5kJfiOD5SU6r
	rRJDhuFFD0NecE6sr8fqOjd1IGLL6zZNZCkz4=
Received: by 10.204.148.78 with SMTP id o14mr886281bkv.83.1256749390560;
	Wed, 28 Oct 2009 10:03:10 -0700 (PDT)
Received: from shiva.selfip.org ([115.187.41.168])
	by mx.google.com with ESMTPS id p17sm2156612fka.12.2009.10.28.10.03.06
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Wed, 28 Oct 2009 10:03:09 -0700 (PDT)
Date: Wed, 28 Oct 2009 22:25:31 +0530
From: "J. Bakshi" <bakshi12@gmail.com>
To: grub-devel@gnu.org
Message-ID: <20091028222531.6bb05d8f@shiva.selfip.org>
In-Reply-To: <ca0f59980910271301m255961b4j88d4440d6a3ee847@mail.gmail.com>
References: <20091027201111.0d4af6c8@shiva.selfip.org>
	<ca0f59980910271301m255961b4j88d4440d6a3ee847@mail.gmail.com>
X-Mailer: Claws Mail 3.7.3 (GTK+ 2.18.2; i486-pc-linux-gnu)
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Any tutorial to configure grub menu interface ?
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
X-List-Received-Date: Wed, 28 Oct 2009 17:03:18 -0000

On Wed, 28 Oct 2009 04:01:05 +0800
Bean <bean123ch@gmail.com> wrote:

> On Tue, Oct 27, 2009 at 10:41 PM, J. Bakshi <bakshi12@gmail.com>
> wrote:
> > I wonder if there is any tutorial to crate cool grub menu
> > interface. Can we use the grub2 2009 summer project to get those
> > fancy interfaces ?
> 
> Hi,
> 
> There are actually two menu system. Colin has written a fancy menu
> patch as part of gsoc project, you can still get the code from
> http://grub.gibibit.com/, there are also some docs there. It looks
> good, but a little slow, and some feature like edit boot command
> hasn't been implemented.
> 
> Recently, I have rewritten the menu system and it's almost done by
> now. The project is hosted at https://launchpad.net/burg, you can also
> follow this post in ubuntu forum:
> 
> http://ubuntuforums.org/showthread.php?t=1248647
> 
> I plans to add some doc on menu config soon.
> 

Hello Bean,

It is nice to know about your project. I hope it can be in main line grub soon. Eagerly waiting for that and also for your doc.  

With best wishes


