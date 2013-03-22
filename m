Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1UIrok-0002dq-9j
	for mharc-grub-devel@gnu.org; Thu, 21 Mar 2013 22:34:54 -0400
Received: from eggs.gnu.org ([208.118.235.92]:60035)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1UIrod-0002dd-L1
	for grub-devel@gnu.org; Thu, 21 Mar 2013 22:34:52 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1UIroY-00024I-Vq
	for grub-devel@gnu.org; Thu, 21 Mar 2013 22:34:47 -0400
Received: from mail-la0-x233.google.com ([2a00:1450:4010:c03::233]:32915)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1UIroY-00024A-OX
	for grub-devel@gnu.org; Thu, 21 Mar 2013 22:34:42 -0400
Received: by mail-la0-f51.google.com with SMTP id fo13so6439561lab.10
	for <grub-devel@gnu.org>; Thu, 21 Mar 2013 19:34:41 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=x-received:date:from:to:cc:subject:message-id:in-reply-to
	:references:x-mailer:mime-version:content-type
	:content-transfer-encoding;
	bh=LFqxz+dlLMu+Cv6/ngCX7+JrhfLl/y1e9D4zg1KEe+k=;
	b=SZM2I07HtNOI3AvoPiG+3Dpbaof4+KI9k4XmHOn7NIJ0ReVTPX2LJv2ILfzfDV8vxR
	DJFv9CV/E7Wr6QcUhrVEvWu2rO1/p9UHS72Xd+ZBjyoUsdF8ylWyFwB1rLY0OPtXZmKj
	qCXof605xfijf5g4O7XOCRY0FYKkEomMXL3XeJlk9tU5S9OXg270aeIHGPSRTM+UXE1b
	rg4GwTs9pFdRTHOJZWRwMfEcrxHBTv/wFTmw4AHiDyoVA5CtCK+CjuBIxRvIK/VYy1c5
	/Ro7L7U4YfxnZpGDz7NqmoRZIsDmPvigtlp2EnEs1Ciz5J1e83O48NVIEOds0Fs//7M2
	XA4A==
X-Received: by 10.152.105.38 with SMTP id gj6mr46904lab.25.1363919681652;
	Thu, 21 Mar 2013 19:34:41 -0700 (PDT)
Received: from opensuse.site (ppp79-139-243-180.pppoe.spdop.ru.
	[79.139.243.180])
	by mx.google.com with ESMTPS id go12sm126806lab.3.2013.03.21.19.34.40
	(version=SSLv3 cipher=RC4-SHA bits=128/128);
	Thu, 21 Mar 2013 19:34:40 -0700 (PDT)
Date: Fri, 22 Mar 2013 06:34:38 +0400
From: Andrey Borzenkov <arvidjaar@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: module to read uefi vars
Message-ID: <20130322063438.3c96f412@opensuse.site>
In-Reply-To: <SNT137-W58BE955775F820E4B4E01691EB0@phx.gbl>
References: <SNT137-W58BE955775F820E4B4E01691EB0@phx.gbl>
X-Mailer: Claws Mail 3.9.0 (GTK+ 2.24.10; x86_64-suse-linux-gnu)
Mime-Version: 1.0
Content-Type: text/plain; charset=KOI8-R
Content-Transfer-Encoding: 8bit
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4010:c03::233
Cc: dany_mx24@hotmail.com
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
X-List-Received-Date: Fri, 22 Mar 2013 02:34:52 -0000

В Thu, 21 Mar 2013 15:59:04 -0600
Dany Flores <dany_mx24@hotmail.com> пишет:

> Hi to all in this list.
>     I don't know is something like this exist but I believe that not,  I want to create a new module/command to read uefi vars and convert the value into vars that we can use in a script, 
>     My question is something like this already exist? do somebody have code/docs or something that can help me to create this?
> ThanksDany
>  		 	   		  
No, this does not yet exist. This came up several times recently for
different reasons.


