Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NK1IA-0003Ya-Tj
	for mharc-grub-devel@gnu.org; Sun, 13 Dec 2009 22:08:10 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NK1I9-0003YV-LU
	for grub-devel@gnu.org; Sun, 13 Dec 2009 22:08:09 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NK1I4-0003Xl-TE
	for grub-devel@gnu.org; Sun, 13 Dec 2009 22:08:09 -0500
Received: from [199.232.76.173] (port=57772 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NK1I4-0003Xi-ME
	for grub-devel@gnu.org; Sun, 13 Dec 2009 22:08:04 -0500
Received: from mail-fx0-f213.google.com ([209.85.220.213]:38666)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <richardvoigt@gmail.com>) id 1NK1I4-0003EQ-Go
	for grub-devel@gnu.org; Sun, 13 Dec 2009 22:08:04 -0500
Received: by fxm5 with SMTP id 5so2823967fxm.8
	for <grub-devel@gnu.org>; Sun, 13 Dec 2009 19:08:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type;
	bh=rnb1gNfaMeOgaKwFmeMiO0MKRn5D+EIANEU5W6l88Tc=;
	b=App1XWpXu2WqirHvS80+RIJsqYTEvaNC8YO7kWo5LrY6I7niA036N2ENkwxggvDU2W
	/6Ihv7GnCbxnzHJEhW/eMSoWLT9Dg04geOgs6M9cqLtIdDPZHbIkgzuZhJ30OEBeXbCa
	KZzXLRpH3QxKqKf1QT8MLZEsTNC69a1+5mTKk=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=xT8AOdu4/6i9uvq7AR9ctyRDSKXPh6ejAn6PeR1WxPwnKGDw3250uGUL1ZIIhSR7QV
	CkeGqJNFT7f79FqCvO4+Bse1YQU/9b5K6n40d2W5YfVJGOvMRmt5+kOGpPWgCaTxcfVZ
	lRYSAGsxqwz6I07kPHj4UimaxRNqgXbJQW6dY=
MIME-Version: 1.0
Received: by 10.239.190.227 with SMTP id y35mr440160hbh.212.1260760081944; 
	Sun, 13 Dec 2009 19:08:01 -0800 (PST)
In-Reply-To: <c202cdf80912131859q7d71ea4exbef85d74dfc1c878@mail.gmail.com>
References: <1260523561-19086-1-git-send-email-yi.zhu@intel.com>
	<1260524367.2832.10.camel@fz.local>
	<1260758922.12157.281.camel@debian>
	<c202cdf80912131859q7d71ea4exbef85d74dfc1c878@mail.gmail.com>
Date: Sun, 13 Dec 2009 21:08:01 -0600
Message-ID: <2e59e6970912131908sd8e23bbu7caaaadbbd3815bd@mail.gmail.com>
From: "richardvoigt@gmail.com" <richardvoigt@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] Backup old boot sectors before installation
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 14 Dec 2009 03:08:09 -0000

>> In conclusion, I believe this backup feature is useful and either
>> implementation should do the work. If we can merge the good parts of
>> them, we can get a better one. I just curious why the thread is stuck
>> since September. Any blocking issues with it? Can we keep the topic
>> moving forward? Your comments are highly welcome.
>>
> The reason is very simple. If you are good user, you should have already
> backed up your copy on your own. And this feature is not necessary.

That opinion was voiced, then countered and I think even the author of
that opinion eventually retracted it.

An automatic backup is valuable both for savvy users who know how but
forgot, and for those who will find the backup and restore procedures
online only after their computer is bricked.


>
> -Garimella Kashyap
>
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>
>


