Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1ME2po-0006rL-S2
	for mharc-grub-devel@gnu.org; Tue, 09 Jun 2009 11:01:56 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1ME2pm-0006qW-Ku
	for grub-devel@gnu.org; Tue, 09 Jun 2009 11:01:54 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1ME2pi-0006p1-VV
	for grub-devel@gnu.org; Tue, 09 Jun 2009 11:01:54 -0400
Received: from [199.232.76.173] (port=36076 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1ME2pi-0006or-Ms
	for grub-devel@gnu.org; Tue, 09 Jun 2009 11:01:50 -0400
Received: from mail-bw0-f212.google.com ([209.85.218.212]:61220)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1ME2ph-0001o4-V4
	for grub-devel@gnu.org; Tue, 09 Jun 2009 11:01:50 -0400
Received: by bwz8 with SMTP id 8so40370bwz.42
	for <grub-devel@gnu.org>; Tue, 09 Jun 2009 08:01:47 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=2ldqGfsY9oRN8jn3f7u6Aj04PlncvTMouVqpFF3E/mg=;
	b=noeK8OLlAzw2B+HhP5wt2GbZyCFjEY04J6oe33AH/jgU3czvqefcXyzxQ4Vwf6lI38
	Ar3qNleRzGx8pO65R88U8VzLnPWpejdkfRKeNmYacPJpQ6Q3wEoV9mtFNHybS8QIkG8f
	ogPoVhrbgJB8TAT8Z2L9QtPtNbBvShjiP+SGc=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=HqWLlXwqtn4JV40HhIkD9n8q4fZhv5J2tHKYfnVrgm6d+FQGpeFtR2zto5ob37R/ZZ
	EA06WEkEmMVDEekAYgZVji8iYLZDjCC+DLmKvXaSylm0EHZbgPMsTEz255eBVotljnfk
	Z44EITMgm3Tj2nPWoMB8obUFTnG6xTRcJeLjE=
MIME-Version: 1.0
Received: by 10.204.97.204 with SMTP id m12mr170422bkn.185.1244559707548; Tue, 
	09 Jun 2009 08:01:47 -0700 (PDT)
In-Reply-To: <4A2E751F.5090905@ed.ac.uk>
References: <4A2CF763.50105@ed.ac.uk>
	<d7ead6de0906080442l4ab463ebr1f38275892bda4d7@mail.gmail.com>
	<4A2D14A7.4040405@ed.ac.uk>
	<48f46e890906082047j51afd316gf2bd1566c45875f8@mail.gmail.com>
	<4A2E751F.5090905@ed.ac.uk>
Date: Tue, 9 Jun 2009 17:01:47 +0200
Message-ID: <d7ead6de0906090801l60bdce24sc113eb0d9af08c42@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: echo and hello bug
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
X-List-Received-Date: Tue, 09 Jun 2009 15:01:55 -0000

> tried this module list in grub-mkimage on 2282 but it hung!
I think you have a problem with you building system. If you want ping
me (phcoder) on IRC and I'll compile for you
-- 
Regards
Vladimir 'phcoder' Serbinenko


