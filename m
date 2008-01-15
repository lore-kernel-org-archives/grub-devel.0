Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JEmI8-0005Vq-8m
	for mharc-grub-devel@gnu.org; Tue, 15 Jan 2008 08:57:24 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JEmI6-0005Ut-WC
	for grub-devel@gnu.org; Tue, 15 Jan 2008 08:57:23 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JEmI5-0005Uh-Oi
	for grub-devel@gnu.org; Tue, 15 Jan 2008 08:57:22 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JEmI5-0005Ue-KK
	for grub-devel@gnu.org; Tue, 15 Jan 2008 08:57:21 -0500
Received: from nz-out-0506.google.com ([64.233.162.227])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1JEmI5-00084n-BH
	for grub-devel@gnu.org; Tue, 15 Jan 2008 08:57:21 -0500
Received: by nz-out-0506.google.com with SMTP id f1so1179502nzc.21
	for <grub-devel@gnu.org>; Tue, 15 Jan 2008 05:57:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	bh=619GdNi20fAnPWU8YKnJClTZdZtcn9lYhbH2K/xtag0=;
	b=BWhOWjrfLjbDX4H6LxxKMMbV+iUDXvHXA5wm78oVM85wngp/A1il3zm7YTbRZvjS14xHujxugAvdIDd0Nv+EnYWEJeanbdGLhegX97HoYIRR5/+uoMX0zq1JBr12QvlqPDGofPuqPjWQphcr90mX9NhVhSj2gn7tal4RPNQMA3s=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=xiiP8xEQn29mOVx+nD3TNUfRNhWoHQoMz8WIy648GQ7DvMNcQZIJOoZTxqwrqyUKHMiEO/CL/SN9yfvS0Zzc+0UJ5B0Hz9SlfxXjjYqmahtGg2NA06+MoKlBRXMHyarZTfnBryzWORFa3lZlTVXrB6iiumh7Vh1a2MU3FzD6WPY=
Received: by 10.141.22.1 with SMTP id z1mr4619770rvi.67.1200405439787;
	Tue, 15 Jan 2008 05:57:19 -0800 (PST)
Received: by 10.35.110.12 with HTTP; Tue, 15 Jan 2008 05:57:19 -0800 (PST)
Message-ID: <ca0f59980801150557n5ac870f0ve10db27c7588d782@mail.gmail.com>
Date: Tue, 15 Jan 2008 21:57:19 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <87abn71ct0.fsf@xs4all.nl>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <ca0f59980712310751h3e5af8cet9a729310b008cf0b@mail.gmail.com>
	<87ir1xftyi.fsf@xs4all.nl>
	<ca0f59980801131118p636fa8d1t4c24a32972957d7c@mail.gmail.com>
	<8763xv4a7t.fsf@xs4all.nl>
	<ca0f59980801150430y2cd8b1b2l37076e2d0c670fcf@mail.gmail.com>
	<87abn71ct0.fsf@xs4all.nl>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: [PATCH] Bug fix for parser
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
X-List-Received-Date: Tue, 15 Jan 2008 13:57:23 -0000

On Jan 15, 2008 8:41 PM, Marco Gerards <mgerards@xs4all.nl> wrote:
> Right.  I am completely unhappy with the lexer as it is now... :-/
> The main reason for writing it manually is that flex depends on all
> kinds of stuff I do not want in GRUB.  Like reading files, etc.
>
> Thanks a lot for fixing bugs related to scripting.  Lately I am rather
> busy and I was the only person who worked on it.  More testing, better
> error handling, etc is appriciated.
>
> I still have an unfinished "test" command on my HD.

thanks, if there is no problem, i would commit this now.

-- 
Bean


