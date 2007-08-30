Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1IQgMv-0003qW-9x
	for mharc-grub-devel@gnu.org; Thu, 30 Aug 2007 05:31:17 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1IQgMt-0003pC-Cl
	for grub-devel@gnu.org; Thu, 30 Aug 2007 05:31:15 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1IQgMr-0003lt-CA
	for grub-devel@gnu.org; Thu, 30 Aug 2007 05:31:14 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1IQgMr-0003lR-6i
	for grub-devel@gnu.org; Thu, 30 Aug 2007 05:31:13 -0400
Received: from wx-out-0506.google.com ([66.249.82.224])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <xiebopublic@gmail.com>) id 1IQgMq-0003RQ-UN
	for grub-devel@gnu.org; Thu, 30 Aug 2007 05:31:13 -0400
Received: by wx-out-0506.google.com with SMTP id s7so439621wxc
	for <grub-devel@gnu.org>; Thu, 30 Aug 2007 02:31:12 -0700 (PDT)
DKIM-Signature: a=rsa-sha1; c=relaxed/relaxed; d=gmail.com; s=beta;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:mime-version:content-type:content-transfer-encoding:content-disposition;
	b=lOv3Hsf5qdhSUg3doEgkBIzMpzXO1I6ZsRp9vGItvWuBKC4Q6gvaJNqISWDvPvkNjmjZyZsq6iXlQ+S/V6Sy8BI9WkSBTIScmNpTZQ7HBE0Pr8IEP8AolGle86GO7vjBD5jP6c5YnfAqnaism+fXrcG5v5pdJ3372v5CsNSXteQ=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=beta;
	h=received:message-id:date:from:to:subject:mime-version:content-type:content-transfer-encoding:content-disposition;
	b=mllVH9FpBTq8OjIyP5BL54Eu1skfIDkMu5o54T1Akpihjeeqg6npuLx+aYE61yqbMaIrxD/JXsElibDlpWrdLXtg/gN69mkKt+eVgBBaIp1SrkSmksxZylW7L7lvnd239q7ZcA6SIzt85Eee5wqo81NIdgwOesnl7QOpHoyu05k=
Received: by 10.90.118.8 with SMTP id q8mr155633agc.1188466272036;
	Thu, 30 Aug 2007 02:31:12 -0700 (PDT)
Received: by 10.90.32.17 with HTTP; Thu, 30 Aug 2007 02:31:11 -0700 (PDT)
Message-ID: <939795fb0708300231y7e17d386oa6377dd3ee19ea33@mail.gmail.com>
Date: Thu, 30 Aug 2007 17:31:12 +0800
From: "Bo Xie" <xiebopublic@gmail.com>
To: grub-devel@gnu.org
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
X-Detected-Kernel: Linux 2.6 (newer, 2)
Subject: Does Grub support USB-ZIP boot mode (Superfloppy)?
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
X-List-Received-Date: Thu, 30 Aug 2007 09:31:15 -0000

Sorry, I know this is a development maillist, not user maillist, but I
can not find a user maillist for Grub.

I know Grub supports USB-HDD boot mode to use USB Key as a harddisk
with MBR. But how about USB-ZIP boot mode (superfloppy)?

Thanks!


