Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1IGmYq-0000sx-1c
	for mharc-grub-devel@gnu.org; Thu, 02 Aug 2007 22:06:40 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1IGmYn-0000ss-Qm
	for grub-devel@gnu.org; Thu, 02 Aug 2007 22:06:37 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1IGmYl-0000sg-EH
	for grub-devel@gnu.org; Thu, 02 Aug 2007 22:06:36 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1IGmYl-0000sd-9a
	for grub-devel@gnu.org; Thu, 02 Aug 2007 22:06:35 -0400
Received: from py-out-1112.google.com ([64.233.166.183])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1IGmYk-0003xK-Uu
	for grub-devel@gnu.org; Thu, 02 Aug 2007 22:06:35 -0400
Received: by py-out-1112.google.com with SMTP id f31so1342649pyh
	for <grub-devel@gnu.org>; Thu, 02 Aug 2007 19:06:34 -0700 (PDT)
DKIM-Signature: a=rsa-sha1; c=relaxed/relaxed; d=gmail.com; s=beta;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=BiVtd6NCPNB0N4oP9QxiH3SdirP/f6KSz36pz7jywWvGEmtyfxeXQCOotZlTp3Z0tIO//RLZrrztmu9B+SU35r4njFTd4BDXYZR+YeQdPhVQxD84Og1VAIoJ0ihL0smqPn+1+H2KW8z7BkhE3PtIgNY2AcWHhwIVVYfXmR6joHQ=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=beta;
	h=received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=sgZmK3Y7uWNOqpSzuLEq5e66Kx032s9tNB3OYDBNrTifvpq3lC9WUKinkTedMScDfI2MP/nTtrcnnt3W5RatQMHx7XUMRjCy591vJtnQU0rm9SWVTxObs/fJXpYgCL8UlUvjEKDtg8XE4XL9dsHqGA0aOh9xfPJcCY7/gOh6lCA=
Received: by 10.65.133.8 with SMTP id k8mr4209896qbn.1186106794303;
	Thu, 02 Aug 2007 19:06:34 -0700 (PDT)
Received: by 10.64.48.11 with HTTP; Thu, 2 Aug 2007 19:06:34 -0700 (PDT)
Message-ID: <ca0f59980708021906m6260e390m9c060c136b052e8f@mail.gmail.com>
Date: Fri, 3 Aug 2007 10:06:34 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <873az18z2n.fsf@xs4all.nl>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <ca0f59980707311310k402a851ew9e5aac020a473ee3@mail.gmail.com>
	<871welan0k.fsf@xs4all.nl>
	<ca0f59980708021110u23c89db6n82078ddd9aa9a972@mail.gmail.com>
	<87bqdp942j.fsf@xs4all.nl>
	<ca0f59980708021152m2a4d212dpb84ecdc8c9f94731@mail.gmail.com>
	<873az18z2n.fsf@xs4all.nl>
X-Detected-Kernel: Linux 2.6 (newer, 2)
Subject: Re: NTFS file system driver (update 4)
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
X-List-Received-Date: Fri, 03 Aug 2007 02:06:38 -0000

On 8/3/07, Marco Gerards <mgerards@xs4all.nl> wrote:
> Bean <bean123ch@gmail.com> writes:
>
> >> If you make these two changes and send in the patch, I'll commit the
> >> patch.
> >>
> >
> > Ok, this is the new patch.
>
> Committed.
>

Thanks, but i don't see fs/ntfs.c in the cvs, do you forget to add it ?

As ntfs driver is done, i start to work on the scripting support. Does
the parser in the previous test program ok ?

-- 
Bean


