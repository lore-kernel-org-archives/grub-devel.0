Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LpbcP-0002lQ-EY
	for mharc-grub-devel@gnu.org; Fri, 03 Apr 2009 01:07:05 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LpbcN-0002lF-1B
	for grub-devel@gnu.org; Fri, 03 Apr 2009 01:07:03 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LpbcI-0002kn-AJ
	for grub-devel@gnu.org; Fri, 03 Apr 2009 01:07:02 -0400
Received: from [199.232.76.173] (port=35893 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LpbcI-0002kk-23
	for grub-devel@gnu.org; Fri, 03 Apr 2009 01:06:58 -0400
Received: from ti-out-0910.google.com ([209.85.142.190]:18518)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1LpbcH-0004Gi-H9
	for grub-devel@gnu.org; Fri, 03 Apr 2009 01:06:57 -0400
Received: by ti-out-0910.google.com with SMTP id y8so747548tia.10
	for <grub-devel@gnu.org>; Thu, 02 Apr 2009 22:06:55 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=fU2UCbHXIw5V66VcRfVZUK+w7qVJMpuZwqJ4d+KKvaQ=;
	b=d0InfPau0xteWchUyq+frvQXMX3lni7iStGqQ4ik8rqUvaLFMjQ4qn727HvcrJK/zK
	B8GAdVD78vWMw/rm9xPtVffvsFb1/mZovVw68SOINmV7KGcmcdx+NY1A5wN2lv6O/Cao
	nKzv3317eN50tQhynvZy/Whck9OSIVhQsZy24=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=D90ZjhIFtKnyx0swUdPOhr2aaJ6QUD0HnDWuxDplDdGZ/xFC9S3zMY7uGIiYTKU66b
	ajmn4VQkKGsduDh30xDFRW6IR5TUmkJ04XaQbn/afL8xumY+1+daUcCHIYdAr7blAQj3
	1jBtlXExPDBDfwtiolfkuzXz6G8KVGIm+90kw=
MIME-Version: 1.0
Received: by 10.110.42.17 with SMTP id p17mr1128844tip.57.1238735215623; Thu, 
	02 Apr 2009 22:06:55 -0700 (PDT)
In-Reply-To: <49D501BD.4040903@gmail.com>
References: <49D4B4FE.2020806@gmail.com>
	<ca0f59980904020745o1fb60ba8x845f4591fea598bd@mail.gmail.com>
	<49D4D023.7080902@gmail.com> <1238687734.3375.4.camel@localhost>
	<49D501BD.4040903@gmail.com>
Date: Fri, 3 Apr 2009 13:06:55 +0800
Message-ID: <ca0f59980904022206m7eb8187cyffbd73b1e74cfd55@mail.gmail.com>
From: Bean <bean123ch@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [BUGFIX]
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
X-List-Received-Date: Fri, 03 Apr 2009 05:07:03 -0000

On Fri, Apr 3, 2009 at 2:19 AM, phcoder <phcoder@gmail.com> wrote:
> Is kernel_elf_HEADERS used for anything else than symlist.c and
> kernel-symlist,lst generation?

Hi,

I believe that kernel_elf_HEADERS is only used for symlist.c, so you
should be able to remove the second kernel_elf_HEADERS and still
compile properly.

-- 
Bean


