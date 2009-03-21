Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Lkwjn-000273-IR
	for mharc-grub-devel@gnu.org; Sat, 21 Mar 2009 04:39:27 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Lkwjl-00026i-08
	for grub-devel@gnu.org; Sat, 21 Mar 2009 04:39:25 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Lkwjf-00026F-P2
	for grub-devel@gnu.org; Sat, 21 Mar 2009 04:39:24 -0400
Received: from [199.232.76.173] (port=57288 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Lkwjf-00026A-GZ
	for grub-devel@gnu.org; Sat, 21 Mar 2009 04:39:19 -0400
Received: from ti-out-0910.google.com ([209.85.142.190]:10650)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1Lkwje-0000oR-Tr
	for grub-devel@gnu.org; Sat, 21 Mar 2009 04:39:19 -0400
Received: by ti-out-0910.google.com with SMTP id y8so809059tia.10
	for <grub-devel@gnu.org>; Sat, 21 Mar 2009 01:39:17 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=yoqwjD8NcObinMvg+2IXlOfSKMZVP82whGgN+5DMdqM=;
	b=xd5LcH1OmgnSBpvXJVx5saot+5Xh3H50iqAdc30bmmN6n2BNo6cWecdX4f5BKWGfxP
	5tcgNbt54AYLQDYvWL5bvOJHNYR4SKhX8vJShUDH2j/xE0S0snr1owEprn9T0mXXc9dz
	DTH6tOplDgcZ/E25U+g23D+QkqaJgL9iY5oqo=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=AMYthBoEkNn9Oj4kU8mtzQBRW7AaBnMXBfDcJ92Y/ejnrg3OzPAP0quJFwqsH4Yikn
	KtFGtV3pXSpEzRLfjL2gM/aZRaF/JBKB+Qd0RdtX6Jfd/XLlA0cxPc5p+xfpDk6GIfln
	8vX0KmZ1mrlcAtVOMuv0d/kMl0FgraJDR2HxQ=
MIME-Version: 1.0
Received: by 10.110.42.1 with SMTP id p1mr7329366tip.8.1237624757263; Sat, 21 
	Mar 2009 01:39:17 -0700 (PDT)
In-Reply-To: <ca0f59980903140819u27bec8fevd4e2262277a4f91c@mail.gmail.com>
References: <ca0f59980903050940g5d728f04h292f30ab3dbd19c3@mail.gmail.com>
	<20090308130741.GD28707@thorin>
	<ca0f59980903080745r2090ba67rc543c70377166985@mail.gmail.com>
	<ca0f59980903140819u27bec8fevd4e2262277a4f91c@mail.gmail.com>
Date: Sat, 21 Mar 2009 16:39:17 +0800
Message-ID: <ca0f59980903210139r58b5b975s4ab6c030e4b67d86@mail.gmail.com>
From: Bean <bean123ch@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] Unify rescue and normal commands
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
X-List-Received-Date: Sat, 21 Mar 2009 08:39:25 -0000

Committed.

-- 
Bean


