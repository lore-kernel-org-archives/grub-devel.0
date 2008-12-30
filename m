Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LHZiU-0004sz-78
	for mharc-grub-devel@gnu.org; Tue, 30 Dec 2008 03:12:42 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LHZiS-0004st-2y
	for grub-devel@gnu.org; Tue, 30 Dec 2008 03:12:40 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LHZiP-0004sh-Np
	for grub-devel@gnu.org; Tue, 30 Dec 2008 03:12:38 -0500
Received: from [199.232.76.173] (port=53954 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LHZiP-0004se-Ht
	for grub-devel@gnu.org; Tue, 30 Dec 2008 03:12:37 -0500
Received: from mx20.gnu.org ([199.232.41.8]:2686)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <jerone@gmail.com>) id 1LHZiP-0005M0-1a
	for grub-devel@gnu.org; Tue, 30 Dec 2008 03:12:37 -0500
Received: from mail-bw0-f12.google.com ([209.85.218.12])
	by mx20.gnu.org with esmtp (Exim 4.60)
	(envelope-from <jerone@gmail.com>) id 1LHZiM-0000KG-Sd
	for grub-devel@gnu.org; Tue, 30 Dec 2008 03:12:35 -0500
Received: by bwz5 with SMTP id 5so11068652bwz.18
	for <grub-devel@gnu.org>; Tue, 30 Dec 2008 00:12:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:in-reply-to:mime-version:content-type:references;
	bh=vrQHc6rlQufabDHDrvaT8u4ZjEzVMrYfvN6eBkqEiHQ=;
	b=PSdyQmtk/3noBDi9Q2efXEpEiEllefmo2vRrcBA4l1eWkOnvS/QFWlyF1dU8zpGWuf
	K9CU05+P2BkbPPsznbL6h95k20RZxbq+4rM3Lebpo59G5mCNvaa9/Q9ARXeO796LWkuA
	XAG7ZRRDabfjOXfl5Egooa4mpELXDi4eFbW60=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version
	:content-type:references;
	b=ktlawqlty4nNbsW0KIcjldhp5PMuK9I6NzH3IEeh3rIROzQBX5RjYkvYDWJEcCK5VR
	P7wr7XV3E7l9mxbOKci/xlqQwQWeTRimDa9i9Th9AWJer1cLaqJV3BJtZ7XzTvDac6W+
	Kw3t5w0c5DlFQ3AAyBpxcNgeBvaIOFoUbNowg=
Received: by 10.103.1.5 with SMTP id d5mr5177487mui.29.1230624751685;
	Tue, 30 Dec 2008 00:12:31 -0800 (PST)
Received: by 10.103.167.20 with HTTP; Tue, 30 Dec 2008 00:12:31 -0800 (PST)
Message-ID: <9f50a7a00812300012q4592ea3amf5b096d173caa9f7@mail.gmail.com>
Date: Tue, 30 Dec 2008 03:12:31 -0500
From: "Jerone Young" <jerone@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <87fxk631vm.fsf@jidanni.org>
MIME-Version: 1.0
Content-Type: multipart/alternative; 
	boundary="----=_Part_72770_5063232.1230624751679"
References: <873ag9jkrx.fsf@jidanni.org> <87fxk631vm.fsf@jidanni.org>
X-detected-kernel: by mx20.gnu.org: Linux 2.6 (newer, 2)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6,
	seldom 2.4 (older, 4)
Subject: Re: [PATCH] menu.c clearer instructions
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
X-List-Received-Date: Tue, 30 Dec 2008 08:12:40 -0000

------=_Part_72770_5063232.1230624751679
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

I'll track your patches. If everyone comes to a consensus on them in a week
I'll commit them to the repo.

I agree with Pavel also that using "Ctrl-<key>" is more descriptive then
what is there now.

What other patches where you going to submit like this?

On Mon, Dec 29, 2008 at 8:09 PM, <jidanni@jidanni.org> wrote:

> >>>>> "j" == jidanni  <jidanni@jidanni.org> writes:
>
> j> OK, Pavel Roskin's suggestions sound great. I leave this in your hands.
>
> However, will these patches I sent this week be used, or
>   slowly
>      forgotten
>          ?
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>

------=_Part_72770_5063232.1230624751679
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

I&#39;ll track your patches. If everyone comes to a consensus on them in a week I&#39;ll commit them to the repo.<br><br>I agree with Pavel also that using &quot;Ctrl-&lt;key&gt;&quot; is more descriptive then what is there now.<br>
<br>What other patches where you going to submit like this?<br><br><div class="gmail_quote">On Mon, Dec 29, 2008 at 8:09 PM,  <span dir="ltr">&lt;<a href="mailto:jidanni@jidanni.org">jidanni@jidanni.org</a>&gt;</span> wrote:<br>
<blockquote class="gmail_quote" style="border-left: 1px solid rgb(204, 204, 204); margin: 0pt 0pt 0pt 0.8ex; padding-left: 1ex;">&gt;&gt;&gt;&gt;&gt; &quot;j&quot; == jidanni &nbsp;&lt;<a href="mailto:jidanni@jidanni.org">jidanni@jidanni.org</a>&gt; writes:<br>

<br>
j&gt; OK, Pavel Roskin&#39;s suggestions sound great. I leave this in your hands.<br>
<br>
However, will these patches I sent this week be used, or<br>
 &nbsp; slowly<br>
 &nbsp; &nbsp; &nbsp;forgotten<br>
<div><div></div><div class="Wj3C7c"> &nbsp; &nbsp; &nbsp; &nbsp; ?<br>
<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href="mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
<a href="http://lists.gnu.org/mailman/listinfo/grub-devel" target="_blank">http://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
</div></div></blockquote></div><br>

------=_Part_72770_5063232.1230624751679--


