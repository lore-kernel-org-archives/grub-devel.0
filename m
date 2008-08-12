Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KSjDU-0002LH-QQ
	for mharc-grub-devel@gnu.org; Mon, 11 Aug 2008 22:02:32 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KSjDS-0002KX-VY
	for grub-devel@gnu.org; Mon, 11 Aug 2008 22:02:30 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KSjDR-0002Jn-Df
	for grub-devel@gnu.org; Mon, 11 Aug 2008 22:02:30 -0400
Received: from [199.232.76.173] (port=32987 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KSjDR-0002Jd-9Z
	for grub-devel@gnu.org; Mon, 11 Aug 2008 22:02:29 -0400
Received: from ag-out-0708.google.com ([72.14.246.251]:34087)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <y.volta@gmail.com>) id 1KSjDQ-00034d-V8
	for grub-devel@gnu.org; Mon, 11 Aug 2008 22:02:29 -0400
Received: by ag-out-0708.google.com with SMTP id 31so190816agc.10
	for <grub-devel@gnu.org>; Mon, 11 Aug 2008 19:02:28 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:from:to:references
	:in-reply-to:subject:date:mime-version:content-type
	:content-transfer-encoding:x-priority:x-msmail-priority:x-mailer
	:x-mimeole; bh=/s16DWeXLU2+a6wU24gXMiOogjq+n4J1IQzZRrtpHGc=;
	b=nuZMSwQJNEzmdnUk6b9Y3EHm1Vt2yYNnaHA/lFLjtQwQLdqBNeaUbSxgrVbDyUotNx
	EJoMvGBlzkKDN++zfPBS6/ryEJ/5KJMM2Cu+S3iQZZGMWZVVp0R7YjeyNge1pIwrbwDT
	ByKRfxtPX5cFmpSwUqr5Pi4AGC8CyZ3KbCaRw=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:from:to:references:in-reply-to:subject:date:mime-version
	:content-type:content-transfer-encoding:x-priority:x-msmail-priority
	:x-mailer:x-mimeole;
	b=GkEJpKxctTSXBQC8WGy5WjLa80J1Bzc9koQ/c799KDnU9AQY5YnV+6XoUdUp5mU7a7
	nZG2L7vgZyLZC6Ruf50sFsAPnNwTkgvJU9txFVzRzu2zCU/k2HCkvsmYFyNp7YL3oC8R
	AhhTEhkPozyrEeqDC0q8HB8cg/qcxzQTNkWJE=
Received: by 10.110.53.14 with SMTP id b14mr10374882tia.8.1218506547188;
	Mon, 11 Aug 2008 19:02:27 -0700 (PDT)
Received: from WINSERVER2008 ( [61.149.156.210])
	by mx.google.com with ESMTPS id w12sm4678457tib.1.2008.08.11.19.02.25
	(version=SSLv3 cipher=RC4-MD5); Mon, 11 Aug 2008 19:02:26 -0700 (PDT)
Message-ID: <3AC91C9ADCBE4EBEA1EED0CCFBBA20E1@WINSERVER2008>
From: "y.volta" <y.volta@gmail.com>
To: <grub-devel@gnu.org>
References: <48a0e742.34062c0a.1348.ffffe488SMTPIN_ADDED@mx.google.com>
In-Reply-To: <48a0e742.34062c0a.1348.ffffe488SMTPIN_ADDED@mx.google.com>
Date: Tue, 12 Aug 2008 10:02:11 +0800
MIME-Version: 1.0
Content-Type: text/plain; format=flowed; charset="iso-8859-1";
	reply-type=original
Content-Transfer-Encoding: 7bit
X-Priority: 3
X-MSMail-Priority: Normal
X-Mailer: Microsoft Windows Mail 6.0.6001.18000
X-MimeOLE: Produced By Microsoft MimeOLE V6.0.6001.18000
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: [PATCH] add pkzip support for gzio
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
X-List-Received-Date: Tue, 12 Aug 2008 02:02:31 -0000

i just conveniently make this kind of archive be supported in grub2 - since
there is no other addtional work required.

this is a little patch, so if there are mutli-files in this archive, we will
failed to decompress it.

As I know, there are many GUI tools(e.g. 7-Zip/Winrar/Winzip) can make the
deflated zip file, so, this patch should be useful for those GUI users.




