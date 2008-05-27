Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1K11sj-0001Mp-GH
	for mharc-grub-devel@gnu.org; Tue, 27 May 2008 12:18:37 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1K11sh-0001LT-Uk
	for grub-devel@gnu.org; Tue, 27 May 2008 12:18:36 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1K11sh-0001KX-4z
	for grub-devel@gnu.org; Tue, 27 May 2008 12:18:35 -0400
Received: from [199.232.76.173] (port=34606 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1K11sg-0001K6-V3
	for grub-devel@gnu.org; Tue, 27 May 2008 12:18:35 -0400
Received: from fg-out-1718.google.com ([72.14.220.155]:35198)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <urjaman@gmail.com>) id 1K11sf-0001YQ-Mq
	for grub-devel@gnu.org; Tue, 27 May 2008 12:18:34 -0400
Received: by fg-out-1718.google.com with SMTP id l26so1841066fgb.30
	for <grub-devel@gnu.org>; Tue, 27 May 2008 09:18:31 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	bh=+SOMNJLWL4A9GrUIe+wZvG2elfP6o0JumcMLcL47Nmw=;
	b=IYhgSvseYRAkHSa+hYF5O6XtUcM6RnEoLZgE/vCXGVL8B4SvanyO38nMSw93vyBJCtKP5XsgSqbXawmXt6xyYObMNigAMDNoJB9NkTCCmqEXs7Jn1iEztGBXLZFnnUKJM/Pa/MdKR5Up0/Me4CCIvkgnk3z3wMWMRgFd32BKjl8=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=kO+d6Tzu5nZYEawqjvQaqve7MQq5lEhcrD+0iigg/VJIRXvfZ4jqgiFSiDKDqgaX++U5mhE8wZRZjjm3q3EZKcqyNkU7/X8cJu3P4IYOXKmify1x7z9D5AjmxwLZJ5+tPyuqbXsazC/hE1AOnr5cRl3wMp7Ns3HXHpc0BRUYqy0=
Received: by 10.86.51.2 with SMTP id y2mr3112412fgy.5.1211905111651;
	Tue, 27 May 2008 09:18:31 -0700 (PDT)
Received: by 10.86.65.7 with HTTP; Tue, 27 May 2008 09:18:31 -0700 (PDT)
Message-ID: <460f92b70805270918o452c1e1ma01c6d1513117f5b@mail.gmail.com>
Date: Tue, 27 May 2008 19:18:31 +0300
From: "Urja Rannikko" <urjaman@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <483C3103.8080903@nic.fi>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <bda1cfca0805261836m6e44c78bjda1cfe88335b8754@mail.gmail.com>
	<483C3103.8080903@nic.fi>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: Replacing the legacy "map" command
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
X-List-Received-Date: Tue, 27 May 2008 16:18:36 -0000

>
> Well what we actually want is to have support to install interrup service
> chains for real mode. There are couple of users for this service, one of
> them being drive mapping (to int 13h) and then El Torito support (to int
> 13h).
>
> So you would have function to install interrupt chain and this would be
> installed right away, or at point when you are leaving grub. You may want to
> have those services even if you are not chainloading. In example you have
> multiboot capable kernel, but you want to still use BIOS services.
>
> In case of drive mapping it would work in user interface in same way as in
> GRUB Legacy. But what happens under the hood:
>
> 1. You load drive mapping module (map.mod?)
> 2. User configures mapping with map command (or similar)
> 3. If even one map command is issued this installs custom software interrupt
> handler to tweak int13h requests. Map command data is installed to this
> handler.
>

This is exactly what i meant in my message, just took me a while to
write it so you beat me to it.

-- 
urjaman


