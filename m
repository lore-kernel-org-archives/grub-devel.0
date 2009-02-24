Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LbxCd-0000A9-8q
	for mharc-grub-devel@gnu.org; Tue, 24 Feb 2009 08:20:03 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LbxCb-00009U-2w
	for grub-devel@gnu.org; Tue, 24 Feb 2009 08:20:01 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LbxCX-00008z-G5
	for grub-devel@gnu.org; Tue, 24 Feb 2009 08:20:00 -0500
Received: from [199.232.76.173] (port=38729 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LbxCX-00008u-C8
	for grub-devel@gnu.org; Tue, 24 Feb 2009 08:19:57 -0500
Received: from ti-out-0910.google.com ([209.85.142.187]:39257)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1LbxCW-0008Ho-OW
	for grub-devel@gnu.org; Tue, 24 Feb 2009 08:19:57 -0500
Received: by ti-out-0910.google.com with SMTP id j3so1968044tid.10
	for <grub-devel@gnu.org>; Tue, 24 Feb 2009 05:19:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=yoqwjD8NcObinMvg+2IXlOfSKMZVP82whGgN+5DMdqM=;
	b=K8wqgUebpMjTjIfEMCDWp5il22fg/0XUcjjgag39gOLIy/MmsR9ABymBeo6djksYCT
	nnC4jlfBVgK1tI7FPyEhE0x2Y54pb5zMCxPDtYIGYDLlV9OCeBtoOttWtLgQwVI0IIcV
	3UdtGwu9UVl45Uc5R31oPkPDSQLme8HgGSdlo=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=Pbz30CKE7XGjJ7u9qOsF+GbMlmt0jGugI0VpoOZxKU/q/812N1/2rDFHlE0x+KgWD5
	8dgZOom4WrA3255Nm2wgPs0LYGDEoSx1SLFeOfr9HWDg/gYLmSzUctsBjR/p2sb0wLRk
	BE4rahA2jRTUqVGf7oOOfulCtpvf3CtsEZcKg=
MIME-Version: 1.0
Received: by 10.110.43.18 with SMTP id q18mr7688703tiq.21.1235481592582; Tue, 
	24 Feb 2009 05:19:52 -0800 (PST)
In-Reply-To: <48f46e890902212054x4722b128u3e8727a9f5599b1d@mail.gmail.com>
References: <ca0f59980902190712r60cc224al8b4c8408ac6f9105@mail.gmail.com>
	<48f46e890902200628w20025ec0tc680f64d3e7568b@mail.gmail.com>
	<72845EBE-2E56-454F-9547-8C16A59A9C99@mac.com>
	<48f46e890902202132o74b7451dk2757b7532eb938fc@mail.gmail.com>
	<71F6312F-7D75-4814-857E-D75862A180C9@mac.com>
	<48f46e890902212054x4722b128u3e8727a9f5599b1d@mail.gmail.com>
Date: Tue, 24 Feb 2009 21:19:52 +0800
Message-ID: <ca0f59980902240519v769de146x41744c0a0cdd6920@mail.gmail.com>
From: Bean <bean123ch@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] bug fix for x86_64 efi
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
X-List-Received-Date: Tue, 24 Feb 2009 13:20:01 -0000

Committed.

-- 
Bean


