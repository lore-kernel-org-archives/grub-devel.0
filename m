Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LwVJ1-0006Xr-Tu
	for mharc-grub-devel@gnu.org; Wed, 22 Apr 2009 01:47:35 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LwVIx-0006UO-Le
	for grub-devel@gnu.org; Wed, 22 Apr 2009 01:47:31 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LwVIs-0006SV-D4
	for grub-devel@gnu.org; Wed, 22 Apr 2009 01:47:30 -0400
Received: from [199.232.76.173] (port=38827 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LwVIs-0006SQ-5Q
	for grub-devel@gnu.org; Wed, 22 Apr 2009 01:47:26 -0400
Received: from ti-out-0910.google.com ([209.85.142.185]:35491)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1LwVIr-0004cA-NJ
	for grub-devel@gnu.org; Wed, 22 Apr 2009 01:47:25 -0400
Received: by ti-out-0910.google.com with SMTP id b6so1623142tic.10
	for <grub-devel@gnu.org>; Tue, 21 Apr 2009 22:47:22 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=ZkGevINcqIVwYTZ0etThUTKCT2k5xsBMOqCQsrJo/d4=;
	b=fFC2KJ4zHZUUu30BXk/+PHg4ecUbiLkyZaie2M91FIh1WUyA18+9J0lGC9cF4Nz5Na
	WsBrS20G0tEIrvHf38YCpeUV8g7wOaeP4vAFzIDY9BkjGiVh5lmkD2Ii5w7LfD1bvac2
	AkQCX7MEfjhNQxvfvPjZFsNdLmmm3DMQv2ZYQ=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=IjrAwT/WSDgLM0kDny0oarxuiHEYI1PIBwm7QNKWgZm06RvZbDnZRdpcst1bRiGBTI
	aMV2Cu/7+jjLowO7IuC4kg6ioo55at4QUebzFfogB9AjSMnX6738a/yrTnMW7rwIFmZf
	0VwdFmSs+JbrcaZWqMEGigPOyOTlg8THYVaXk=
MIME-Version: 1.0
Received: by 10.110.49.6 with SMTP id w6mr33815tiw.9.1240379242146; Tue, 21 
	Apr 2009 22:47:22 -0700 (PDT)
In-Reply-To: <ca0f59980904110936p13b63ceeh4594201cfdc73878@mail.gmail.com>
References: <ca0f59980904110936p13b63ceeh4594201cfdc73878@mail.gmail.com>
Date: Wed, 22 Apr 2009 13:47:22 +0800
Message-ID: <ca0f59980904212247nd18cee8pc92721d572362a34@mail.gmail.com>
From: Bean <bean123ch@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] Split #2: parser/reader separation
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
X-List-Received-Date: Wed, 22 Apr 2009 05:47:32 -0000

Hi,

ping ?

On Sun, Apr 12, 2009 at 12:36 AM, Bean <bean123ch@gmail.com> wrote:
> Hi,
>
> This patch moves the parser from normal.mod to script/sh, it also
> split rescue mode to rescue_reader and rescue_parser.
>
> dynamic command support and auto fs loader is moved to standalone
> source file normal/dyncmd.c and normal/autofs.c.
>
> --
> Bean
>



-- 
Bean


