Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KJQ7o-0007pg-UA
	for mharc-grub-devel@gnu.org; Thu, 17 Jul 2008 05:50:12 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KJQ7m-0007pQ-RE
	for grub-devel@gnu.org; Thu, 17 Jul 2008 05:50:10 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KJQ7l-0007pD-8O
	for grub-devel@gnu.org; Thu, 17 Jul 2008 05:50:10 -0400
Received: from [199.232.76.173] (port=51405 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KJQ7k-0007pA-RC
	for grub-devel@gnu.org; Thu, 17 Jul 2008 05:50:09 -0400
Received: from ti-out-0910.google.com ([209.85.142.186]:32566)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1KJQ7j-0007UE-2N
	for grub-devel@gnu.org; Thu, 17 Jul 2008 05:50:07 -0400
Received: by ti-out-0910.google.com with SMTP id u5so2945214tia.10
	for <grub-devel@gnu.org>; Thu, 17 Jul 2008 02:50:05 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:in-reply-to:mime-version:content-type
	:content-transfer-encoding:content-disposition:references;
	bh=yoqwjD8NcObinMvg+2IXlOfSKMZVP82whGgN+5DMdqM=;
	b=OhEHN5c/zy2tn7hTEyakynSA5X2yHR8zcuobHRnNdlWzmUV2fwP7LAucIteZtCYkAk
	TGOyijsZxUL4KbmOQv4hOHjSwjZlmC++oCK/Y16gj+NDj5nwOYHNVz0SS1JW2sPDIGU3
	JawKnKCOB7BShn0wJk5cBu+USXxwbjutjxpTE=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version
	:content-type:content-transfer-encoding:content-disposition
	:references;
	b=fZXc9G3oIOuQutcVCJPi0ih7qolV0zpZwribVu4Ntk9lGmc0RGuTOSQoIZWFStd7aW
	ea4amwaUuU6vg0uz66ZhXvT4Iz1FGWtPS/WgHKJKpe6ZnzEZ2mb8a7Qwu+q3ICJZx/zg
	bJhE3PHy7t+KHe8OjEOy8Co3jVeDjtnFJyDg4=
Received: by 10.110.46.3 with SMTP id t3mr1013878tit.33.1216288204677;
	Thu, 17 Jul 2008 02:50:04 -0700 (PDT)
Received: by 10.110.16.5 with HTTP; Thu, 17 Jul 2008 02:50:04 -0700 (PDT)
Message-ID: <ca0f59980807170250s4ce697aajd4966bcc7ddcc27b@mail.gmail.com>
Date: Thu, 17 Jul 2008 17:50:04 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <ca0f59980807121105u5bcf8c90n6a9229ca77013253@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <ca0f59980806280455u3fb0afe9s40bc502339c21f89@mail.gmail.com>
	<486FFD84.5000607@isaac.cedarswampstudios.org>
	<ca0f59980807052131s5ecaabb6ge04e1a0299d4fab0@mail.gmail.com>
	<487392C9.40208@isaac.cedarswampstudios.org>
	<ca0f59980807080931j158f133dpe08c964bf8e806d1@mail.gmail.com>
	<20080712144131.GE25455@thorin>
	<ca0f59980807120816j1cc3dfaewe18960abfa20091f@mail.gmail.com>
	<ca0f59980807120826x59b20111sb5c126a922ab60f@mail.gmail.com>
	<20080712171052.GA29804@thorin>
	<ca0f59980807121105u5bcf8c90n6a9229ca77013253@mail.gmail.com>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: [PATCH] New x86_64 EFI patch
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
X-List-Received-Date: Thu, 17 Jul 2008 09:50:11 -0000

Committed.

-- 
Bean


