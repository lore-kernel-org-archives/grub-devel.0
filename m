Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MBzqJ-0004tM-AQ
	for mharc-grub-devel@gnu.org; Wed, 03 Jun 2009 19:25:59 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MBzqG-0004t3-WA
	for grub-devel@gnu.org; Wed, 03 Jun 2009 19:25:57 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MBzqC-0004sT-FD
	for grub-devel@gnu.org; Wed, 03 Jun 2009 19:25:56 -0400
Received: from [199.232.76.173] (port=51991 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MBzqC-0004sQ-9c
	for grub-devel@gnu.org; Wed, 03 Jun 2009 19:25:52 -0400
Received: from mail-fx0-f217.google.com ([209.85.220.217]:41904)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MBzqB-0002ox-TW
	for grub-devel@gnu.org; Wed, 03 Jun 2009 19:25:52 -0400
Received: by fxm17 with SMTP id 17so384743fxm.42
	for <grub-devel@gnu.org>; Wed, 03 Jun 2009 16:25:51 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=ulbjthTScC9ZqohOwAL9Zmm0hMCRQ0649awHeh8McPw=;
	b=NJ7lmYRNAKx2bvyMGSvnAhPfZQ+2XXxUacnGfVy65FpL9TcJH0wCi4mh0w2Lzjjmco
	v0ivm2yqmpmg1e88MnYpqkNF0OgGw0IHPHXDN0E3pq3yzgvZ/T7SlyGuUEaoCKLTy8ml
	KwRclBzJfPtMdZqHft8zYWRKvYr5bPu7aIU5Q=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=n2bUUMr+X9veAtMZvsCme+abEdKhggpfUCz9zISrIL3T/SNGfJjN31e4R6UbWSjVx+
	OBHnm1uUN/HZEJ9KQksskz6TgQidMYaurvVRsayYrhWezbRGMlNPP91z3a/6hY1+zGZp
	DwzdxRDTdfKgXA8atQRIZ7A2R+Z34vivxWy/o=
MIME-Version: 1.0
Received: by 10.204.55.15 with SMTP id s15mr1420477bkg.53.1244071550913; Wed, 
	03 Jun 2009 16:25:50 -0700 (PDT)
In-Reply-To: <1244065981.3407.40.camel@fz.local>
References: <1244065981.3407.40.camel@fz.local>
Date: Thu, 4 Jun 2009 01:25:50 +0200
Message-ID: <d7ead6de0906031625p10fc8c26r12b2119c4ea04386@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Homepage outdated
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
X-List-Received-Date: Wed, 03 Jun 2009 23:25:57 -0000

On Wed, Jun 3, 2009 at 11:53 PM, Felix Zielcke <fzielcke@z-51.de> wrote:
> (CCing Okuji so he hopefully reads this)
>
> The homepage still says grub2 is under development and the FAQ says:
> It is usable, but we are still making incompatible changes from time to
> time. Stabilizing the features is planned in November, 2008
>
> November 2008 has already been past.
> So what are the plans now?
> Would it be okay if I would just remove that we're still doing
> incomatible changes and that part about stabilizing the features?
> I don't think that there will be any incompatible changes in the near
> future or am I wrong?
I proposed an incompatible change into bsd partition numbering (purely
numerical) and nobody opposed. I'll implement it asap (week at most)
>
> Okuji somewhere said that he want's to make a release after reviewing
> all recent changes but I failed to find it in the archives.
>
> Vesa once brought up the ReleasePlanning page on Wiki but that topic
> died very fast [0].
>
> [0] http://lists.gnu.org/archive/html/grub-devel/2008-09/msg00169.html
> --
> Felix Zielcke
>
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>



-- 
Regards
Vladimir 'phcoder' Serbinenko


