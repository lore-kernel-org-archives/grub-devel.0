Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1IFqOm-0005eI-M2
	for mharc-grub-devel@gnu.org; Tue, 31 Jul 2007 08:00:24 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1IFqOi-0005Xr-Us
	for grub-devel@gnu.org; Tue, 31 Jul 2007 08:00:21 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1IFqOX-0005Os-04
	for grub-devel@gnu.org; Tue, 31 Jul 2007 08:00:09 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1IFqOW-0005Oj-Fh
	for grub-devel@gnu.org; Tue, 31 Jul 2007 08:00:08 -0400
Received: from py-out-1112.google.com ([64.233.166.178])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1IFqOV-0007WR-Up
	for grub-devel@gnu.org; Tue, 31 Jul 2007 08:00:08 -0400
Received: by py-out-1112.google.com with SMTP id f31so3722949pyh
	for <grub-devel@gnu.org>; Tue, 31 Jul 2007 05:00:07 -0700 (PDT)
DKIM-Signature: a=rsa-sha1; c=relaxed/relaxed; d=gmail.com; s=beta;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=m9VEw0F/QIJzLw3ZSCfuFr5OXMMhUm1vHvhOXzoWu0WTpa2wNSRdznpi5o2f/yqBtJmBXObkrd5D0d2763NYkt/GYrPRRH2td4MFvdS7SGT5A60h/TTHMWhqay5lhauTVL5Tti1VFO077BbjK2fmFRkdnyxgDkhzIEU1OG7+6Oo=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=beta;
	h=received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=LWP1U5FwwxeJETrKeCh393B2YCZxoDLx4JHTo7NtZNVV7IgXHtjJG/YoxB5lIMNesRTOe8Tk4GLvURnc+1oIwhuRwdPxQmYxwAysllEwFdcRGjCHX46BJpCrlUvC7hJxjJh3a5KmUxAHpAqHq1qAprmeILwYo737SE5n9AQju8Y=
Received: by 10.65.158.9 with SMTP id k9mr10483670qbo.1185883206280;
	Tue, 31 Jul 2007 05:00:06 -0700 (PDT)
Received: by 10.64.48.11 with HTTP; Tue, 31 Jul 2007 05:00:06 -0700 (PDT)
Message-ID: <ca0f59980707310500v5e68159cm72486be15a55a59c@mail.gmail.com>
Date: Tue, 31 Jul 2007 20:00:06 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <87y7gwg7w6.fsf@xs4all.nl>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <ca0f59980707310129x128a532eua54fe29b29899bf5@mail.gmail.com>
	<87y7gwg7w6.fsf@xs4all.nl>
X-detected-kernel: Linux 2.6 (newer, 2)
Subject: Re: Problem with the blocklist command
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
X-List-Received-Date: Tue, 31 Jul 2007 12:00:23 -0000

On 7/31/07, Marco Gerards <mgerards@xs4all.nl> wrote:
> This is most likely the regparam bug.  I wrote a macro to work around
> this bug (NESTED_FUNC_ATTR).  See, for example, how this is used in
> fshelp.[ch].  Most likely the same has to be done for the read_hook.
> When you do this, the problem will disappear.  I could fix this for
> you, if you do not exactly understand what I mean...
>
> We should at some point check if other hooks have the same problem.

Yes, you're right, after adding the NESTED_FUNC_ATTR macro, it finally
get the correct result. But there is a lot of place where modification
is needed, including disk.h and file.h.

-- 
Bean


