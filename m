Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1K8rgR-0006OC-6W
	for mharc-grub-devel@gnu.org; Wed, 18 Jun 2008 03:02:19 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1K8rgQ-0006O7-22
	for grub-devel@gnu.org; Wed, 18 Jun 2008 03:02:18 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1K8rgN-0006Nv-MB
	for grub-devel@gnu.org; Wed, 18 Jun 2008 03:02:16 -0400
Received: from [199.232.76.173] (port=37584 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1K8rgN-0006Ns-GI
	for grub-devel@gnu.org; Wed, 18 Jun 2008 03:02:15 -0400
Received: from ti-out-0910.google.com ([209.85.142.187]:4851)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1K8rgM-0000eo-MY
	for grub-devel@gnu.org; Wed, 18 Jun 2008 03:02:15 -0400
Received: by ti-out-0910.google.com with SMTP id u5so72330tia.10
	for <grub-devel@gnu.org>; Wed, 18 Jun 2008 00:02:13 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:in-reply-to:mime-version:content-type
	:content-transfer-encoding:content-disposition:references;
	bh=M9d9/lDHV/no01ePe77L0/CDhFUd3wj5hjDN4kpb2nM=;
	b=upLF5ucrmbLQqziHHq4FcCf4KpBtjZVszyvAZ5lWzaSbHxf3NDVC0U5KpO9DzuP2+p
	ZbN6RLdKc571t7t1JxPusKAvO2RFW22J4sDqQ1fjDisQ1lSL8luhOtOdpHNIM6yEKs74
	ThBVVNjuvnJmlDGzhvHwlQVTu0SOtZblNtom8=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version
	:content-type:content-transfer-encoding:content-disposition
	:references;
	b=kQkzmpLiaHihhEwvvWbmCAOgv2HqC/820CZAVMMEtKtbwPhVk9rVONdbmxzH8p3g0k
	3yyKpbU/wflRP0CQLP3SRk9rpvVWbVXuhiK/CI0AjJF0DmFBcqZ3H2eQy9R0R0IZUFHl
	nPgQJ1UPpWT2k0FLW+NdPmw4gYT7NDykbyXVo=
Received: by 10.110.31.5 with SMTP id e5mr175812tie.1.1213772532856;
	Wed, 18 Jun 2008 00:02:12 -0700 (PDT)
Received: by 10.110.16.5 with HTTP; Wed, 18 Jun 2008 00:02:12 -0700 (PDT)
Message-ID: <ca0f59980806180002x24bc0fb1y8da2f51cdac5b8af@mail.gmail.com>
Date: Wed, 18 Jun 2008 15:02:12 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <2395D585-7500-4FA2-BEC0-F9609C17AACE@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <200806171725.m5HHPQfx078913@shoebox.dholloway.com>
	<48581F63.4070400@dholloway.com>
	<ca0f59980806172327k2eb5f06dqaa75633a2de3faad@mail.gmail.com>
	<2395D585-7500-4FA2-BEC0-F9609C17AACE@gmail.com>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: efi platform and multiboot kernel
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
X-List-Received-Date: Wed, 18 Jun 2008 07:02:18 -0000

2008/6/18 Andrei E. Warkentin <andrey.warkentin@gmail.com>:
> Well, the mbi struct could have had a firmware type and firmware context
> pointer defined or something of the sort. This would also play nice with
> Multiboot on OF environments, without resorting to ugly hacks like always
> passing the OF entry in a GPR on entry.

Hi,

Multiboot is an established protocol, we can't add stuff freely,
otherwise it could break other system. BTW, the multiboot loader in
grub2 haven't implemented all the feature yet, for example, the mmap
information is not there.

-- 
Bean


