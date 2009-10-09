Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MwMUM-0003Y2-3Z
	for mharc-grub-devel@gnu.org; Fri, 09 Oct 2009 16:54:58 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MwMUK-0003X3-Nl
	for grub-devel@gnu.org; Fri, 09 Oct 2009 16:54:56 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MwMUJ-0003Wr-W5
	for grub-devel@gnu.org; Fri, 09 Oct 2009 16:54:56 -0400
Received: from [199.232.76.173] (port=46013 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MwMUJ-0003Wo-Pc
	for grub-devel@gnu.org; Fri, 09 Oct 2009 16:54:55 -0400
Received: from fg-out-1718.google.com ([72.14.220.158]:25370)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <hramrach@gmail.com>) id 1MwMUJ-0004jl-Cc
	for grub-devel@gnu.org; Fri, 09 Oct 2009 16:54:55 -0400
Received: by fg-out-1718.google.com with SMTP id 22so2323668fge.12
	for <grub-devel@gnu.org>; Fri, 09 Oct 2009 13:54:54 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:sender:received:in-reply-to
	:references:date:x-google-sender-auth:message-id:subject:from:to
	:content-type; bh=RaXh1L/aw154cgMa9tBrXgRer/DnhdfhcJmXl2u25qQ=;
	b=IK8egf8wAmmGefkJL4QU7F095GTp9U2ZQH2Pyv8hhVo7SBDwmxR/U9YmQenyVLiqSd
	kwwIiVxsAd3bWbUC/P5wuuR+d4tqJOMaOf/W1iBni/1bfEvtRcw3uyNf4NT3agk40wJZ
	1jsqTKHBte15ukIvEQalIRjJULOodYSk6FVG0=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:sender:in-reply-to:references:date
	:x-google-sender-auth:message-id:subject:from:to:content-type;
	b=gQZf35JM5O7lkiR3wN1a2U40MWB1wjQtOy5O7wsg3j7t1acBOVzSYkcGIG/8Fr0w9v
	0LcXm6QWPmXSk+wfRuTojt2aEKr8O4tlGd+lfYHegaD7Dr0pUDy+nNoFdG4YDLHgZSXw
	8WG1LhAPKjmNr27/XZ2AeS+LifXVrt2d2PjLE=
MIME-Version: 1.0
Sender: hramrach@gmail.com
Received: by 10.86.164.6 with SMTP id m6mr2848001fge.42.1255121694582; Fri, 09 
	Oct 2009 13:54:54 -0700 (PDT)
In-Reply-To: <4ACF7891.40702@zbh.uni-hamburg.de>
References: <4AB65A8C.9020809@zbh.uni-hamburg.de>
	<ca0f59980910031317u58bced91y1331165aaaf7cc93@mail.gmail.com>
	<4AC7BA2D.20106@zbh.uni-hamburg.de>
	<48f46e890910031958u6f91e482t3bbad03bdd327257@mail.gmail.com>
	<4AC8B4F1.8030306@zbh.uni-hamburg.de>
	<ca0f59980910040749y1a71473ev4c7537c82924fba5@mail.gmail.com>
	<4AC8DB16.70100@zbh.uni-hamburg.de>
	<ca0f59980910041310h4d9fbd5dveb9ccbf7881dc116@mail.gmail.com>
	<a5d587fb0910091044n368e240sf32f06cc06862e1f@mail.gmail.com>
	<4ACF7891.40702@zbh.uni-hamburg.de>
Date: Fri, 9 Oct 2009 22:54:54 +0200
X-Google-Sender-Auth: 87ed4981185c13cc
Message-ID: <a5d587fb0910091354l2e249158l6a2db6f64daee215@mail.gmail.com>
From: Michal Suchanek <hramrach@centrum.cz>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Macbook, Efi, Display mode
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
X-List-Received-Date: Fri, 09 Oct 2009 20:54:56 -0000

2009/10/9 Stefan Bienert <bienert@zbh.uni-hamburg.de>:
> Hi again,
>
> thanks for that hint. I will try the new beta-3 next week. More than
> busy this weekend.

It's built from the Bean's repo so the version number is somewhat misleading.

I can upload the build somewhere so you can try if it works for you or
not or I can write a build script.

Thanks

Michal


