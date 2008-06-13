Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1K73PJ-0000JC-6C
	for mharc-grub-devel@gnu.org; Fri, 13 Jun 2008 03:09:09 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1K73PH-0000Hz-Er
	for grub-devel@gnu.org; Fri, 13 Jun 2008 03:09:07 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1K73PF-0000HF-HM
	for grub-devel@gnu.org; Fri, 13 Jun 2008 03:09:06 -0400
Received: from [199.232.76.173] (port=48735 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1K73PE-0000H5-VJ
	for grub-devel@gnu.org; Fri, 13 Jun 2008 03:09:05 -0400
Received: from mx20.gnu.org ([199.232.41.8]:44336)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <bean123ch@gmail.com>) id 1K73PE-0001xQ-Gj
	for grub-devel@gnu.org; Fri, 13 Jun 2008 03:09:04 -0400
Received: from ti-out-0910.google.com ([209.85.142.191])
	by mx20.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1K73Ox-0004M5-D1
	for grub-devel@gnu.org; Fri, 13 Jun 2008 03:08:47 -0400
Received: by ti-out-0910.google.com with SMTP id u5so1195684tia.10
	for <grub-devel@gnu.org>; Fri, 13 Jun 2008 00:08:44 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:in-reply-to:mime-version:content-type
	:content-transfer-encoding:content-disposition:references;
	bh=VdcVebnzbG62HYR46V8ftK1OEQ6nVIWFz+1yOPPgkNM=;
	b=hmEJbNPeEU+Eo1Z7EiNso6Jzt+lgLTmg0RCb6fN7lxhUNJNH5qfYfxvaukd4WLxYvQ
	qzZ+6Bf2WpdKkKi8B/OSLgQ4cN74pblN2/86mv7lORieBaSOvcB8uMPA5ZW71IxUAR4e
	Lg6xzHXIt7y68Hd1aPpFYsd083UWf4mjmE5Rk=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version
	:content-type:content-transfer-encoding:content-disposition
	:references;
	b=l8O1v4HEqoSN1/ifu0nhCO7a+0P0xNZA209W8SQTZzGUC+XafJfrCaXPxxtP5Ze5Tb
	choDucFd6fp7k6eO7364hVzGWLr3dkRl+AeFXUuWbb3XanXDorXos7M+SCBXpqter1uk
	6H7bemq3mri1NiXMHrmybRPC72GRJB7zOxtlg=
Received: by 10.110.49.6 with SMTP id w6mr1453466tiw.6.1213340924221;
	Fri, 13 Jun 2008 00:08:44 -0700 (PDT)
Received: by 10.110.16.5 with HTTP; Fri, 13 Jun 2008 00:08:44 -0700 (PDT)
Message-ID: <ca0f59980806130008j1e64b42em2d383f3b827aabc0@mail.gmail.com>
Date: Fri, 13 Jun 2008 15:08:44 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <ca0f59980806020841u348a74b7h2455c8af4cc29e75@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <ca0f59980806020841u348a74b7h2455c8af4cc29e75@mail.gmail.com>
X-detected-kernel: by mx20.gnu.org: Linux 2.6 (newer, 2)
X-detected-kernel: by monty-python.gnu.org: Linux 2.6, seldom 2.4 (older, 4)
Subject: Re: [PATCH] Move ELF program header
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
X-List-Received-Date: Fri, 13 Jun 2008 07:09:07 -0000

On Mon, Jun 2, 2008 at 11:41 PM, Bean <bean123ch@gmail.com> wrote:
> Hi,
>
> This patch move the elf program header to the beginning, it should
> solve the problem with coreboot.
>
> --
> Bean
>

Any comment ?

-- 
Bean


