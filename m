Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KXnY5-0003Cr-Sx
	for mharc-grub-devel@gnu.org; Mon, 25 Aug 2008 21:40:45 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KXnY3-0003Cg-R3
	for grub-devel@gnu.org; Mon, 25 Aug 2008 21:40:43 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KXnY1-0003Bu-5i
	for grub-devel@gnu.org; Mon, 25 Aug 2008 21:40:43 -0400
Received: from [199.232.76.173] (port=54735 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KXnY1-0003Br-2X
	for grub-devel@gnu.org; Mon, 25 Aug 2008 21:40:41 -0400
Received: from ti-out-0910.google.com ([209.85.142.190]:4192)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <y.volta@gmail.com>) id 1KXnY0-00039z-Ae
	for grub-devel@gnu.org; Mon, 25 Aug 2008 21:40:40 -0400
Received: by ti-out-0910.google.com with SMTP id u5so1100318tia.10
	for <grub-devel@gnu.org>; Mon, 25 Aug 2008 18:40:34 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:from:to:references
	:in-reply-to:subject:date:mime-version:content-type
	:content-transfer-encoding:x-priority:x-msmail-priority:x-mailer
	:x-mimeole; bh=fQIOib8XZk1Fj1hcRNixun73WjPWmQSTxWFTkIM6JBI=;
	b=BzGFAM/VP+fYKeyeeYdfgId9aypOKwRqJIXZlmkSzdHFiW0lj09obi9noOO5wsNixS
	nvv3dbaX5fKpYWpYdKeD7EbbhbbwPehGOtbfxSzjdjwetsbRe2q4/h8S5OyGuXB6a8YF
	NSnCKV5Ei2rHv0jnY/EFIDJc51ms4UUif+DXw=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:from:to:references:in-reply-to:subject:date:mime-version
	:content-type:content-transfer-encoding:x-priority:x-msmail-priority
	:x-mailer:x-mimeole;
	b=eo/qgjr1LoR2L0/iEDh4f/GncV5rDhQmrZ6F4/j8hZemO8K5PIUCJYQnPe7JWqj8Ma
	pkIBdWbZaM7r84omPL1Ns26n/uB/GGPYfqsfa8Ogy44nGfqu9SPz17Vkk9jDFtsABLBC
	Cem23gfW/gLzN6wPmgBq3aOHVIi7wCP/DauI4=
Received: by 10.110.46.3 with SMTP id t3mr5819674tit.33.1219714834512;
	Mon, 25 Aug 2008 18:40:34 -0700 (PDT)
Received: from WINSERVER2008 ( [221.218.24.154])
	by mx.google.com with ESMTPS id i9sm2431361tid.15.2008.08.25.18.40.32
	(version=SSLv3 cipher=RC4-MD5); Mon, 25 Aug 2008 18:40:33 -0700 (PDT)
Message-ID: <0C6CFB21791D4EA9A8AD265C00D4DE9D@WINSERVER2008>
From: "y.volta" <y.volta@gmail.com>
To: <grub-devel@gnu.org>
References: <48b2d81f.231e640a.2ccd.1c08SMTPIN_ADDED@mx.google.com>
In-Reply-To: <48b2d81f.231e640a.2ccd.1c08SMTPIN_ADDED@mx.google.com>
Date: Tue, 26 Aug 2008 09:40:05 +0800
MIME-Version: 1.0
Content-Type: text/plain; format=flowed; charset="iso-8859-1";
	reply-type=original
Content-Transfer-Encoding: 7bit
X-Priority: 3
X-MSMail-Priority: Normal
X-Mailer: Microsoft Windows Mail 6.0.6001.18000
X-MimeOLE: Produced By Microsoft MimeOLE V6.0.6001.18000
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: [Question]  multi-CDROM Devices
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
X-List-Received-Date: Tue, 26 Aug 2008 01:40:44 -0000

Hi,

    i tried the latest grub2 on my virtual machine with two CD-ROMs.
but, i can access only one of them. I read the biosdisk.c, here is 
a "static int cd_drive = 0;"

    so i think, we can modify it to support more than one CD-ROM, itn't it?



Y.Volta



