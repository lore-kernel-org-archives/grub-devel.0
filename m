Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1M5J8k-0000TS-5X
	for mharc-grub-devel@gnu.org; Sat, 16 May 2009 08:37:22 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1M5J8h-0000RW-K5
	for grub-devel@gnu.org; Sat, 16 May 2009 08:37:19 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1M5J8d-0000OG-UL
	for grub-devel@gnu.org; Sat, 16 May 2009 08:37:19 -0400
Received: from [199.232.76.173] (port=51997 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1M5J8d-0000O5-RI
	for grub-devel@gnu.org; Sat, 16 May 2009 08:37:15 -0400
Received: from ti-out-0910.google.com ([209.85.142.187]:48362)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1M5J8d-0007Fy-6U
	for grub-devel@gnu.org; Sat, 16 May 2009 08:37:15 -0400
Received: by ti-out-0910.google.com with SMTP id b6so241036tic.10
	for <grub-devel@gnu.org>; Sat, 16 May 2009 05:37:13 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=E8T+/6ouuRK/9R5qOzmfnI7BHYxv+0NP//dHDjlOodw=;
	b=ppsR55+sUfVHm4pcKe+p5ZVb9byi2H5JDPQYy2ClLOR+k/anGCDOkwd5Uy8zWCnqyx
	BYWXS/UV2NaI7n+x9sL8frAI3jk1mE9mcXIazb00MHsVYrCXH3rFZC3Ycx1lOtw5ZH9i
	52NyzcMguQpWxydSi53PrmaKqDmyQ3nMq6SLs=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=EqWZ7FnQAB1/nSJ1VT/Xvxdjy8/dbxd2xInjpB0dFyo734Xk0p9XGUEBUGVm00pcG5
	bDVRMLUOrwn7Qc0TJnVwGsoPipKDoi1BcuY34lfc3n7DpZZ4MNOwsE8rNvPDewPIxdZB
	5y5XmMhfalNFzABnN1JarGjpXQBMygZbw5xcY=
MIME-Version: 1.0
Received: by 10.110.95.3 with SMTP id s3mr297217tib.55.1242477433560; Sat, 16 
	May 2009 05:37:13 -0700 (PDT)
In-Reply-To: <ca0f59980905030146n3c22c5cchd8e9104fc9a84af6@mail.gmail.com>
References: <ca0f59980904070731q619d324fg5a3b50880fc3734e@mail.gmail.com>
	<20090413142732.GF12170@thorin> <200904150033.12689.okuji@enbug.org>
	<ca0f59980904140918s77b9baa1u7fc580460c795aa9@mail.gmail.com>
	<ca0f59980905030146n3c22c5cchd8e9104fc9a84af6@mail.gmail.com>
Date: Sat, 16 May 2009 20:37:13 +0800
Message-ID: <ca0f59980905160537s696b21e7o671285d6f64fbd53@mail.gmail.com>
From: Bean <bean123ch@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] LUA script engine for grub2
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
X-List-Received-Date: Sat, 16 May 2009 12:37:19 -0000

Hi,

Committed.

-- 
Bean


