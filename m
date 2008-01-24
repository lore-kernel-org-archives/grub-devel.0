Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JI9rf-0000xS-R9
	for mharc-grub-devel@gnu.org; Thu, 24 Jan 2008 16:44:03 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JI9rd-0000va-NI
	for grub-devel@gnu.org; Thu, 24 Jan 2008 16:44:01 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JI9rb-0000uH-Q6
	for grub-devel@gnu.org; Thu, 24 Jan 2008 16:44:01 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JI9rb-0000u8-KS
	for grub-devel@gnu.org; Thu, 24 Jan 2008 16:43:59 -0500
Received: from nz-out-0506.google.com ([64.233.162.232])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <oleg.strikov@gmail.com>) id 1JI9rb-0000ef-9P
	for grub-devel@gnu.org; Thu, 24 Jan 2008 16:43:59 -0500
Received: by nz-out-0506.google.com with SMTP id f1so309616nzc.21
	for <grub-devel@gnu.org>; Thu, 24 Jan 2008 13:43:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:mime-version:content-type;
	bh=1iQjy8J+TuQlSZfx9+uR9ICIrAtzPzCPF87aqe9L0qU=;
	b=xNsU80iU5w8+DMSgJHXdQewExEd0NmlKSynaPj91RyWu594bCfoP77lVODe6u0y1v1Yefy0RjIGh5xcd6RqRWptMo84haefrTGji9mrSEFA03p04QaB0pClW8TMrMZwPrJud0auJrlI10YEMIfgP7chLnmUOCIOsTniKu4MPVSs=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:mime-version:content-type;
	b=cTicr1bdEnY+hUnJv8BqCJeq4eWy3AqDGOpNXMRtG2qInGwseldBu9aDRoU64Fn/w73LwJparkGEPbB7YzHZFIzS9vo8UMMoGFOs/7kupDdASdsHEUDNBGC676w8N+pQWel3BmTnD9OemfInPjUUFV+1PlDkvHYuICZ/QO18rig=
Received: by 10.114.202.15 with SMTP id z15mr1364177waf.72.1201211037725;
	Thu, 24 Jan 2008 13:43:57 -0800 (PST)
Received: by 10.114.254.10 with HTTP; Thu, 24 Jan 2008 13:43:57 -0800 (PST)
Message-ID: <94a0ccbc0801241343p75ec7033h1ddb9d819163f846@mail.gmail.com>
Date: Thu, 24 Jan 2008 21:43:57 +0000
From: "Oleg Strikov" <oleg.strikov@gmail.com>
To: grub-devel@gnu.org
MIME-Version: 1.0
Content-Type: multipart/alternative; 
	boundary="----=_Part_42141_25531406.1201211037717"
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: /kern/file.c BUG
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
X-List-Received-Date: Thu, 24 Jan 2008 21:44:02 -0000

------=_Part_42141_25531406.1201211037717
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

On Jan 24, 2008 9:42 PM, Oleg Strikov <oleg.strikov@gmail.com> wrote:

>
> >> Previous behavior was working correctly. You have to handle
> > >> errorcodes
> > >> at some point and that means when error is handled it is zeroed (or
> > >> GRUB_ERR_NONE). So code is in callee where that loop was.
> >
> > >I suggest that we never set grub_errno to 0 (except the
> > initialization).
> > >That would match the standard errno behavior:
> >
> > >http://www.opengroup.org/onlinepubs/009695399/functions/errno.html
> > <http://www.opengroup.org/onlinepubs/009695399/functions/errno.html>
> >
> > >--
> > >Regards,
> > >Pavel Roskin
>
>
> But is it correct to check and handle  errno in some `library` function
> (now we do) ?  I CAN, but i do not have to examine  errno after each
> non-error-free call; is it right?
>
>

------=_Part_42141_25531406.1201211037717
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

On Jan 24, 2008 9:42 PM, Oleg Strikov &lt;<a href="mailto:oleg.strikov@gmail.com">oleg.strikov@gmail.com</a>&gt; wrote:<br><div class="gmail_quote"><blockquote class="gmail_quote" style="border-left: 1px solid rgb(204, 204, 204); margin: 0pt 0pt 0pt 0.8ex; padding-left: 1ex;">
<br><div class="gmail_quote"><div class="Ih2E3d"><blockquote class="gmail_quote" style="border-left: 1px solid rgb(204, 204, 204); margin: 0pt 0pt 0pt 0.8ex; padding-left: 1ex;">&gt;&gt; Previous behavior was working correctly. You have to handle
<br>&gt;&gt; errorcodes<br>&gt;&gt; at some point and that means when error is handled it is zeroed (or<br>&gt;&gt; GRUB_ERR_NONE). So code is in callee where that loop was.<br><br>&gt;I suggest that we never set grub_errno to 0 (except the initialization).
<br>&gt;That would match the standard errno behavior:<br><br><a href="http://www.opengroup.org/onlinepubs/009695399/functions/errno.html" target="_blank">&gt;http://www.opengroup.org/onlinepubs/009695399/functions/errno.html
</a><br><br>&gt;--<br>&gt;Regards,<br>&gt;Pavel Roskin</blockquote></div><div><br>But is it correct to check and handle&nbsp; errno in some `library` function (now we do) ?&nbsp; I CAN, but i do not have to examine&nbsp; errno after each non-error-free call; is it right?
<br></div></div><br>
</blockquote></div><br>

------=_Part_42141_25531406.1201211037717--


