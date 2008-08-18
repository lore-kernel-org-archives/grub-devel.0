Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KUxfN-0005Om-Oq
	for mharc-grub-devel@gnu.org; Mon, 18 Aug 2008 01:52:33 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KUxfL-0005Oa-JF
	for grub-devel@gnu.org; Mon, 18 Aug 2008 01:52:31 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KUxfJ-0005OJ-9O
	for grub-devel@gnu.org; Mon, 18 Aug 2008 01:52:31 -0400
Received: from [199.232.76.173] (port=46990 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KUxfJ-0005OB-3i
	for grub-devel@gnu.org; Mon, 18 Aug 2008 01:52:29 -0400
Received: from ti-out-0910.google.com ([209.85.142.188]:42493)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <y.volta@gmail.com>) id 1KUxfI-0007CX-Sr
	for grub-devel@gnu.org; Mon, 18 Aug 2008 01:52:29 -0400
Received: by ti-out-0910.google.com with SMTP id u5so831653tia.10
	for <grub-devel@gnu.org>; Sun, 17 Aug 2008 22:52:27 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:from:to:references
	:in-reply-to:subject:date:mime-version:content-type
	:content-transfer-encoding:x-priority:x-msmail-priority:x-mailer
	:x-mimeole; bh=GAVOlCEOzkWxxntW4bSJfQ63rPqmjWoRV0uLSZ8c3U8=;
	b=H9SzYAicybC+1GD0jgXCmvHGe4xhwR/f62E1fxGcWmXdGxXxtm477O108stYhmh736
	JtiC98WzvLsbxBKsJTF47fR3B4WCQP2NRmr3qQ/BTk9kz2u/jxh3JRnMhJY9QcMKJrNt
	EgYv4Q+iaPho+htH0KBLZR0kaA5aWfUJ3a6S0=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:from:to:references:in-reply-to:subject:date:mime-version
	:content-type:content-transfer-encoding:x-priority:x-msmail-priority
	:x-mailer:x-mimeole;
	b=uAOuVrLRfGYmgfG7ZQ+7EZ0I+K5iJF02zQLlfDbrRlp+e1tnenqzMLXpp1O9hjfOUM
	i9uqEZ+O0k2kHz6z0PJWsEmKc5eGBJptQ2rbn29HjVVqsy94OkHWuDw4sVLtF6PIB92P
	o73pxsGsGVLZifk8oup9oHhz0J/7PSVMQYbtA=
Received: by 10.110.15.19 with SMTP id 19mr5282097tio.59.1219038746804;
	Sun, 17 Aug 2008 22:52:26 -0700 (PDT)
Received: from WINSERVER2008 ( [221.219.27.117])
	by mx.google.com with ESMTPS id b4sm7118662tic.14.2008.08.17.22.52.24
	(version=SSLv3 cipher=RC4-MD5); Sun, 17 Aug 2008 22:52:25 -0700 (PDT)
Message-ID: <EEA0EFE4174B493DBCFE29E1E32C3B5D@WINSERVER2008>
From: "y.volta" <y.volta@gmail.com>
To: <grub-devel@gnu.org>
References: <48a90783.0a0c360a.5d62.ffffbddfSMTPIN_ADDED@mx.google.com>
In-Reply-To: <48a90783.0a0c360a.5d62.ffffbddfSMTPIN_ADDED@mx.google.com>
Date: Mon, 18 Aug 2008 13:52:11 +0800
MIME-Version: 1.0
Content-Type: text/plain; format=flowed; charset="iso-8859-1";
	reply-type=original
Content-Transfer-Encoding: 7bit
X-Priority: 3
X-MSMail-Priority: Normal
X-Mailer: Microsoft Windows Mail 6.0.6001.18000
X-MimeOLE: Produced By Microsoft MimeOLE V6.0.6001.18000
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: USB Support 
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
X-List-Received-Date: Mon, 18 Aug 2008 05:52:31 -0000

Hi,

    Great work!

    BTW. Did you know there is an existing Grub2 USB project from coreboot?

y.volta



> 
> Lately I have been working on USB support for GRUB 2.  It's not
> completely ready yet.  The code was only tested on QEMu and supports
> UHCI, OHCI, USB Mass Storage and HID.  Most likely it will not
> immediately work on real hardware.  But please test and report if you
> want to be sure ;-)
> 
> You can download a tarball of GRUB 2 with USB included or a patch
> here:
> 
> http://mgerards.net/grub/
> 
> You can read more about this here:
> 
> http://grub.enbug.org/USBSupport
> 
> Stuff I will yet have to do:
> 
> - Implement EHCI support
> - Cleanup
> - Improve error handling
> - Test on real hardware :-)
> - Make it possible to add and remove devices on the fly
> 
> --
> Marco
> 



