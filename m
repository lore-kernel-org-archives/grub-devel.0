Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Qk4fi-000697-6H
	for mharc-grub-devel@gnu.org; Thu, 21 Jul 2011 21:36:58 -0400
Received: from eggs.gnu.org ([140.186.70.92]:38842)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <goodwin7hongyang@gmail.com>) id 1Qk4fg-000691-5c
	for grub-devel@gnu.org; Thu, 21 Jul 2011 21:36:57 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <goodwin7hongyang@gmail.com>) id 1Qk4ff-0006hR-5p
	for grub-devel@gnu.org; Thu, 21 Jul 2011 21:36:56 -0400
Received: from mail-iy0-f169.google.com ([209.85.210.169]:46148)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <goodwin7hongyang@gmail.com>) id 1Qk4ff-0006hM-1T
	for grub-devel@gnu.org; Thu, 21 Jul 2011 21:36:55 -0400
Received: by iyb14 with SMTP id 14so1732814iyb.0
	for <grub-devel@gnu.org>; Thu, 21 Jul 2011 18:36:54 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:content-type:content-transfer-encoding;
	bh=+JQWcTmKJDJD//vZr3MEMLJSjCHjBnN/YfN2EoTPYBM=;
	b=sI0+v/Uyw88bFjAgMm6JpyR8NvdmW9OrTkKyCvnRJeptsRaRotQF82gq8GWH3f3AmN
	Y19JvG0xm1ijnzyAy+O6vLIJwQ05pV+FIckqHliUBecNV5QFub52jkIyfhPqj5gveux5
	8qseWyG5Ijh+6u25neJ5/u3ty3v0WtXMnPxdw=
Received: by 10.231.47.193 with SMTP id o1mr770732ibf.79.1311298614185;
	Thu, 21 Jul 2011 18:36:54 -0700 (PDT)
Received: from [192.168.123.185] ([124.52.26.38])
	by mx.google.com with ESMTPS id d5sm1274282ibi.28.2011.07.21.18.36.50
	(version=SSLv3 cipher=OTHER); Thu, 21 Jul 2011 18:36:52 -0700 (PDT)
Message-ID: <4E28D42B.90300@gmail.com>
Date: Fri, 22 Jul 2011 10:36:43 +0900
From: =?UTF-8?B?6rmA66+87KSA?= <goodwin7hongyang@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux i686; en-US;
	rv:1.9.2.18) Gecko/20110617 Thunderbird/3.1.11
MIME-Version: 1.0
To: neverforget_2002@163.com, grub-devel@gnu.org
Subject: Re: Alternative booting method for grub2
References: <4E277A81.1050807@163.com>
In-Reply-To: <4E277A81.1050807@163.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 209.85.210.169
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
X-List-Received-Date: Fri, 22 Jul 2011 01:36:57 -0000

Yes. *.mod and *.lst file is in /boot/grub folder.
But when I find the pc.mod in /, there are no pc.mod file.

Please help me.
I don't want to install grub, I want to make g2ldr.

