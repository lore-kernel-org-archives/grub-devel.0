Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MSc9S-00011T-Sy
	for mharc-grub-devel@gnu.org; Sun, 19 Jul 2009 15:34:26 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MSc9R-0000xa-8u
	for grub-devel@gnu.org; Sun, 19 Jul 2009 15:34:25 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MSc9M-0000p6-C6
	for grub-devel@gnu.org; Sun, 19 Jul 2009 15:34:24 -0400
Received: from [199.232.76.173] (port=53022 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MSc9M-0000p0-6i
	for grub-devel@gnu.org; Sun, 19 Jul 2009 15:34:20 -0400
Received: from mail-px0-f193.google.com ([209.85.216.193]:54068)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1MSc9L-0006tl-QM
	for grub-devel@gnu.org; Sun, 19 Jul 2009 15:34:20 -0400
Received: by pxi31 with SMTP id 31so1352146pxi.14
	for <grub-devel@gnu.org>; Sun, 19 Jul 2009 12:34:17 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=NJ74oXCgzcatHPo9TlPDDkNbVuLdJ/q62GSHmt0zE/c=;
	b=gWQjCKgD3efwjb4I42N34EYnj8i5RFSZTh8s0LQ0uMudTq6F94crFVNkCkrRaOOsuE
	+apfk9ZD8V8XNxc/h3/cZxXjoOcxEkXCtlYZvrovjzZLfoq2ZqoKFsGLW6dqAie5PwB+
	Vnefnad8RswGVtCO3XuwRp79gqcl4Y9BydopM=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=Ne++tJO45AYqJ/Cj8Z5mJ5zSg2Tjbkudiv622ITr3nJkxf4jIuhK+qNmMnN3epAtbC
	/SGKsg0DHR4/5UauVRwhMdL1U44QO1KynOu1KJZtAPRTJlzHg+m1TFLZGy3CHqXEfBHY
	Crp2zovuymGrv+TD/Jesgckb8951FP0pOwJIg=
MIME-Version: 1.0
Received: by 10.114.201.8 with SMTP id y8mr4683058waf.214.1248032057671; Sun, 
	19 Jul 2009 12:34:17 -0700 (PDT)
In-Reply-To: <1340f8530907191211o53119415nf7510cc1e7a89ee1@mail.gmail.com>
References: <ca0f59980907180711v43dd94d9ya9241873c8bd3f17@mail.gmail.com>
	<1340f8530907191211o53119415nf7510cc1e7a89ee1@mail.gmail.com>
Date: Mon, 20 Jul 2009 03:34:17 +0800
Message-ID: <ca0f59980907191234o286574b3j94a60760abff5eae@mail.gmail.com>
From: Bean <bean123ch@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] Bug fix for LVM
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
X-List-Received-Date: Sun, 19 Jul 2009 19:34:25 -0000

On Mon, Jul 20, 2009 at 3:11 AM, Patrik Horn=EDk<patrik@dsl.sk> wrote:
> Bean, should Grub2 with this patch work if the boot partition is LVM
> volume and LVM is placed on top of RAID 5 arrays?

Hi,

Yeah, it should work, please try it out.

--=20
Bean


